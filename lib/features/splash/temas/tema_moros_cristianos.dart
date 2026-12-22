import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'pintura.dart';

/// Las fiestas de Moros i Cristians, con los `path` de `docs/temas_referencia/moros_cristians.svg` (lienzo de 360 × 780).
///
/// Aquí **sí** van los emblemas de los dos bandos, porque son los de la fiesta y el club los quiere: arriba, una línea de
/// estandartes que alternan el bando cristiano (blanco con cruz roja) y el moro (verde con media luna dorada); a los lados,
/// por encima del escudo, la cruz a la izquierda y la media luna con estrella a la derecha, del mismo tamaño y a la misma
/// altura; y abajo, justo encima de los patrocinadores, el castillo de fiestas con una bandera de cada bando y humo de
/// arcabuces a los lados.
///
/// Los estandartes y las banderas se mecen y el humo sube y se deshace; la cruz y la luna se quedan quietas, con un brillo
/// suave.
class CapaMorosCristianos extends StatelessWidget {
  const CapaMorosCristianos({super.key, required this.t, required this.c});

  final Animation<double> t;
  final Colocacion c;

  static const double instanteQuieto = 0;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_moros_cristians'),
    size: Size.infinite,
    painter: _PintorMorosCristianos(t, c),
  );
}

const Color _oro = Color(0xFFF2C230);
const Color _rojaCruz = Color(0xFFC81E1E);
const Color _verde = Color(0xFF15703F);
const Color _castilloColor = Color(0xFF0B2F4F);

final Path _estandarte = caminoSvg('M-14 0H14V40L0 52L-14 40Z');
final Path _cruzEstandarte = caminoSvg(
  'M-2.600 7H2.600V16H9V21H2.600V37H-2.600V21H-9V16H-2.600Z',
);
final Path _luna = caminoSvg('M22 -36A42 42 0 1 0 22 36A37 37 0 1 1 22 -36Z');
final Path _cruzGrande = caminoSvg(
  'M-7 -44H7V-17H27V-3H7V46H-7V-3H-27V-17H-7Z',
);
final Path _estrellaLuna = caminoSvg(
  'M14 -14L17.500 -4.500L28 -4L20 2.500L22.600 12.500L14 7L5.400 12.500L8 2.500L0 -4L10.500 -4.500Z',
);

final Path _almenasTorres = Path()
  ..addRect(const Rect.fromLTWH(98, 624, 32.4, 62))
  ..addRect(const Rect.fromLTWH(228, 624, 32.4, 62))
  ..addRect(const Rect.fromLTWH(163, 614, 32.4, 72))
  ..addRect(const Rect.fromLTWH(132, 642, 94.4, 44));

final Path _almenas = () {
  final p = Path();

  void fila(double x0, double y, int cuantas, double paso, double ancho) {
    for (var i = 0; i < cuantas; i++) {
      p.addRect(Rect.fromLTWH(x0 + i * paso, y, ancho, 9));
    }
  }

  fila(98, 616, 4, 8.5, 5.1);
  fila(132, 634, 12, 8, 4.8);
  fila(228, 616, 4, 8.5, 5.1);
  fila(163, 606, 4, 8.5, 5.1);

  return p;
}();

final Path _puerta = caminoSvg('M168 686V664a12 12 0 0 1 24 0V686Z');
final Path _ventanas = caminoSvg(
  'M111 640h7v13h-7Z M241 640h7v13h-7Z M176 628h7v13h-7Z',
);

final Path _banderaCristiana = caminoSvg('M115 586h22l-6 7 6 7h-22Z');
final Path _banderaCruz = caminoSvg('M124 588h4v4h4v3h-4v4h-4v-4h-4v-3h4Z');
final Path _banderaMora = caminoSvg('M245 586h22l-6 7 6 7h-22Z');

class _PintorMorosCristianos extends PintorEscena {
  _PintorMorosCristianos(super.t, super.c);

  /// El castillo: de las banderas (y ≈ 586) a la base.
  static const double _alto = 100;
  static const double _base = 686;

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;

    canvas.save();
    c.anclarArriba(canvas);
    _estandartes(canvas, v);
    _cruzYLuna(canvas, v);
    canvas.restore();

    final s = c.escalaAbajo(_alto);

