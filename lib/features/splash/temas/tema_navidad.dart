import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import 'pintura.dart';

/// Copos de nieve cayendo y una guirnalda arriba con luces que parpadean despacio (azul del club y dorado).
class CapaNavidad extends StatelessWidget {
  const CapaNavidad({super.key, required this.t});

  final Animation<double> t;

  /// Un momento con la nieve repartida y la guirnalda encendida, para "reducir movimiento".
  static const double instanteQuieto = 0.3;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_navidad'),
    size: Size.infinite,
    painter: _PintorNavidad(t),
  );
}

final List<Particula> _copos = generarParticulas(11, 25);

class _PintorNavidad extends PintorTema {
  _PintorNavidad(super.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    // Copos: de 1,5 a 4,5 px, blancos y semitransparentes.
    for (final p in _copos) {
      final radio = mezcla(1.5, 4.5, p.tamano);
      final y = fr(v * p.ciclos + p.fase) * (h + 20) - 10;
      final x = p.x * w + onda(v, 2, p.fase) * 10;

      canvas.drawCircle(
        Offset(x, y),
        radio,
        relleno(Colors.white.withValues(alpha: mezcla(0.45, 0.85, p.tamano))),
      );
    }

    _guirnalda(canvas, w, v);
  }

  void _guirnalda(Canvas canvas, double w, double v) {
    const tramos = 4;
    final ancho = w / tramos;
    const baseY = 34.0;
    const caida = 22.0;

    final cable = Path()..moveTo(0, baseY);
    for (var i = 0; i < tramos; i++) {
      cable.quadraticBezierTo(
        ancho * i + ancho / 2,
        baseY + caida * 2,
        ancho * (i + 1),
        baseY,
      );
    }
    canvas.drawPath(cable, trazo(const Color(0xFF2E7D4F), 2.5));

    const luces = 16;
    for (var i = 0; i < luces; i++) {
      final u = (i + 0.5) / luces;
      final tramo = (u * tramos).floor();
      final local = u * tramos - tramo;
      // Punto de la curva cuadrática del tramo.
      final x0 = ancho * tramo;
      final x1 = x0 + ancho / 2;
      final x2 = x0 + ancho;
      final x =
          (1 - local) * (1 - local) * x0 +
          2 * (1 - local) * local * x1 +
          local * local * x2;
      final y =
          (1 - local) * (1 - local) * baseY +
          2 * (1 - local) * local * (baseY + caida * 2) +
          local * local * baseY;

      final dorada = i.isOdd;
      final color = dorada ? AppColors.dorado : AppColors.azul;
      // Parpadeo lento: cada luz con su fase.
      final brillo = 0.5 + 0.5 * math.sin(dosPi * (v * 4 + i * 0.173));
      final alpha = 0.45 + 0.55 * brillo;

      canvas.drawCircle(
        Offset(x, y + 7),
        9,
        relleno(Colors.white.withValues(alpha: 0.10 + 0.20 * brillo)),
      );
      canvas.drawCircle(
        Offset(x, y + 7),
        4.5,
        relleno(color.withValues(alpha: alpha)),
      );
      canvas.drawCircle(
        Offset(x, y + 7),
        4.5,
        trazo(Colors.white.withValues(alpha: 0.55 * alpha), 1),
      );
    }
  }
}
