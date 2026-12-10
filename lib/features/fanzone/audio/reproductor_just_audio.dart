import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

import 'reproductor_cancion.dart';

/// El reproductor real, con just_audio. Streaming con AudioSource.uri (nada de caché en disco). La sesión de audio es la
/// de la música: en iOS suena aunque el interruptor de silencio esté puesto. Sin modo de audio en segundo plano.
class ReproductorJustAudio implements ReproductorCancion {
  ReproductorJustAudio() {
    _player = AudioPlayer();
    _subs = [
      _player.playerStateStream.listen(
        _alCambiarElEstado,
        onError: (_) => _fallar(),
      ),
      _player.positionStream.listen((p) {
        if (_estado.value.fase != FaseReproduccion.error) {
          _estado.value = _estado.value.copiar(posicion: p);
        }
      }),
      _player.durationStream.listen((d) {
        if (d != null) _estado.value = _estado.value.copiar(duracion: d);
      }),
    ];
  }

  late final AudioPlayer _player;
  late final List<StreamSubscription<Object?>> _subs;
  final ValueNotifier<EstadoReproductor> _estado = ValueNotifier(
    const EstadoReproductor(),
  );

  Uri? _cargado;
  bool _sesionLista = false;

  /// Se ha pedido reproducir y aún no ha empezado a sonar (se sigue enseñando "cargando", no "pausado").
  bool _esperandoPlay = false;

  @override
  ValueListenable<EstadoReproductor> get estado => _estado;

  Future<void> _prepararSesion() async {
    if (_sesionLista) return;

    final sesion = await AudioSession.instance;

    await sesion.configure(const AudioSessionConfiguration.music());
    _sesionLista = true;
  }

  void _alCambiarElEstado(PlayerState e) {
    if (_estado.value.fase == FaseReproduccion.error) return;
    if (e.playing) _esperandoPlay = false;

    final fase = switch (e.processingState) {
      ProcessingState.loading || ProcessingState.buffering =>
        e.playing || _esperandoPlay
            ? FaseReproduccion.cargando
            : _estado.value.fase,
      ProcessingState.completed => FaseReproduccion.completado,
      ProcessingState.ready =>
        e.playing
            ? FaseReproduccion.reproduciendo
            : _esperandoPlay
            ? FaseReproduccion.cargando
            : FaseReproduccion.pausado,
      ProcessingState.idle => _estado.value.fase,
    };

    _estado.value = _estado.value.copiar(fase: fase);
  }

  void _fallar() {
    _esperandoPlay = false;
    _cargado = null;
    _estado.value = _estado.value.copiar(fase: FaseReproduccion.error);
  }

  @override
  Future<void> reproducir(Uri audio) async {
    try {
      _esperandoPlay = true;
      if (_cargado != audio || _estado.value.fase == FaseReproduccion.error) {
        _estado.value = const EstadoReproductor(
          fase: FaseReproduccion.cargando,
        );

        await _prepararSesion();
        await _player.setAudioSource(AudioSource.uri(audio));

        _cargado = audio;

        // Si se pausó mientras cargaba, no arranca.
        if (!_esperandoPlay) {
          _estado.value = _estado.value.copiar(fase: FaseReproduccion.pausado);
          return;
        }
      } else if (_estado.value.fase == FaseReproduccion.completado) {
        await _player.seek(Duration.zero);
      }

      // play() termina al acabar o al pausar: no se espera. Un fallo de red durante la reproducción llega por aquí.
      unawaited(_player.play().catchError((Object _) => _fallar()));
    } catch (_) {
      _fallar();
    }
  }

  @override
  Future<void> pausar() async {
    _esperandoPlay = false;
    if (_player.playing) await _player.pause();
  }

  @override
  Future<void> saltarA(Duration posicion) async {
    try {
      await _player.seek(posicion);
    } catch (_) {
      _fallar();
    }
  }

  @override
  Future<void> liberar() async {
    for (final s in _subs) {
      await s.cancel();
    }

    await _player.dispose();
  }
}
