import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'pintura.dart';

/// Chispas y pavesas subiendo desde abajo (naranja y amarillo) y unos fuegos artificiales sencillos que se abren arriba
/// de vez en cuando, como el «castillo» de la Nit de Sant Joan. Sin llamas.
class CapaHogueras extends StatelessWidget {
  const CapaHogueras({super.key, required this.t});

  final Animation<double> t;

  /// Un fuego artificial abierto a media explosión.
  static const double instanteQuieto = 0.3;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_hogueras'),
    size: Size.infinite,
    painter: _PintorHogueras(t),
  );
}

final List<Particula> _chispas = generarParticulas(41, 36, ciclos: [2, 3, 4]);

const List<Color> _coloresChispa = [
  Color(0xFFFF8A1F),
  Color(0xFFFFC23D),
  Color(0xFFFFE27A),
];

/// Posición relativa, desfase en el ciclo y color de cada uno de los tres fuegos.
const List<(double, double, double, Color)> _fuegos = [
  (0.22, 0.17, 0.0, Color(0xFFFFB347)),
  (0.78, 0.22, 0.33, Color(0xFFFF6F91)),
  (0.5, 0.11, 0.66, Color(0xFFFFE27A)),
];

class _PintorHogueras extends PintorTema {
  _PintorHogueras(super.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    for (final p in _chispas) {
      final u = fr(v * p.ciclos + p.fase);
      final y = h - u * (h * 0.6);
      final x = p.x * w + onda(v, 3, p.fase) * 14 * u;
      final alpha = (1 - u) * 0.9;

      canvas.drawCircle(
        Offset(x, y),
        mezcla(1, 2.6, p.tamano) * (1 - u * 0.5),
        relleno(
          _coloresChispa[p.indice % _coloresChispa.length].withValues(
            alpha: alpha,
          ),
        ),
      );
    }

    for (final f in _fuegos) {
      // Cada fuego se repite cada 5 s; solo se ve la primera parte del ciclo.
      final u = fr(v * 4 + f.$3) / 0.45;
      if (u >= 1) continue;
      _fuego(canvas, Offset(f.$1 * w, f.$2 * h + 30), u, f.$4);
    }
  }

  void _fuego(Canvas canvas, Offset c, double u, Color color) {
    final salida = Curves.easeOut.transform(u);
    final radio = salida * 52;
    final alpha = (1 - u).clamp(0.0, 1.0) * 0.95;

    for (var i = 0; i < 14; i++) {
      final a = dosPi * i / 14;
      final dir = Offset(math.cos(a), math.sin(a));
      final fin = c + dir * radio;

      canvas.drawLine(
        c + dir * radio * 0.6,
        fin,
        trazo(color.withValues(alpha: alpha), 2),
      );
      canvas.drawCircle(fin, 2, relleno(Colors.white.withValues(alpha: alpha)));
    }

    canvas.drawCircle(
      c,
      4 * (1 - u),
      relleno(Colors.white.withValues(alpha: alpha)),
    );
  }
}
