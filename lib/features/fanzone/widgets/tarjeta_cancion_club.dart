import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../../auth/services/auth_manager.dart';
import '../audio/reproductor_cancion.dart';
import '../audio/reproductor_club.dart';
import '../models/cancion_club.dart';
import '../services/fanzone_service.dart';

/// Abre una dirección fuera de la app (la app de Spotify o de YouTube si están instaladas; si no, el navegador).
Future<bool> abrirFueraDeLaApp(Uri url) =>
    launchUrl(url, mode: LaunchMode.externalApplication);

/// "0:42", "3:07", "1:02:03".
String formatearTiempoCancion(Duration d) {
  final total = d.inSeconds < 0 ? 0 : d.inSeconds;
  final h = total ~/ 3600;
  final m = (total % 3600) ~/ 60;
  final s = total % 60;
  final ss = s.toString().padLeft(2, '0');

  return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:$ss' : '$m:$ss';
}

/// La tarjeta "Canción del club" de la Fan Zone: título y autor, reproducir/pausar, barra con los tiempos, la letra y los
/// enlaces a Spotify y YouTube. Si el servidor no tiene canción (404) o falla, no se pinta nada y no se avisa de ningún
/// error. Solo suena con la app abierta: se pausa al pasar a segundo plano (y el resto de la app la pausa al cambiar de
/// pestaña o entrar en una partida, con [ReproductorClub.pausar]).
class TarjetaCancionClub extends StatefulWidget {
  const TarjetaCancionClub({
    super.key,
    this.servicio = const FanZoneService(),
    this.abrirUrl = abrirFueraDeLaApp,
  });

  final FanZoneService servicio;

  /// Cómo se abren Spotify y YouTube (los tests lo sustituyen).
  final Future<bool> Function(Uri url) abrirUrl;

  @override
  State<TarjetaCancionClub> createState() => _TarjetaCancionClubState();
}

