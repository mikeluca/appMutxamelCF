import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../models/comunicacion_model.dart';
import '../services/comunicacion_service.dart';

/// Una imagen de una comunicación, pedida al servidor con la sesión y mostrada desde memoria (no se guarda en disco).
/// Reserva el sitio con la proporción que manda el servidor; mientras carga, un placeholder del mismo tamaño, y si falla,
/// un icono de imagen rota con "Reintentar".
class ImagenComunicacionView extends StatefulWidget {
  final int comunicacionId;
  final ImagenComunicacionModel imagen;

  /// Ancho que se pide al servidor (miniatura); null para la imagen entera.
  final int? ancho;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final VoidCallback? onTap;

  /// Sin reservar sitio por proporción (el visor a pantalla completa la ajusta él).
  final bool conProporcion;

  const ImagenComunicacionView({
    super.key,
    required this.comunicacionId,
    required this.imagen,
    this.ancho,
    this.fit = BoxFit.cover,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.onTap,
    this.conProporcion = true,
  });

  @override
  State<ImagenComunicacionView> createState() => _ImagenComunicacionViewState();
}

class _ImagenComunicacionViewState extends State<ImagenComunicacionView> {
  late Future<Uint8List> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = _cargar();
  }

  @override
  void didUpdateWidget(ImagenComunicacionView anterior) {
    super.didUpdateWidget(anterior);

    if (anterior.imagen.id != widget.imagen.id ||
        anterior.comunicacionId != widget.comunicacionId ||
        anterior.ancho != widget.ancho) {
      _futuro = _cargar();
    }
  }

  Future<Uint8List> _cargar() => ComunicacionService.obtenerImagen(
    widget.comunicacionId,
    widget.imagen.id,
    ancho: widget.ancho,
  );

  void _reintentar() {
    setState(() {
      _futuro = _cargar();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final contenido = FutureBuilder<Uint8List>(
      future: _futuro,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _error(colors);
        }

        final bytes = snapshot.data;

        if (bytes == null) {
          return Container(
            key: const ValueKey('imagen-cargando'),
            color: colors.surfaceContainerHighest,
            alignment: Alignment.center,
            child: const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        }

        return Image.memory(
          bytes,
          fit: widget.fit,
          width: double.infinity,
          height: double.infinity,
          gaplessPlayback: true,
          errorBuilder: (context, error, stack) => _error(colors),
        );
      },
    );

    Widget resultado = ClipRRect(
      borderRadius: widget.borderRadius,
      child: widget.conProporcion
          ? AspectRatio(aspectRatio: widget.imagen.proporcion, child: contenido)
          : contenido,
    );

    if (widget.onTap != null) {
      resultado = GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: resultado,
      );
    }

    return resultado;
  }

  Widget _error(ColorScheme colors) {
    final t = AppLocalizations.of(context);

    return Container(
      key: const ValueKey('imagen-error'),
      color: colors.surfaceContainerHighest,
      alignment: Alignment.center,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.broken_image_outlined,
                size: 40,
                color: colors.onSurfaceVariant,
              ),
              TextButton(onPressed: _reintentar, child: Text(t.retry)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Las imágenes de una comunicación, arriba del todo: una sola, a todo el ancho; dos o tres, en un carrusel con puntos.
/// Al tocar una se abre a pantalla completa.
class ImagenesComunicacionCabecera extends StatefulWidget {
  final int comunicacionId;
  final List<ImagenComunicacionModel> imagenes;

  const ImagenesComunicacionCabecera({
    super.key,
    required this.comunicacionId,
    required this.imagenes,
  });

  @override
  State<ImagenesComunicacionCabecera> createState() =>
      _ImagenesComunicacionCabeceraState();
}

class _ImagenesComunicacionCabeceraState
    extends State<ImagenesComunicacionCabecera> {
  /// Ancho que se pide al servidor para la tarjeta: de sobra para una pantalla, sin bajar la imagen entera.
  static const int _anchoTarjeta = 1080;

  final PageController _controller = PageController();
  int _pagina = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _abrir(int indice) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => VisorImagenesPage(
          comunicacionId: widget.comunicacionId,
          imagenes: widget.imagenes,
          inicial: indice,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imagenes = widget.imagenes;

    if (imagenes.isEmpty) return const SizedBox.shrink();

    if (imagenes.length == 1) {
      return Center(
        child: ImagenComunicacionView(
          key: const ValueKey('imagen-unica'),
          comunicacionId: widget.comunicacionId,
          imagen: imagenes.first,
          ancho: _anchoTarjeta,
          onTap: () => _abrir(0),
        ),
      );
    }

    // El carrusel toma la proporción de la primera imagen (entre 4:5 y 16:9) y encaja las demás sin recortarlas
    final proporcion = imagenes.first.proporcion.clamp(0.8, 16 / 9).toDouble();
    final colors = Theme.of(context).colorScheme;

    return Column(
      key: const ValueKey('carrusel'),
      children: [
        AspectRatio(
          aspectRatio: proporcion,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              color: colors.surfaceContainerHighest,
              child: PageView.builder(
                controller: _controller,
                itemCount: imagenes.length,
                onPageChanged: (pagina) => setState(() => _pagina = pagina),
                itemBuilder: (context, indice) => ImagenComunicacionView(
                  comunicacionId: widget.comunicacionId,
                  imagen: imagenes[indice],
                  ancho: _anchoTarjeta,
                  fit: BoxFit.contain,
                  borderRadius: BorderRadius.zero,
                  conProporcion: false,
                  onTap: () => _abrir(indice),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < imagenes.length; i++)
              Container(
                key: ValueKey('punto-$i'),
                width: 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i == _pagina
                      ? colors.primary
                      : colors.onSurfaceVariant.withValues(alpha: 0.3),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Las imágenes a pantalla completa: fondo negro, zoom con dos dedos y deslizar entre ellas. Se cierra con la X o
/// deslizando hacia abajo (mientras no haya zoom).
class VisorImagenesPage extends StatefulWidget {
  final int comunicacionId;
  final List<ImagenComunicacionModel> imagenes;
  final int inicial;

  const VisorImagenesPage({
    super.key,
    required this.comunicacionId,
    required this.imagenes,
    this.inicial = 0,
  });

  @override
  State<VisorImagenesPage> createState() => _VisorImagenesPageState();
}

class _VisorImagenesPageState extends State<VisorImagenesPage> {
  late final PageController _controller = PageController(
    initialPage: widget.inicial,
  );
  late int _pagina = widget.inicial;

  final Map<int, TransformationController> _zooms = {};
  bool _conZoom = false;

  @override
  void dispose() {
    _controller.dispose();

    for (final zoom in _zooms.values) {
      zoom.dispose();
    }

    super.dispose();
  }

  TransformationController _zoomDe(int indice) {
    return _zooms.putIfAbsent(indice, () {
      final zoom = TransformationController();

      zoom.addListener(() {
        final conZoom = zoom.value.getMaxScaleOnAxis() > 1.01;

        if (indice == _pagina && conZoom != _conZoom && mounted) {
          setState(() => _conZoom = conZoom);
        }
      });

      return zoom;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Dismissible(
        key: const ValueKey('visor-descartable'),
        direction: _conZoom ? DismissDirection.none : DismissDirection.down,
        onDismissed: (_) => Navigator.of(context).pop(),
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              physics: _conZoom ? const NeverScrollableScrollPhysics() : null,
              itemCount: widget.imagenes.length,
              onPageChanged: (pagina) {
                setState(() {
                  _pagina = pagina;
                  _conZoom =
                      _zooms[pagina]?.value.getMaxScaleOnAxis() != null &&
                      _zooms[pagina]!.value.getMaxScaleOnAxis() > 1.01;
                });
              },
              itemBuilder: (context, indice) => InteractiveViewer(
                transformationController: _zoomDe(indice),
                minScale: 1,
                maxScale: 5,
                child: Center(
                  child: ImagenComunicacionView(
                    comunicacionId: widget.comunicacionId,
                    imagen: widget.imagenes[indice],
                    fit: BoxFit.contain,
                    borderRadius: BorderRadius.zero,
                  ),
                ),
              ),
            ),

            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  key: const ValueKey('cerrar-visor'),
                  tooltip: t.commImageClose,
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),

            if (widget.imagenes.length > 1)
              SafeArea(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      '${_pagina + 1} / ${widget.imagenes.length}',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
