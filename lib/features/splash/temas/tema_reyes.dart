import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import 'pintura.dart';

/// Una estrella de Oriente con estela cruzando despacio la parte de arriba, tres camellos en silueta caminando por el
/// horizonte (abajo, justo encima de los patrocinadores) y un brillo dorado suave.
class CapaReyes extends StatelessWidget {
  const CapaReyes({super.key, required this.t});

  final Animation<double> t;

  static const double instanteQuieto = 0.7;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_reyes'),
    size: Size.infinite,
    painter: _PintorReyes(t),
  );
}

class _PintorReyes extends PintorTema {
  _PintorReyes(super.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    // Brillo dorado suave desde arriba.
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.center,
          colors: [
            AppColors.dorado.withValues(alpha: 0.20),
            AppColors.dorado.withValues(alpha: 0),
          ],
        ).createShader(Offset.zero & size),
    );

    _estrella(canvas, w, h, v);
    _caravana(canvas, w, h, v);
  }

  void _estrella(Canvas canvas, double w, double h, double v) {
    // Cruza una vez por vuelta, de izquierda a derecha, con un pequeño vaivén.
    final u = fr(v);
    final x = mezcla(-40, w + 40, u);
    final y = h * 0.09 + 26 + onda(v, 3) * 7;
    final c = Offset(x, y);

    // Estela: puntos que se apagan hacia atrás.
    for (var i = 1; i <= 14; i++) {
      final k = i / 14;
      canvas.drawCircle(
        Offset(x - i * 7.0, y + i * 1.4 - onda(v, 3, -k * 0.02) * 2),
        mezcla(4.5, 0.8, k),
        relleno(AppColors.dorado.withValues(alpha: 0.55 * (1 - k))),
      );
    }

    canvas.drawCircle(
      c,
      22,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: 0.55),
            AppColors.dorado.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: 22)),
    );
    canvas.drawPath(
      caminoEstrella(c, 13, puntas: 8, hundido: 0.38),
      relleno(const Color(0xFFFFE08A)),
    );
    canvas.drawPath(
      caminoEstrella(c, 13, puntas: 8, hundido: 0.38),
      trazo(Colors.white.withValues(alpha: 0.8), 1),
    );
  }

  void _caravana(Canvas canvas, double w, double h, double v) {
    final color = AppColors.azulOscuro.withValues(alpha: 0.9);
    final base = h - 118;
    final avance = mezcla(-200, w + 40, fr(v));

    // Tres camellos, uno tras otro, con el paso desacompasado.
    for (var i = 0; i < 3; i++) {
      final x = avance - i * 92.0;
      if (x < -60 || x > w + 60) continue;
      _camello(canvas, Offset(x, base - i * 3), color, onda(v, 40, i * 0.3));
    }
  }

  /// Camello en silueta mirando a la derecha. [paso] (-1 a 1) mueve las patas.
  void _camello(Canvas canvas, Offset c, Color color, double paso) {
    final cuerpo = relleno(color);
    final pata = trazo(color, 3.4);

    canvas.drawOval(Rect.fromCenter(center: c, width: 44, height: 17), cuerpo);
    canvas.drawCircle(c.translate(-4, -11), 8, cuerpo);

    // Cuello y cabeza.
    canvas.drawLine(c.translate(15, -3), c.translate(24, -22), trazo(color, 6));
    canvas.save();
    canvas.translate(c.dx + 28, c.dy - 24);
    canvas.rotate(-0.15);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: 14, height: 7),
      cuerpo,
    );
    canvas.restore();

    // Cola.
    canvas.drawLine(c.translate(-21, -2), c.translate(-25, 8), trazo(color, 2));

    // Patas: las dos de cada lado en oposición.
    final balanceo = paso * 5;
    for (final dx in [-13.0, -7.0, 9.0, 15.0]) {
      final lado = dx.isNegative ? 1.0 : -1.0;
      canvas.drawLine(
        c.translate(dx, 6),
        c.translate(dx + balanceo * lado * math.sqrt1_2, 26),
        pata,
      );
    }
  }
}
