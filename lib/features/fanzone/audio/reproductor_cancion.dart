import 'package:flutter/foundation.dart';

/// En qué punto está la canción.
enum FaseReproduccion {
  parado,
  cargando,
  reproduciendo,
  pausado,
  completado,
  error,
}

/// Lo que la tarjeta necesita saber del reproductor.
@immutable
class EstadoReproductor {
  const EstadoReproductor({
    this.fase = FaseReproduccion.parado,
    this.posicion = Duration.zero,
    this.duracion,
  });

  final FaseReproduccion fase;
  final Duration posicion;
  final Duration? duracion;

  bool get suena => fase == FaseReproduccion.reproduciendo;
  bool get cargando => fase == FaseReproduccion.cargando;

  EstadoReproductor copiar({
    FaseReproduccion? fase,
    Duration? posicion,
    Duration? duracion,
  }) => EstadoReproductor(
    fase: fase ?? this.fase,
    posicion: posicion ?? this.posicion,
    duracion: duracion ?? this.duracion,
  );
}

/// El reproductor detrás de una interfaz: la app usa just_audio (reproductor_just_audio.dart) y los tests, uno falso.
/// Solo streaming: no guarda nada en disco.
abstract class ReproductorCancion {
  ValueListenable<EstadoReproductor> get estado;

  /// Empieza a sonar [audio] (la carga la primera vez, o tras un error). Un fallo deja la fase en
  /// [FaseReproduccion.error] y no lanza.
  Future<void> reproducir(Uri audio);

  Future<void> pausar();

  Future<void> saltarA(Duration posicion);

  Future<void> liberar();
}
