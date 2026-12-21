import 'package:material_ui/material_ui.dart';

import 'pintura.dart';

/// Un lazo rosa a un lado del escudo (no encima), un tono rosa muy suave de fondo y unos pocos pétalos rosas cayendo
/// despacio. Tono sereno: nada de confeti ni brillos.
class CapaCancerMama extends StatelessWidget {
  const CapaCancerMama({super.key, required this.t});

  final Animation<double> t;

  static const double instanteQuieto = 0.4;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_cancer_mama'),
    size: Size.infinite,
    painter: _PintorCancerMama(t),
  );
}

const Color _rosa = Color(0xFFF06292);

final List<Particula> _petalosRosa = generarParticulas(79, 8, ciclos: [1]);

class _PintorCancerMama extends PintorTema {
  _PintorCancerMama(super.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    // Tono rosa muy suave.
    canvas.drawRect(
      Offset.zero & size,
      relleno(const Color(0xFFFF80AB).withValues(alpha: 0.12)),
    );

    for (final p in _petalosRosa) {
      final y = fr(v * p.ciclos + p.fase) * (h + 24) - 12;
      final x = p.x * w + onda(v, 2, p.fase) * 14;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(dosPi * fr(v * 2 + p.fase));
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset.zero,
          width: mezcla(8, 12, p.tamano),
          height: mezcla(4.5, 6.5, p.tamano),
        ),
        relleno(const Color(0xFFF8BBD0).withValues(alpha: 0.75)),
      );
      canvas.restore();
    }

    // El lazo, a la izquierda del escudo (que ocupa 180 px en el centro) y a media altura.
    final hueco = (w - 180) / 2;
    final ancho = (hueco * 0.62).clamp(24.0, 52.0);
    _lazo(canvas, Offset(hueco / 2, h / 2 - 8), ancho);
  }

  /// El lazo clásico: un bucle arriba y dos colas que se cruzan. [ancho] es lo que mide de lado a lado.
  void _lazo(Canvas canvas, Offset c, double ancho) {
    final e = ancho / 1.5; // 1 unidad del dibujo
    Offset p(double x, double y) => Offset(c.dx + x * e, c.dy + y * e);

    final path = Path()
      ..moveTo(p(-0.7, 1.3).dx, p(-0.7, 1.3).dy)
      ..lineTo(p(0.2, -0.35).dx, p(0.2, -0.35).dy)
      ..cubicTo(
        p(0.55, -0.95).dx,
        p(0.55, -0.95).dy,
        p(0.35, -1.35).dx,
        p(0.35, -1.35).dy,
        p(0, -1.35).dx,
        p(0, -1.35).dy,
      )
      ..cubicTo(
        p(-0.35, -1.35).dx,
        p(-0.35, -1.35).dy,
        p(-0.55, -0.95).dx,
        p(-0.55, -0.95).dy,
        p(-0.2, -0.35).dx,
        p(-0.2, -0.35).dy,
      )
      ..lineTo(p(0.7, 1.3).dx, p(0.7, 1.3).dy);

    canvas.drawPath(path, trazo(_rosa, (ancho * 0.17).clamp(4.0, 9.0)));
    canvas.drawPath(
      path,
      trazo(
        Colors.white.withValues(alpha: 0.35),
        (ancho * 0.04).clamp(1.0, 2.0),
      ),
    );
  }
}
