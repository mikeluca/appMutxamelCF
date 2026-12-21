import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import 'pintura.dart';

/// Confeti de colores cayendo, serpentinas en las esquinas de arriba y el número del año, grande y semitransparente, al
/// fondo.
class CapaAnoNuevo extends StatelessWidget {
  const CapaAnoNuevo({super.key, required this.t, required this.anio});

  final Animation<double> t;

  /// El año que empieza.
  final int anio;

  static const double instanteQuieto = 0.3;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_ano_nuevo'),
    size: Size.infinite,
    painter: _PintorAnoNuevo(t, anio),
  );
}

final List<Particula> _confeti = generarParticulas(23, 40, ciclos: [2, 3, 4]);

const List<Color> _coloresConfeti = [
  AppColors.dorado,
  Colors.white,
  Color(0xFFE5484D),
  Color(0xFF4CC38A),
  Color(0xFFFF9EC4),
  Color(0xFFB69CFF),
];

class _PintorAnoNuevo extends PintorTema {
  _PintorAnoNuevo(super.t, this.anio);

  final int anio;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    _numero(canvas, size);

    for (final p in _confeti) {
      final y = fr(v * p.ciclos + p.fase) * (h + 30) - 15;
      final x = p.x * w + onda(v, 3, p.fase) * 12;
      final giro = dosPi * fr(v * (p.ciclos + 2) + p.fase);
      final ancho = mezcla(5, 9, p.tamano);

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(giro);
      canvas.drawRect(
        Rect.fromCenter(center: Offset.zero, width: ancho, height: ancho * 0.5),
        relleno(
          _coloresConfeti[p.indice % _coloresConfeti.length].withValues(
            alpha: 0.85,
          ),
        ),
      );
      canvas.restore();
    }

    _serpentina(canvas, w, v, izquierda: true);
    _serpentina(canvas, w, v, izquierda: false);
  }

  /// El año al fondo, detrás de todo: casi transparente para no restar legibilidad.
  void _numero(Canvas canvas, Size size) {
    final texto = TextPainter(
      text: TextSpan(
        text: '$anio',
        style: TextStyle(
          fontSize: size.width * 0.42,
          fontWeight: FontWeight.w900,
          color: Colors.white.withValues(alpha: 0.07),
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();

    texto.paint(
      canvas,
      Offset(
        (size.width - texto.width) / 2,
        size.height * 0.5 - texto.height / 2 - size.height * 0.18,
      ),
    );
  }

  void _serpentina(
    Canvas canvas,
    double w,
    double v, {
    required bool izquierda,
  }) {
    final lado = izquierda ? 1.0 : -1.0;
    final x0 = izquierda ? 0.0 : w;
    final colores = [AppColors.dorado, const Color(0xFFFF9EC4), Colors.white];

    for (var k = 0; k < colores.length; k++) {
      final balanceo = onda(v, 2, k * 0.2) * 6;
      final path = Path()..moveTo(x0, 6.0 + k * 5);
      path.cubicTo(
        x0 + lado * 40,
        20 + k * 8 + balanceo,
        x0 + lado * 18,
        60 + k * 6,
        x0 + lado * (46 + k * 6) + balanceo,
        96 + k * 10,
      );
      canvas.drawPath(path, trazo(colores[k].withValues(alpha: 0.85), 3.5));
    }
  }
}
