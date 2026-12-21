import 'package:material_ui/material_ui.dart';

import '../../../core/version/tema_arranque.dart';
import 'pintura.dart';
import 'tema_ano_nuevo.dart';
import 'tema_cancer_mama.dart';
import 'tema_dia_comunitat.dart';
import 'tema_hogueras.dart';
import 'tema_moros_cristianos.dart';
import 'tema_navidad.dart';
import 'tema_pascua.dart';
import 'tema_reyes.dart';
import 'tema_verano.dart';

/// La capa de adornos de la pantalla de arranque: elige el widget del [tema] y le da una sola animación (un solo
/// `AnimationController`, que se libera en `dispose`). Solo se repinta ella, dentro de un `RepaintBoundary`; el resto de la
/// pantalla no se entera. Con "reducir movimiento" no hay animación: los adornos salen quietos en una posición fija.
///
/// Va debajo de todo (escudo, texto y patrocinadores) y no recibe toques: el escudo no se toca.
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
  }

  @override
  void dispose() {
    _controlador?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animacion =
        _controlador ?? AlwaysStoppedAnimation<double>(_instanteQuieto);

    return IgnorePointer(
      child: RepaintBoundary(
        key: const Key('tema_arranque_capa'),
        child: ExcludeSemantics(child: _capa(animacion)),
      ),
    );
  }

  double get _instanteQuieto => switch (widget.tema) {
    TemaArranque.navidad => CapaNavidad.instanteQuieto,
    TemaArranque.anoNuevo => CapaAnoNuevo.instanteQuieto,
    TemaArranque.reyes => CapaReyes.instanteQuieto,
    TemaArranque.pascua => CapaPascua.instanteQuieto,
    TemaArranque.hogueras => CapaHogueras.instanteQuieto,
    TemaArranque.verano => CapaVerano.instanteQuieto,
    TemaArranque.diaComunitat => CapaDiaComunitat.instanteQuieto,
    TemaArranque.morosCristianos => CapaMorosCristianos.instanteQuieto,
    TemaArranque.cancerMama => CapaCancerMama.instanteQuieto,
    TemaArranque.ninguno => 0,
  };

  Widget _capa(Animation<double> t) => switch (widget.tema) {
    TemaArranque.navidad => CapaNavidad(t: t),
    TemaArranque.anoNuevo => CapaAnoNuevo(
      t: t,
      anio: anioQueEmpieza(widget.hoy ?? DateTime.now()),
    ),
    TemaArranque.reyes => CapaReyes(t: t),
    TemaArranque.pascua => CapaPascua(t: t),
    TemaArranque.hogueras => CapaHogueras(t: t),
    TemaArranque.verano => CapaVerano(t: t),
    TemaArranque.diaComunitat => CapaDiaComunitat(t: t),
    TemaArranque.morosCristianos => CapaMorosCristianos(t: t),
    TemaArranque.cancerMama => CapaCancerMama(t: t),
    TemaArranque.ninguno => const SizedBox.shrink(),
  };
}

/// El año que empieza: el de hoy si estamos en enero (o en cualquier mes que no sea diciembre) y el siguiente si estamos
/// en diciembre.
int anioQueEmpieza(DateTime hoy) => hoy.month == 12 ? hoy.year + 1 : hoy.year;
