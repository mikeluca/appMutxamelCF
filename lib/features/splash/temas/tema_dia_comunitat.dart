import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'pintura.dart';

/// Una cinta ondeando arriba con las cuatro barras rojas sobre amarillo y la franja azul de la senyera, dibujada sencilla,
/// y unas pocas chispas de traca. La cinta va arriba del todo: no se acerca al escudo.
class CapaDiaComunitat extends StatelessWidget {
  const CapaDiaComunitat({super.key, required this.t});

  final Animation<double> t;

  static const double instanteQuieto = 0.2;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_dia_comunitat'),
    size: Size.infinite,
    painter: _PintorDiaComunitat(t),
  );
}

const Color _amarilla = Color(0xFFFCDD09);
const Color _roja = Color(0xFFDA121A);
const Color _azulSenyera = Color(0xFF1D4F9C);

final List<Particula> _chispasTraca = generarParticulas(
  53,
  14,
  ciclos: [4, 5, 6],
);

class _PintorDiaComunitat extends PintorTema {
  _PintorDiaComunitat(super.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    _cinta(canvas, w, v);
    _traca(canvas, w, h, v);
  }

  /// La cinta: franjas verticales de 4 px que suben y bajan con una onda; 9 bandas horizontales (5 amarillas y 4 rojas) y,
  /// a la izquierda, la franja azul con borde blanco.
  void _cinta(Canvas canvas, double w, double v) {
    const alto = 36.0;
    const base = 44.0;
    const paso = 4.0;
    final azulHasta = w * 0.16;
    final banda = alto / 9;

    for (double x = -paso; x < w + paso; x += paso) {
      final dy = math.sin(dosPi * (x / w * 1.5 - v * 3)) * 6;
      final y0 = base + dy;

      if (x < azulHasta) {
        canvas.drawRect(
          Rect.fromLTWH(x, y0, paso + 0.5, alto),
          relleno(_azulSenyera),
        );
        continue;
      }

      canvas.drawRect(
        Rect.fromLTWH(x, y0, paso + 0.5, alto),
        relleno(_amarilla),
      );
      for (var i = 1; i < 9; i += 2) {
        canvas.drawRect(
          Rect.fromLTWH(x, y0 + i * banda, paso + 0.5, banda),
          relleno(_roja),
        );
      }
    }

    // Bordes de la cinta, para que no se confunda con el fondo azul.
    for (final extra in [0.0, alto]) {
      final borde = Path();
      for (double x = -paso; x <= w + paso; x += paso) {
        final y = base + extra + math.sin(dosPi * (x / w * 1.5 - v * 3)) * 6;
        if (x < 0) {
          borde.moveTo(x, y);
        } else {
          borde.lineTo(x, y);
        }
      }
      canvas.drawPath(borde, trazo(Colors.white.withValues(alpha: 0.85), 1.2));
    }
  }

  /// Chispas de traca a los lados, en estallidos cortos.
  void _traca(Canvas canvas, double w, double h, double v) {
    for (final p in _chispasTraca) {
      final u = fr(v * p.ciclos + p.fase);
      if (u > 0.35) continue;

      final lado = p.indice.isEven ? 0.07 : 0.93;
      final centro = Offset(
        w * (lado + (p.x - 0.5) * 0.10),
        h * mezcla(0.26, 0.80, p.y),
      );
      final k = u / 0.35;
      final alpha = 1 - k;

      for (var i = 0; i < 5; i++) {
        final a = dosPi * i / 5 + p.fase * dosPi;
        final dir = Offset(math.cos(a), math.sin(a));

        canvas.drawLine(
          centro + dir * (3 + k * 3),
          centro + dir * (6 + k * 8),
          trazo(
            (p.indice % 3 == 0 ? Colors.white : _amarilla).withValues(
              alpha: alpha,
            ),
            1.8,
          ),
        );
      }
    }
  }
}
