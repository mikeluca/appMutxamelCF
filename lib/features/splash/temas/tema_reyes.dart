import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'pintura.dart';

/// Arriba, una estrella fugaz con su estela y unas estrellas pequeñas que titilan; abajo, justo encima de los
/// patrocinadores, los tres Reyes Magos en camello cruzando una duna. Los dibujos son los `path` de
/// `docs/temas_referencia/reyes.svg` (lienzo de 360 × 780).
///
/// La caravana avanza despacio de izquierda a derecha (empieza ya a la vista), las patas se balancean desde la cadera y cada
/// camello sube y baja un poco, con el paso desacompasado. La estrella se ve desde el primer instante.
class CapaReyes extends StatelessWidget {
  const CapaReyes({super.key, required this.t, required this.c});

  final Animation<double> t;
  final Colocacion c;

  /// Sin animación: la caravana tal y como sale en el diseño.
  static const double instanteQuieto = 0;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_reyes'),
    size: Size.infinite,
    painter: _PintorReyes(t, c),
  );
}

const Color _noche = Color(0xFF0B2F4F);
const Color _oroManta = Color(0xFFF2C230);

// Estrella fugaz.
final Path _estela = caminoSvg(
  'M60 100Q170 98 262 103L262 117Q170 114 60 100Z',
);
final Path _estrellaGrande = caminoSvg(
  'M262 84L267 105L288 110L267 115L262 136L257 115L236 110L257 105Z',
);
final Path _estrellaCentro = caminoSvg(
  'M262 97L271 101L275 110L271 119L262 123L253 119L249 110L253 101Z',
);

const List<Offset> _estrellitas = [
  Offset(40, 60),
  Offset(90, 180),
  Offset(130, 40),
  Offset(320, 190),
  Offset(300, 50),
  Offset(30, 240),
  Offset(335, 270),
  Offset(205, 60),
  Offset(60, 330),
  Offset(325, 350),
];

// Duna.
final Path _duna = caminoSvg(
  'M0 668Q90 646 190 664T360 654V690Q180 676 0 690Z',
);

// El camello y su Rey (en un lienzo de unos 140 × 110; se pinta a 0,7).
final Path _cola = caminoSvg('M22 58C16 60 14 70 15 80');
final Path _cuerpo = caminoSvg(
  'M20 60C20 46 30 42 40 40C48 30 62 28 70 38C80 40 88 46 96 47C104 46 106 34 108 24C109 15 113 9 119 8L121 3L124 8C131 9 137 14 138 18C138 22 134 23 129 22C124 22 121 23 119 28C117 42 113 56 103 63C94 69 80 68 62 68C42 70 22 70 20 60Z',
);

/// Las cuatro patas con su cadera (el punto desde el que se balancean) y su fase: las de cada lado, en oposición.
final List<({Path pata, Offset cadera, double fase})> _patas = [
  (
    pata: caminoSvg(
      'M22 60L34 62C36 72 33 80 30 86L32 104L36 107L26 107L24 87C26 78 24 70 22 60Z',
    ),
    cadera: const Offset(28, 61),
    fase: 0,
  ),
  (
    pata: caminoSvg(
      'M34 62L46 64C44 74 45 80 47 87L42 105L46 108L36 108L39 87C36 80 34 72 34 62Z',
    ),
    cadera: const Offset(40, 63),
    fase: 0.5,
  ),
  (
    pata: caminoSvg(
      'M80 62L92 64C90 76 88 82 86 88L87 104L91 107L81 107L80 88C82 80 80 72 80 62Z',
    ),
    cadera: const Offset(86, 63),
    fase: 0.5,
  ),
  (
    pata: caminoSvg(
      'M90 62L103 60C101 72 103 80 107 87L104 105L108 108L98 108L99 88C94 80 91 72 90 62Z',
    ),
    cadera: const Offset(97, 61),
    fase: 0,
  ),
];

final Path _manta = caminoSvg('M40 40C48 30 62 28 70 38L74 58L36 58Z');
final Path _mantaRaya = caminoSvg('M38 50L72 50');
final Path _jinete = caminoSvg(
  'M57 4C50 6 47 16 45 26C40 36 34 44 30 52C38 50 42 46 46 44L66 44C70 42 70 36 69 30C68 18 65 6 57 4Z',
);
final Path _brazo = caminoSvg('M62 18L80 26L79 30L62 27Z');
final Path _barba = caminoSvg('M53 1L57 11L64 3Z');
final RRect _regalo = RRect.fromRectAndRadius(
  const Rect.fromLTWH(78, 18, 10, 9),
  const Radius.circular(1.5),
);
final Path _lazo = caminoSvg('M77 18L83 12L89 18Z');
final Path _riendas = caminoSvg('M124 20C112 34 92 34 82 30');

/// Las tres coronas, una distinta para cada Rey (en el SVG van en `translate(58 -5)`).
final List<Path> _coronas = [
  caminoSvg('M-6 -4L-7 -13L-3 -8L0 -15L3 -8L7 -13L6 -4Z'),
  caminoSvg('M-7 -3C-9 -13 9 -13 7 -3Z M-1.5 -10L0 -17L1.5 -10Z'),
  caminoSvg(
    'M-6 -4L-6 -11L-3 -11L-3 -7L-1.5 -7L-1.5 -13L1.5 -13L1.5 -7L3 -7L3 -11L6 -11L6 -4Z',
  ),
];

/// Dónde está cada camello en el diseño (traslación en el lienzo de 360 × 780).
const List<Offset> _salidas = [
  Offset(14, 606),
  Offset(132, 601),
  Offset(250, 601),
];

/// Medidas de la caravana: el camello (a 0,7) ocupa de x+10 a x+97 en el lienzo.
const double _escalaCamello = 0.7;
const double _anchoCamello = 100;

