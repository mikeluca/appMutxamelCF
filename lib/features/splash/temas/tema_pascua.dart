import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import 'pintura.dart';

/// Huevos de Pascua decorados apoyados abajo, a los lados, y unos pétalos que flotan.
class CapaPascua extends StatelessWidget {
  const CapaPascua({super.key, required this.t});

  final Animation<double> t;

  static const double instanteQuieto = 0.4;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_pascua'),
    size: Size.infinite,
    painter: _PintorPascua(t),
  );
}

final List<Particula> _petalos = generarParticulas(37, 10, ciclos: [1, 2]);

const List<Color> _coloresPetalo = [
  Color(0xFFFFB3D1),
  Color(0xFFFFF1A6),
  Colors.white,
  Color(0xFFD9C2FF),
];

class _PintorPascua extends PintorTema {
  _PintorPascua(super.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    for (final p in _petalos) {
      final y = fr(v * p.ciclos + p.fase) * (h + 24) - 12;
      final x = p.x * w + onda(v, 3, p.fase) * 16;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(dosPi * fr(v * 3 + p.fase));
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset.zero,
          width: mezcla(7, 12, p.tamano),
          height: mezcla(4, 7, p.tamano),
        ),
        relleno(
          _coloresPetalo[p.indice % _coloresPetalo.length].withValues(
            alpha: 0.8,
          ),
        ),
      );
      canvas.restore();
    }

    // Huevos apoyados abajo, a los lados (detrás de los patrocinadores).
    final suelo = h - 40;
    _huevo(canvas, Offset(w * 0.06, suelo), 15, const Color(0xFFFF8FB8), 0);
    _huevo(canvas, Offset(w * 0.17, suelo + 4), 12, AppColors.dorado, 1);
    _huevo(canvas, Offset(w * 0.83, suelo + 4), 12, const Color(0xFF8FD6B0), 2);
    _huevo(canvas, Offset(w * 0.94, suelo), 15, const Color(0xFFB69CFF), 3);
  }

  /// Un huevo de ancho [r]*2 con rayas (en zigzag) y puntos; [estilo] cambia la decoración.
  void _huevo(Canvas canvas, Offset base, double r, Color color, int estilo) {
    final alto = r * 1.35;
    final centro = base.translate(0, -alto);
    final oval = Rect.fromCenter(
      center: centro,
      width: r * 2,
      height: alto * 2,
    );

    canvas.save();
    canvas.clipPath(Path()..addOval(oval));
    canvas.drawRect(oval, relleno(color));

    final claro = Colors.white.withValues(alpha: 0.85);

    if (estilo.isEven) {
      // Bandas horizontales.
      for (var i = -1; i <= 1; i += 2) {
        canvas.drawRect(
          Rect.fromCenter(
            center: centro.translate(0, i * alto * 0.35),
            width: r * 2.2,
            height: r * 0.28,
          ),
          relleno(claro),
        );
      }
    } else {
      // Zigzag.
      final zig = Path()..moveTo(centro.dx - r, centro.dy);
      for (var i = 0; i < 6; i++) {
        zig.lineTo(
          centro.dx - r + (i + 1) * r / 3,
          centro.dy + (i.isEven ? -r * 0.3 : r * 0.3),
        );
      }
      canvas.drawPath(zig, trazo(claro, 2.2));
    }

    for (final d in [
      Offset(-r * 0.4, -alto * 0.62),
      Offset(r * 0.35, -alto * 0.7),
      Offset(0, alto * 0.7),
    ]) {
      canvas.drawCircle(centro + d, r * 0.13, relleno(claro));
    }

    canvas.restore();

    // Un brillo y el contorno.
    canvas.drawOval(
      Rect.fromCenter(
        center: centro.translate(-r * 0.4, -alto * 0.35),
        width: r * 0.3,
        height: r * 0.55,
      ),
      relleno(Colors.white.withValues(alpha: 0.35)),
    );
    canvas.drawOval(oval, trazo(Colors.black.withValues(alpha: 0.18), 1));
  }
}
