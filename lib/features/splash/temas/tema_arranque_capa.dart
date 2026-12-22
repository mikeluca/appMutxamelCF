import 'package:material_ui/material_ui.dart';

import '../../../core/version/tema_arranque.dart';
import 'pintura.dart';
import 'tema_ano_nuevo.dart';
import 'tema_cancer_mama.dart';
import 'tema_dia_comunitat.dart';
import 'tema_moros_cristianos.dart';
import 'tema_navidad.dart';
import 'tema_reyes.dart';
import 'tema_verano.dart';

/// La capa de adornos de la pantalla de arranque: elige el widget del [tema] y le da una sola animación (un solo
/// `AnimationController`, que se libera en `dispose`). Solo se repinta ella, dentro de un `RepaintBoundary`; el resto de la
/// pantalla no se entera. Con "reducir movimiento" no hay animación: los adornos salen quietos en una posición fija.
///
/// Va debajo de todo (escudo, texto y patrocinadores) y no recibe toques. Lo de arriba cuelga de debajo de la barra de
/// estado y el notch; las escenas de abajo se apoyan justo encima de los patrocinadores (ver [Colocacion]).
///
/// El 9 d'Octubre usa la imagen de la Senyera: la capa la precarga (`precacheImage`) en cuanto llega el tema y no pinta la
/// bandera hasta tenerla.
class TemaArranqueCapa extends StatefulWidget {
  const TemaArranqueCapa({super.key, required this.tema, this.hoy});

  final TemaArranque tema;

  /// El día de hoy (para el año de Año Nuevo). Por defecto, `DateTime.now()`.
  final DateTime? hoy;

  @override
  State<TemaArranqueCapa> createState() => _TemaArranqueCapaState();
}

class _TemaArranqueCapaState extends State<TemaArranqueCapa>
    with SingleTickerProviderStateMixin {
  AnimationController? _controlador;
  bool _quieto = false;

  ImageStream? _flujo;
  ImageStreamListener? _escuchador;
  ImageInfo? _senyera;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _quieto = MediaQuery.disableAnimationsOf(context);

    if (_quieto) {
      _controlador?.dispose();
      _controlador = null;
    } else {
      _controlador ??= AnimationController(vsync: this, duration: vueltaAdornos)
        ..repeat();
    }

    _cargarImagenes();
  }

  @override
  void didUpdateWidget(covariant TemaArranqueCapa oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.tema != widget.tema) _cargarImagenes();
  }

  /// Solo el 9 d'Octubre lleva imagen.
  void _cargarImagenes() {
    if (widget.tema != TemaArranque.diaComunitat) {
      _soltarImagenes();
      return;
    }

    if (_flujo != null) return;

    const proveedor = AssetImage(CapaDiaComunitat.rutaSenyera);

    // Se precarga al llegar el tema; el flujo la entrega a la capa en cuanto está decodificada.
    precacheImage(
      proveedor,
      context,
      onError: (e, s) {
        debugPrint('NO SE PUDO PRECARGAR LA SENYERA: $e');
      },
    );

    final flujo = proveedor.resolve(createLocalImageConfiguration(context));
    late final ImageStreamListener escuchador;

    escuchador = ImageStreamListener((info, sincrono) {
      // Cada oyente recibe su propio `ImageInfo` (el flujo ya lo clonó para él): es suyo y tiene que liberarlo.
      if (!mounted) {
        info.dispose();
        return;
      }

      final anterior = _senyera;
      _senyera = info;

      if (!sincrono) {
        setState(() {});
      }

      anterior?.dispose();
    }, onError: (e, s) => debugPrint('NO SE PUDO CARGAR LA SENYERA: $e'));

    _flujo = flujo;
    _escuchador = escuchador;
    flujo.addListener(escuchador);
  }

  void _soltarImagenes() {
    final escuchador = _escuchador;

    if (escuchador != null) _flujo?.removeListener(escuchador);

    _flujo = null;
    _escuchador = null;
    _senyera?.dispose();
    _senyera = null;
  }

  @override
  void dispose() {
    _soltarImagenes();
    _controlador?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animacion =
        _controlador ?? AlwaysStoppedAnimation<double>(_instanteQuieto);
    final sistema = MediaQuery.viewPaddingOf(context);

    return IgnorePointer(
      child: RepaintBoundary(
        key: const Key('tema_arranque_capa'),
        child: ExcludeSemantics(
          child: LayoutBuilder(
            builder: (context, restricciones) => _capa(
              animacion,
              Colocacion(
                size: restricciones.biggest,
                arriba: sistema.top,
                abajo: sistema.bottom,
              ),
            ),
          ),
        ),
      ),
    );
  }

  double get _instanteQuieto => switch (widget.tema) {
    TemaArranque.navidad => CapaNavidad.instanteQuieto,
    TemaArranque.anoNuevo => CapaAnoNuevo.instanteQuieto,
    TemaArranque.reyes => CapaReyes.instanteQuieto,
    TemaArranque.verano => CapaVerano.instanteQuieto,
    TemaArranque.diaComunitat => CapaDiaComunitat.instanteQuieto,
    TemaArranque.morosCristianos => CapaMorosCristianos.instanteQuieto,
    TemaArranque.cancerMama => CapaCancerMama.instanteQuieto,
    TemaArranque.ninguno => 0,
  };

  Widget _capa(Animation<double> t, Colocacion c) => switch (widget.tema) {
    TemaArranque.navidad => CapaNavidad(t: t, c: c),
    TemaArranque.anoNuevo => CapaAnoNuevo(
      t: t,
      anio: anioQueEmpieza(widget.hoy ?? DateTime.now()),
    ),
    TemaArranque.reyes => CapaReyes(t: t, c: c),
    TemaArranque.verano => CapaVerano(t: t, c: c),
    TemaArranque.diaComunitat => CapaDiaComunitat(
      t: t,
      c: c,
      senyera: _senyera?.image,
    ),
    TemaArranque.morosCristianos => CapaMorosCristianos(t: t, c: c),
    TemaArranque.cancerMama => CapaCancerMama(t: t),
    TemaArranque.ninguno => const SizedBox.shrink(),
  };
}

/// El año que empieza: el de hoy si estamos en enero (o en cualquier mes que no sea diciembre) y el siguiente si estamos
/// en diciembre.
int anioQueEmpieza(DateTime hoy) => hoy.month == 12 ? hoy.year + 1 : hoy.year;
