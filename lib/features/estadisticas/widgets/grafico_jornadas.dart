import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../models/estadisticas_model.dart';
import 'estadisticas_widgets.dart';

/// Gráfico de barras "jornada a jornada": una barra por partido que cuenta, de altura los minutos jugados sobre la
/// duración (90 como mínimo). El color dice cómo estuvo (titular, entra de suplente, convocado sin jugar, no
/// convocado). Va en orden inverso: el partido más reciente, a la izquierda, y el gráfico arranca ahí, sin desplazar. Un balón encima marca los goles (con el número si son varios); sin minutos fiables, barra rayada.
class GraficoJornadas extends StatelessWidget {
  static const double altoBarras = 120;
  static const double anchoBarra = 26;

  final List<PartidoDeJugador> partidos;
  final void Function(PartidoDeJugador partido)? alTocar;

  const GraficoJornadas({super.key, required this.partidos, this.alTocar});

  static Color colorDe(BuildContext context, EstadoEnPartido estado) =>
      switch (estado) {
        EstadoEnPartido.titular => azulBarras(context),
        EstadoEnPartido.entraDeSuplente => AppColors.azul.withValues(
          alpha: 0.55,
        ),
        EstadoEnPartido.convocadoSinJugar => AppColors.dorado,
        EstadoEnPartido.noConvocado => AppColors.gris.withValues(alpha: 0.5),
        EstadoEnPartido.sinDatos => AppColors.gris,
      };

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    var duracion = 90;
    for (final p in partidos) {
      if ((p.minutos ?? 0) > duracion) duracion = p.minutos!;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          key: const ValueKey('grafico-jornadas'),
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < partidos.length; i++)
                _Barra(
                  partido: partidos[i],
                  // Sin jornada, el número de orden del partido (la lista llega con el último primero).
                  etiqueta: t.statsRound(
                    partidos[i].jornada ?? partidos.length - i,
                  ),
                  duracion: duracion,
                  color: colorDe(context, partidos[i].estado),
                  alTocar: alTocar,
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          key: const ValueKey('leyenda-grafico'),
          spacing: 12,
          runSpacing: 4,
          children: [
            _Leyenda(
              color: colorDe(context, EstadoEnPartido.titular),
              texto: t.statsLegendStarter,
            ),
            _Leyenda(
              color: colorDe(context, EstadoEnPartido.entraDeSuplente),
              texto: t.statsLegendSubIn,
            ),
            _Leyenda(
              color: colorDe(context, EstadoEnPartido.convocadoSinJugar),
              texto: t.statsLegendBench,
            ),
            _Leyenda(
              color: colorDe(context, EstadoEnPartido.noConvocado),
              texto: t.statsLegendNotCalled,
            ),
            if (partidos.any((p) => p.estado == EstadoEnPartido.sinDatos))
              _Leyenda(
                color: colorDe(context, EstadoEnPartido.sinDatos),
                texto: t.statsLegendNoData,
                rayada: true,
              ),
          ],
        ),
        Text(
          '90\'',
          style: TextStyle(fontSize: 10, color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _Barra extends StatelessWidget {
  final PartidoDeJugador partido;
  final String etiqueta;
  final int duracion;
  final Color color;
  final void Function(PartidoDeJugador)? alTocar;

  const _Barra({
    required this.partido,
    required this.etiqueta,
    required this.duracion,
    required this.color,
    this.alTocar,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final estado = partido.estado;

    // Alto de la barra: los minutos sobre la duración; quien no juega deja una base mínima; sin datos, media barra rayada.
    final double alto = switch (estado) {
      EstadoEnPartido.sinDatos => GraficoJornadas.altoBarras * 0.4,
      EstadoEnPartido.titular || EstadoEnPartido.entraDeSuplente =>
        ((partido.minutos ?? 0) / duracion * GraficoJornadas.altoBarras).clamp(
          3.0,
          GraficoJornadas.altoBarras,
        ),
      _ => 4,
    };

    return InkWell(
      key: ValueKey('barra-${partido.partidoId}'),
      onTap: alTocar == null ? null : () => alTocar!(partido),
      child: SizedBox(
        width: GraficoJornadas.anchoBarra + 10,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 34,
              child: partido.goles > 0
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.sports_soccer,
                          key: ValueKey('gol-${partido.partidoId}'),
                          size: 16,
                          color: colors.onSurface,
                        ),
                        if (partido.goles > 1)
                          Text(
                            '${partido.goles}',
                            key: ValueKey('goles-${partido.partidoId}'),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                      ],
                    )
                  : null,
            ),
            SizedBox(
              height: GraficoJornadas.altoBarras,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: estado == EstadoEnPartido.sinDatos
                    ? SizedBox(
                        key: ValueKey('barra-rayada-${partido.partidoId}'),
                        width: GraficoJornadas.anchoBarra,
                        height: alto,
                        child: CustomPaint(painter: _Rayas(color)),
                      )
                    : Container(
                        width: GraficoJornadas.anchoBarra,
                        height: alto,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(4),
                          ),
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              etiqueta,
              style: TextStyle(fontSize: 10, color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

/// Barra rayada en diagonal: minutos desconocidos.
class _Rayas extends CustomPainter {
  final Color color;

  _Rayas(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndCorners(
        Offset.zero & size,
        topLeft: const Radius.circular(4),
        topRight: const Radius.circular(4),
      ),
    );
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = color.withValues(alpha: 0.25),
    );

    final trazo = Paint()
      ..color = color
      ..strokeWidth = 2;

    for (double x = -size.height; x < size.width; x += 7) {
      canvas.drawLine(
        Offset(x, size.height),
        Offset(x + size.height, 0),
        trazo,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_Rayas viejo) => viejo.color != color;
}

class _Leyenda extends StatelessWidget {
  final Color color;
  final String texto;
  final bool rayada;

  const _Leyenda({
    required this.color,
    required this.texto,
    this.rayada = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 12,
          height: 12,
          child: rayada
              ? CustomPaint(painter: _Rayas(color))
              : DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
        ),
        const SizedBox(width: 4),
        Text(
          texto,
          style: TextStyle(
            fontSize: 11,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