    canvas.save();
    c.anclarAbajo(canvas, _base, s);
    _humo(canvas, v);
    _castillo(canvas, v);
    canvas.restore();
  }

  /// La cuerda dorada del SVG (`M0 12Q90 52 180 12Q270 52 360 12`) se repite cada 180 para llenar el ancho.
  static double _alturaCuerda(double x) {
    final u = (x % 180) / 180;

    return 12 + 80 * u * (1 - u);
  }

  void _estandartes(Canvas canvas, double v) {
    final sobra = c.sobrante(c.escala);
    final desde = -sobra - 20;
    final hasta = 360 + sobra + 20;

    final cuerda = Path();
    final primero = (desde / 180).floor();
    final ultimo = (hasta / 180).ceil();

    cuerda.moveTo(primero * 180.0, 12);
    for (var i = primero; i < ultimo; i++) {
      cuerda.quadraticBezierTo(i * 180.0 + 90, 52, i * 180.0 + 180, 12);
    }
    canvas.drawPath(cuerda, trazo(_oro, 2.5)..strokeCap = StrokeCap.butt);

    final k0 = ((desde - 18) / 36).floor();
    final k1 = ((hasta - 18) / 36).ceil();

    for (var k = k0; k <= k1; k++) {
      final x = 18 + 36.0 * k;
      final cristiano = k.isEven;

      canvas.save();
      canvas.translate(x, _alturaCuerda(x));
      // Se mece colgado de la cuerda.
      canvas.rotate(onda(v, 3, k * 0.11) * 0.07);

      canvas.drawPath(_estandarte, relleno(cristiano ? Colors.white : _verde));
      canvas.drawPath(_estandarte, trazo(_oro, 2)..strokeCap = StrokeCap.butt);

      if (cristiano) {
        canvas.drawPath(_cruzEstandarte, relleno(_rojaCruz));
      } else {
        canvas.save();
        canvas.translate(-1, 22);
        canvas.scale(0.27);
        canvas.drawPath(_luna, relleno(_oro));
        canvas.restore();
      }
      canvas.restore();
    }
  }

  /// La cruz (izquierda) y la media luna con estrella (derecha), a la misma altura (y = 178) y del mismo tamaño: los dos
  /// bandos, iguales. Quietas; solo un brillo suave detrás.
  void _cruzYLuna(Canvas canvas, double v) {
    final brillo = 0.5 + 0.5 * onda(v, 2);

    for (final x in [46.0, 314.0]) {
      final centro = Offset(x, 178);

      canvas.drawCircle(
        centro,
        52,
        conShader(
          RadialGradient(
            colors: [
              Colors.white.withValues(alpha: 0.06 + 0.07 * brillo),
              Colors.white.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromCircle(center: centro, radius: 52)),
        ),
      );
    }

    canvas.save();
    canvas.translate(46, 178);
    canvas.drawPath(
      _cruzGrande,
      trazo(
        Colors.white,
        3.5,
      ), // el borde blanco del SVG, por detrás del relleno
    );
    canvas.drawPath(_cruzGrande, relleno(_rojaCruz));
    canvas.restore();

    canvas.save();
    canvas.translate(314, 178);
    canvas.drawPath(_luna, relleno(_oro));
    canvas.drawPath(_luna, trazo(Colors.white, 2));
    canvas.save();
    canvas.translate(8, 2);
    canvas.drawPath(_estrellaLuna, relleno(_oro));
    canvas.restore();
    canvas.restore();
  }

  /// Humo de arcabuces a los dos lados del castillo: tres bocanadas que suben, crecen y se deshacen, desfasadas. Al
  /// empezar se ven como en el diseño (tres círculos blancos escalonados, cada uno más tenue y más alto).
  void _humo(Canvas canvas, double v) {
    const fases = [0.12, 0.45, 0.78];
    const desplazamientos = [0.0, -18.0, 6.0];

    for (final derecha in [false, true]) {
      final signo = derecha ? 1.0 : -1.0;
      final baseX = derecha ? 300.0 : 60.0;

      for (var i = 0; i < 3; i++) {
        final u = fr(v * 4 + fases[i]);
        final entra = math.min(1.0, u / 0.12);
        final sale = u < 0.85 ? 1.0 : 1 - (u - 0.85) / 0.15;
        final alfa = 0.3 * (1 - 0.75 * u) * entra * sale;
        final x =
            baseX -
            signo * desplazamientos[i] +
            signo * (u * 8 + onda(v, 2, i * 0.3) * 3);
        final y = 670 - 60 * u;
        final radio = 17 + 6 * math.sin(math.pi * u);

        canvas.drawCircle(
          Offset(x, y),
          radio,
          relleno(Colors.white.withValues(alpha: alfa.clamp(0.0, 0.3))),
        );
      }
    }
  }

  void _castillo(Canvas canvas, double v) {
    final color = relleno(_castilloColor);

    canvas.drawPath(_almenasTorres, color);
    canvas.drawPath(_almenas, color);
    canvas.drawPath(_puerta, relleno(_oro));
    canvas.drawPath(_ventanas, relleno(_oro));

    // Banderas: cada una se mece desde el pie del asta.
    _bandera(canvas, v, const Offset(115, 616), 0.0, () {
      canvas.drawPath(_banderaCristiana, relleno(Colors.white));
      canvas.drawPath(_banderaCruz, relleno(_rojaCruz));
    });
    _bandera(canvas, v, const Offset(245, 616), 0.4, () {
      canvas.drawPath(_banderaMora, relleno(_verde));
      canvas.save();
      canvas.translate(253, 593);
      canvas.scale(0.115);
      canvas.drawPath(_luna, relleno(_oro));
      canvas.restore();
    });
  }

  void _bandera(
    Canvas canvas,
    double v,
    Offset pie,
    double fase,
    VoidCallback pintarTela,
  ) {
    canvas.save();
    canvas.translate(pie.dx, pie.dy);
    canvas.rotate(onda(v, 3, fase) * 0.045);
    canvas.translate(-pie.dx, -pie.dy);

    canvas.drawPath(
      Path()
        ..moveTo(pie.dx, pie.dy)
        ..lineTo(pie.dx, 586),
      trazo(_oro, 2.5)..strokeCap = StrokeCap.butt,
    );
    pintarTela();
    canvas.restore();
  }
}