class _PintorReyes extends PintorEscena {
  _PintorReyes(super.t, super.c);

  /// Altura de la escena de abajo en el diseño: de la cresta del camello (y ≈ 594) a la base (690).
  static const double _alto = 96;
  static const double _base = 690;

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;

    canvas.save();
    c.anclarArriba(canvas);
    _estrellitasTitilando(canvas, v);
    _estrellaFugaz(canvas, v);
    canvas.restore();

    final s = c.escalaAbajo(_alto);

    canvas.save();
    c.anclarAbajo(canvas, _base, s);
    _suelo(canvas, c.sobrante(s));
    _caravana(canvas, v, c.sobrante(s));
    canvas.restore();
  }

  void _estrellitasTitilando(Canvas canvas, double v) {
    for (var i = 0; i < _estrellitas.length; i++) {
      final brillo = 0.5 + 0.5 * onda(v, 2 + i % 3, i * 0.137);

      canvas.drawCircle(
        _estrellitas[i],
        1.6 + 0.5 * brillo,
        relleno(Colors.white.withValues(alpha: 0.35 + 0.55 * brillo)),
      );
    }
  }

  void _estrellaFugaz(Canvas canvas, double v) {
    const centro = Offset(262, 110);
    final pulso = onda(v, 5);
    // Un vaivén corto a lo largo de la estela: la estrella respira pero sigue donde el diseño la pone.
    final avance = onda(v, 1) * 6;

    canvas.save();
    canvas.translate(centro.dx, centro.dy);
    canvas.rotate(14 * math.pi / 180);
    canvas.translate(avance - centro.dx, -centro.dy);

    canvas.drawPath(
      _estela,
      conShader(
        const LinearGradient(
          colors: [Color(0x00FFE08A), Color(0xF2FFE9A8)],
        ).createShader(const Rect.fromLTRB(60, 100, 262, 117)),
      ),
    );

    final radioBrillo = 34 + 3 * pulso;
    canvas.drawCircle(
      centro,
      radioBrillo,
      conShader(
        RadialGradient(
          colors: [
            Colors.white.withValues(alpha: 0.7),
            const Color(0x00FFE08A),
          ],
        ).createShader(Rect.fromCircle(center: centro, radius: radioBrillo)),
      ),
    );

    canvas.save();
    canvas.translate(centro.dx, centro.dy);
    canvas.scale(1 + 0.05 * pulso);
    canvas.translate(-centro.dx, -centro.dy);
    canvas.drawPath(_estrellaGrande, relleno(const Color(0xFFFFE9A8)));
    canvas.drawPath(
      _estrellaCentro,
      relleno(Colors.white.withValues(alpha: 0.85)),
    );
    canvas.restore();

    canvas.restore();
  }

  void _suelo(Canvas canvas, double sobra) {
    final color = relleno(_noche.withValues(alpha: 0.45));

    // La duna sigue, plana, hasta los bordes de la pantalla (un solo trazado: sin costuras).
    canvas.drawPath(
      conSuelo(
        _duna,
        sobra,
        altoIzquierda: 668,
        altoDerecha: 654,
        fondoIzquierda: 690,
        fondoDerecha: 690,
      ),
      color,
    );
  }

  void _caravana(Canvas canvas, double v, double sobra) {
    // Cada camello da la vuelta a la pantalla una vez por vuelta de la animación, saliendo por la derecha y volviendo a
    // entrar por la izquierda; el salto ocurre fuera de la pantalla.
    final izquierda = -sobra - _anchoCamello;
    final derecha = 360 + sobra + 6;
    final recorrido = derecha - izquierda;

    for (var i = 0; i < 3; i++) {
      final salida = _salidas[i];
      final x =
          izquierda + fr((salida.dx - izquierda) / recorrido + v) * recorrido;
      final fase = [0.0, 0.27, 0.61][i];
      // Sube y baja un poco en cada paso (dos veces por zancada).
      final bote = onda(v, 52, 2 * fase) * 1.3;

      canvas.save();
      canvas.translate(x, salida.dy + bote);
      canvas.scale(_escalaCamello);
      _camello(canvas, i, v, fase);
      canvas.restore();
    }
  }

  void _camello(Canvas canvas, int rey, double v, double fase) {
    final silueta = relleno(_noche);
    final oro = relleno(_oroManta);

    canvas.drawPath(_cola, trazo(_noche, 2.6));
    canvas.drawCircle(const Offset(15, 82), 2.6, silueta);

    // Patas: giran desde la cadera, las de cada lado en oposición.
    for (final p in _patas) {
      final angulo = onda(v, 26, fase + p.fase) * 0.2;

      canvas.save();
      canvas.translate(p.cadera.dx, p.cadera.dy);
      canvas.rotate(angulo);
      canvas.translate(-p.cadera.dx, -p.cadera.dy);
      canvas.drawPath(p.pata, silueta);
      canvas.restore();
    }

    canvas.drawPath(_cuerpo, silueta);

    canvas.drawPath(_manta, relleno(_oroManta.withValues(alpha: 0.95)));
    canvas.drawPath(_mantaRaya, trazo(_noche, 2));

    canvas.drawPath(_jinete, silueta);
    canvas.drawPath(_brazo, silueta);
    canvas.drawCircle(const Offset(58, -3), 7, silueta);
    canvas.drawPath(_barba, silueta);

    canvas.drawRRect(_regalo, oro);
    canvas.drawPath(_lazo, oro);

    canvas.save();
    canvas.translate(58, -5);
    canvas.drawPath(_coronas[rey], oro);
    canvas.restore();

    canvas.drawPath(_riendas, trazo(_oroManta, 1.4));
  }
}
