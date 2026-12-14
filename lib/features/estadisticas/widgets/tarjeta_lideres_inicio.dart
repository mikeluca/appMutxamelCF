import 'package:material_ui/material_ui.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../models/estadisticas_model.dart';
import '../pages/estadisticas_temporada_page.dart';
import '../services/estadisticas_service.dart';
import 'estadisticas_widgets.dart';

/// "Líderes del Primer Equipo" en Inicio: el máximo goleador y la racha de los últimos 5 partidos. Abre las
/// estadísticas del equipo. El id del equipo sale de /public/estadisticas/equipos. Si el endpoint falla o no hay datos,
/// no se pinta nada (sin errores visibles en Inicio).
class TarjetaLideresInicio extends StatefulWidget {
  /// El nombre del equipo que se busca en la lista (el Primer Equipo); si no está, el primero de la lista.
  static const String nombrePrimerEquipo = 'Primer Equipo';

  /// Incrementar este valor vuelve a pedir los datos (pull to refresh de Inicio).
  final int recarga;

  /// Solo para tests: sustituye al servicio real.
  final EstadisticasService? service;

  const TarjetaLideresInicio({super.key, this.recarga = 0, this.service});

  @override
  State<TarjetaLideresInicio> createState() => _TarjetaLideresInicioState();
}

class _TarjetaLideresInicioState extends State<TarjetaLideresInicio> {
  late final EstadisticasService _service =
      widget.service ?? EstadisticasService.compartido;

  EquipoEstadisticas? _equipo;
  EstadisticasEquipo? _datos;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  @override
  void didUpdateWidget(TarjetaLideresInicio viejo) {
    super.didUpdateWidget(viejo);

    if (viejo.recarga != widget.recarga) _cargar(forzar: true);
  }

  Future<void> _cargar({bool forzar = false}) async {
    try {
      final equipos = await _service.equipos();

      if (equipos.isEmpty) return _ocultar();

      final equipo = equipos.firstWhere(
        (e) =>
            e.nombre.toLowerCase() ==
            TarjetaLideresInicio.nombrePrimerEquipo.toLowerCase(),
        orElse: () => equipos.first,
      );
      final datos = await _service.estadisticasEquipo(
        equipo.equipoId,
        forzar: forzar,
      );

      if (!mounted) return;

      setState(() {
        _equipo = equipo;
        _datos = datos;
      });
    } catch (_) {
      _ocultar();
    }
  }

  void _ocultar() {
    if (mounted && _datos != null) {
      setState(() {
        _equipo = null;
        _datos = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final equipo = _equipo;
    final datos = _datos;

    if (equipo == null || datos == null) return const SizedBox.shrink();

    final goleador = datos.lideresGoles.isEmpty
        ? null
        : datos.lideresGoles.first;
    // La API da la racha del más antiguo al más reciente: los 5 últimos, con el más reciente a la izquierda.
    final ultimos = datos.racha.reversed.take(5).toList();

    if (goleador == null && ultimos.isEmpty) return const SizedBox.shrink();

    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Card(
        key: const ValueKey('tarjeta-lideres-inicio'),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => EstadisticasTemporadaPage(
                equipoId: equipo.equipoId,
                nombreEquipo: equipo.nombre,
                service: widget.service,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.insights, size: 18, color: colors.primary),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        t.statsHomeCardTitle,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: colors.primary,
                        ),
                      ),
                    ),
                    Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
                  ],
                ),
                if (goleador != null) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      AvatarEstadistica(
                        fotoBase64: goleador.fotoBase64,
                        iniciales:
                            goleador.dorsal?.toString() ?? goleador.iniciales,
                        radio: 22,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t.statsTopScorer,
                              style: TextStyle(
                                fontSize: 12,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            Text(
                              goleador.nombre,
                              key: const ValueKey('lideres-inicio-goleador'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: colors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        t.statsGoalsCount(goleador.goles),
                        key: const ValueKey('lideres-inicio-goles'),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: colors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
                if (ultimos.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    t.statsLastFive,
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    key: const ValueKey('lideres-inicio-racha'),
                    children: [
                      for (final p in ultimos)
                        Container(
                          key: ValueKey('inicio-racha-${p.partidoId}'),
                          width: 30,
                          height: 30,
                          margin: const EdgeInsets.only(right: 6),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: ColoresEstadisticas.letra(p.letra),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            letraRacha(t, p.letra),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