class _TarjetaCancionClubState extends State<TarjetaCancionClub>
    with WidgetsBindingObserver {
  CancionClub? _cancion;
  ReproductorCancion? _reproductor;

  /// El punto de la barra mientras el dedo la arrastra (ms); null si no se arrastra.
  double? _arrastre;

  FaseReproduccion _faseAnterior = FaseReproduccion.parado;

  AppLocalizations get _t => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AuthManager.cambios.addListener(_alCambiarLaSesion);
    _cargar();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    AuthManager.cambios.removeListener(_alCambiarLaSesion);
    _reproductor?.estado.removeListener(_alCambiarElReproductor);
    super.dispose();
  }

  Future<void> _cargar() async {
    try {
      final cancion = await widget.servicio.cancion();

      if (!mounted || !cancion.esValida) return;

      setState(() => _cancion = cancion);
    } catch (_) {
      // 404 o sin red: la tarjeta no aparece y no se enseña ningún error.
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState estado) {
    switch (estado) {
      case AppLifecycleState.resumed:
        break; // Al volver no se reanuda sola.
      case AppLifecycleState.detached:
        _soltarReproductor();
      case AppLifecycleState.inactive ||
          AppLifecycleState.hidden ||
          AppLifecycleState.paused:
        ReproductorClub.pausar();
    }
  }

  /// Al cerrar la sesión se libera el reproductor.
  void _alCambiarLaSesion() {
    if (!AuthManager.estaAutenticado) _soltarReproductor();
  }

  /// Libera el reproductor de toda la app (al cerrar la sesión o al salir): el siguiente uso crea uno nuevo.
  void _soltarReproductor() {
    _reproductor?.estado.removeListener(_alCambiarElReproductor);
    _reproductor = null;
    _faseAnterior = FaseReproduccion.parado;
    ReproductorClub.liberar();

    if (mounted) setState(() {});
  }

  ReproductorCancion _obtenerReproductor() {
    final reproductor = ReproductorClub.obtener();

    if (!identical(reproductor, _reproductor)) {
      _reproductor?.estado.removeListener(_alCambiarElReproductor);
      _reproductor = reproductor;
      _faseAnterior = reproductor.estado.value.fase;
      reproductor.estado.addListener(_alCambiarElReproductor);
    }

    return reproductor;
  }

  void _alCambiarElReproductor() {
    if (!mounted) return;

    final fase = _reproductor?.estado.value.fase ?? FaseReproduccion.parado;

    if (fase == FaseReproduccion.error &&
        _faseAnterior != FaseReproduccion.error) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_t.fanZoneSongError)));
    }

    _faseAnterior = fase;
    setState(() {});
  }

  Future<void> _alternar() async {
    final cancion = _cancion;

    if (cancion == null) return;

    final reproductor = _obtenerReproductor();

    if (reproductor.estado.value.suena || reproductor.estado.value.cargando) {
      await reproductor.pausar();
    } else {
      await reproductor.reproducir(cancion.audioUri);
    }
  }

  Future<void> _abrirEnlace(String url) async {
    // Antes de salir de la app, la canción se pausa.
    await ReproductorClub.pausar();

    final uri = _enlaceSeguro(url);

    if (uri != null) await widget.abrirUrl(uri);
  }

  /// Solo se abren direcciones http(s).
  static Uri? _enlaceSeguro(String? url) {
    if (url == null) return null;

    final uri = Uri.tryParse(url);

    return uri != null &&
            (uri.scheme == 'https' || uri.scheme == 'http') &&
            uri.host.isNotEmpty
        ? uri
        : null;
  }

  void _verLetra(String letra) {
    final t = _t;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => DraggableScrollableSheet(
        key: const ValueKey('hoja-letra'),
        expand: false,
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        builder: (context, controlador) => ListView(
          controller: controlador,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
          children: [
            Text(
              t.fanZoneLyrics,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SelectableText(letra, key: const ValueKey('texto-letra')),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cancion = _cancion;

    if (cancion == null) return const SizedBox.shrink();

    final t = _t;
    final estado = _reproductor?.estado.value ?? const EstadoReproductor();
    final duracion =
        estado.duracion ??
        (cancion.duracionSegundos == null
            ? null
            : Duration(seconds: cancion.duracionSegundos!));
    final maxMs = (duracion?.inMilliseconds ?? 0).toDouble();
    final posMs = (_arrastre ?? estado.posicion.inMilliseconds.toDouble())
        .clamp(0, maxMs > 0 ? maxMs : 0)
        .toDouble();
    final spotify = _enlaceSeguro(cancion.spotifyUrl);
    final youtube = _enlaceSeguro(cancion.youtubeUrl);

    return Card(
      key: const ValueKey('tarjeta-cancion'),
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.music_note),
                const SizedBox(width: 8),
                Text(
                  t.fanZoneSongCard,
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              cancion.titulo,
              key: const ValueKey('cancion-titulo'),
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (cancion.autor != null)
              Text(
                cancion.autor!,
                key: const ValueKey('cancion-autor'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                _BotonReproducir(
                  estado: estado,
                  etiquetaReproducir: t.fanZonePlaySong,
                  etiquetaPausar: t.fanZonePauseSong,
                  etiquetaCargando: t.fanZoneLoadingSong,
                  onPressed: _alternar,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    children: [
                      Semantics(
                        label: t.fanZoneSongPosition,
                        child: Slider(
                          key: const ValueKey('barra-progreso'),
                          min: 0,
                          max: maxMs > 0 ? maxMs : 1,
                          value: posMs,
                          onChanged: maxMs > 0
                              ? (v) => setState(() => _arrastre = v)
                              : null,
                          onChangeEnd: (v) async {
                            setState(() => _arrastre = null);
                            await _obtenerReproductor().saltarA(
                              Duration(milliseconds: v.round()),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              formatearTiempoCancion(
                                Duration(milliseconds: posMs.round()),
                              ),
                              key: const ValueKey('tiempo-actual'),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              duracion == null
                                  ? '--:--'
                                  : formatearTiempoCancion(duracion),
                              key: const ValueKey('tiempo-total'),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (cancion.tieneLetra || spotify != null || youtube != null) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  if (cancion.tieneLetra)
                    OutlinedButton.icon(
                      key: const ValueKey('boton-letra'),
                      onPressed: () => _verLetra(cancion.letra!),
                      icon: const Icon(Icons.lyrics_outlined),
                      label: Text(t.fanZoneLyrics),
                    ),
                  if (spotify != null)
                    OutlinedButton.icon(
                      key: const ValueKey('boton-spotify'),
                      onPressed: () => _abrirEnlace(cancion.spotifyUrl!),
                      icon: const Icon(Icons.music_note),
                      label: Text(t.fanZoneListenSpotify),
                    ),
                  if (youtube != null)
                    OutlinedButton.icon(
                      key: const ValueKey('boton-youtube'),
                      onPressed: () => _abrirEnlace(cancion.youtubeUrl!),
                      icon: const Icon(Icons.play_circle_outline),
                      label: Text(t.fanZoneWatchYoutube),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _BotonReproducir extends StatelessWidget {
  const _BotonReproducir({
    required this.estado,
    required this.etiquetaReproducir,
    required this.etiquetaPausar,
    required this.etiquetaCargando,
    required this.onPressed,
  });

  final EstadoReproductor estado;
  final String etiquetaReproducir;
  final String etiquetaPausar;
  final String etiquetaCargando;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final cargando = estado.cargando;
    final suena = estado.suena;
    final etiqueta = cargando
        ? etiquetaCargando
        : suena
        ? etiquetaPausar
        : etiquetaReproducir;

    return Semantics(
      button: true,
      label: etiqueta,
      excludeSemantics: true,
      onTap: onPressed,
      child: SizedBox(
        width: 64,
        height: 64,
        child: FilledButton(
          key: const ValueKey('boton-reproducir'),
          style: FilledButton.styleFrom(
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
          ),
          // Con la canción cargando, tocar pausa: cancela el arranque.
          onPressed: onPressed,
          child: cargando
              ? SizedBox(
                  key: const ValueKey('cargando-cancion'),
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                )
              : Icon(suena ? Icons.pause : Icons.play_arrow, size: 36),
        ),
      ),
    );
  }
}
