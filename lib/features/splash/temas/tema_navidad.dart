import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import 'pintura.dart';

/// Copos de nieve cayendo y una guirnalda arriba (por debajo de la barra de estado) con luces que parpadean despacio (azul del club y dorado).
class CapaNavidad extends StatelessWidget {
  const CapaNavidad({super.key, required this.t, required this.c});

  final Animation<double> t;
  final Colocacion c;

  /// Un momento con la nieve repartida y la guirnalda encendida, para "reducir movimiento".
  static const double instanteQuieto = 0.3;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_navidad'),
    size: Size.infinite,
    painter: _PintorNavidad(t, c),
  );
}

final List<Particula> _copos = generarParticulas(11, 25);

class _PintorNavidad extends PintorEscena {
  _PintorNavidad(super.t, super.c);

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

    canvas.save();
    canvas.translate(0, c.arriba);
    _guirnalda(canvas, w, v);
    canvas.restore();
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

/// El gorro de Papá Noel del escudo (solo en Navidad): los `path` de `docs/temas_referencia/navidad_gorro.svg`.
///
/// Va **dentro del mismo `Transform.scale` del escudo** (así late con él), en un `Stack` sin recorte, y en coordenadas
/// relativas al escudo (180 × 220): en el SVG el escudo empieza en x = 90, y = 280 y el gorro está en (180, 284), es decir,
/// en (90, 4) del escudo, apoyado en la pestaña central de arriba y algo inclinado (-9°). El gorro se sale por arriba del
/// recuadro del escudo: por eso el pintor no recorta.
class GorroNavidad extends StatelessWidget {
  const GorroNavidad({super.key});

  static const Size tamanoEscudo = Size(180, 220);

  @override
  Widget build(BuildContext context) => const CustomPaint(
    key: Key('tema_navidad_gorro'),
    size: Size(180, 220),
    painter: _PintorGorro(),
  );
}

final Path _gorroCopa = caminoSvg(
  'M-45 -4 C-40 -38 -16 -66 16 -66 C44 -66 62 -46 70 -18 C58 -30 48 -34 38 -32 C43 -22 45 -12 45 -4 Z',
);
final Path _gorroPliegue = caminoSvg('M38 -32 C30 -42 18 -46 6 -46');
final Path _gorroSombra = caminoSvg(
  'M45 -4 C45 -12 43 -22 38 -32 C33 -31 29 -28 27 -25 C32 -18 34 -10 34 -4Z',
);
final Path _gorroBorla = Path()
  ..addOval(Rect.fromCircle(center: const Offset(71, -12), radius: 10.5));
final Path _gorroBorlaSombra = Path()
  ..addOval(Rect.fromCircle(center: const Offset(68, -15), radius: 4));
final RRect _gorroPelo = RRect.fromRectAndRadius(
  const Rect.fromLTWH(-53, -9, 106, 21),
  const Radius.circular(10.5),
);
final Path _gorroPeloSurco = caminoSvg('M-44 5Q0 11 44 5');

class _PintorGorro extends CustomPainter {
  const _PintorGorro();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(90, 4);
    canvas.rotate(-9 * math.pi / 180);

    canvas.drawPath(_gorroCopa, relleno(const Color(0xFFC81E1E)));
    canvas.drawPath(_gorroPliegue, trazo(const Color(0xFF8E1212), 2.5));
    canvas.drawPath(_gorroSombra, relleno(const Color(0xFFA51616)));
    canvas.drawPath(_gorroBorla, relleno(Colors.white));
    canvas.drawPath(_gorroBorlaSombra, relleno(const Color(0xFFE9EEF4)));
    canvas.drawRRect(_gorroPelo, relleno(Colors.white));
    canvas.drawPath(_gorroPeloSurco, trazo(const Color(0xFFDCE4EC), 3));

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
