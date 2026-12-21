import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import 'pintura.dart';

/// Banderines y estandartes de colores (rojo, verde, dorado y blanco) colgando arriba, sin escudos ni emblemas ni símbolos
/// religiosos, y un poco de humo de pólvora que se deshace abajo.
class CapaMorosCristianos extends StatelessWidget {
  const CapaMorosCristianos({super.key, required this.t});

  final Animation<double> t;

  static const double instanteQuieto = 0.25;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_moros_cristians'),
    size: Size.infinite,
    painter: _PintorMorosCristianos(t),
  );
}

const List<Color> _coloresBanderin = [
  Color(0xFFC62828),
  Color(0xFF2E8B57),
  AppColors.dorado,
  Color(0xFFFFFDF8),
];

final List<Particula> _humo = generarParticulas(67, 8, ciclos: [1, 2]);

class _PintorMorosCristianos extends PintorTema {
  _PintorMorosCristianos(super.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    _humoPolvora(canvas, w, h, v);
    _banderines(canvas, w, v);
    _estandarte(canvas, Offset(w * 0.07, 70), 0, v);
    _estandarte(canvas, Offset(w * 0.93, 70), 2, v);
  }

  /// Una cuerda con banderines triangulares que se mecen un poco.
  void _banderines(Canvas canvas, double w, double v) {
    const tramos = 2;
    final ancho = w / tramos;
    const base = 16.0;
    const caida = 20.0;

    Offset punto(double u) {
      final tramo = (u * tramos).floor().clamp(0, tramos - 1);
      final local = u * tramos - tramo;
      final x0 = ancho * tramo;
      final x =
          (1 - local) * (1 - local) * x0 +
          2 * (1 - local) * local * (x0 + ancho / 2) +
          local * local * (x0 + ancho);
      final y =
          (1 - local) * (1 - local) * base +
          2 * (1 - local) * local * (base + caida * 2) +
          local * local * base;
      return Offset(x, y);
    }

    final cuerda = Path()..moveTo(0, base);
    for (var i = 0; i < tramos; i++) {
      cuerda.quadraticBezierTo(
        ancho * i + ancho / 2,
        base + caida * 2,
        ancho * (i + 1),
        base,
      );
    }
    canvas.drawPath(cuerda, trazo(Colors.white.withValues(alpha: 0.7), 1.5));

    const cuantos = 14;
    for (var i = 0; i < cuantos; i++) {
      final p = punto((i + 0.5) / cuantos);
      final balanceo = onda(v, 3, i * 0.11) * 2.5;
      final banderin = Path()
        ..moveTo(p.dx - 8, p.dy)
        ..lineTo(p.dx + 8, p.dy)
        ..lineTo(p.dx + balanceo, p.dy + 20)
        ..close();

      canvas.drawPath(
        banderin,
        relleno(
          _coloresBanderin[i % _coloresBanderin.length].withValues(alpha: 0.95),
        ),
      );
    }
  }

  /// Un estandarte colgando de un asta: tela de franjas con la parte de abajo en cola de golondrina, sin emblemas.
  void _estandarte(Canvas canvas, Offset arriba, int estilo, double v) {
    const ancho = 26.0;
    const largo = 78.0;
    final balanceo = onda(v, 2, estilo * 0.17) * 3;

    // Asta.
    canvas.drawLine(
      arriba.translate(-ancho / 2 - 4, -4),
      arriba.translate(ancho / 2 + 4, -4),
      trazo(AppColors.dorado, 3),
    );

    final tela = Path()
      ..moveTo(arriba.dx - ancho / 2, arriba.dy)
      ..lineTo(arriba.dx + ancho / 2, arriba.dy)
      ..lineTo(arriba.dx + ancho / 2 + balanceo, arriba.dy + largo)
      ..lineTo(arriba.dx + balanceo, arriba.dy + largo - 14)
      ..lineTo(arriba.dx - ancho / 2 + balanceo, arriba.dy + largo)
      ..close();

    canvas.save();
    canvas.clipPath(tela);
    final fondo = estilo == 0
        ? const Color(0xFFC62828)
        : const Color(0xFF2E8B57);
    canvas.drawPath(tela, relleno(fondo));
    // Franjas doradas y blancas, sin dibujos.
    canvas.drawRect(
      Rect.fromLTWH(arriba.dx - ancho / 2, arriba.dy + 12, ancho, 5),
      relleno(AppColors.dorado),
    );
    canvas.drawRect(
      Rect.fromLTWH(arriba.dx - ancho / 2, arriba.dy + 22, ancho, 3),
      relleno(const Color(0xFFFFFDF8)),
    );
    canvas.drawRect(
      Rect.fromLTWH(arriba.dx - ancho / 2, arriba.dy + 40, ancho, 5),
      relleno(AppColors.dorado),
    );
    canvas.restore();
    canvas.drawPath(tela, trazo(Colors.white.withValues(alpha: 0.6), 1));
  }

  /// Bocanadas de humo que suben, se agrandan y se deshacen, abajo a los lados.
  void _humoPolvora(Canvas canvas, double w, double h, double v) {
    for (final p in _humo) {
      final u = fr(v * p.ciclos + p.fase);
      final lado = p.indice.isEven ? 0.12 : 0.88;
      final x = w * (lado + (p.x - 0.5) * 0.2) + onda(v, 2, p.fase) * 6;
      final y = h - 70 - u * 90;
      final radio = mezcla(10, 36, u) * mezcla(0.8, 1.2, p.tamano);

      canvas.drawCircle(
        Offset(x, y),
        radio,
        relleno(const Color(0xFFE6E6E6).withValues(alpha: 0.28 * (1 - u))),
      );
    }
  }
}
