import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'pintura.dart';

/// Una playa completa, con los `path` de `docs/temas_referencia/verano.svg` (lienzo de 360 × 780): arriba el sol y las
/// gaviotas; abajo, justo encima de los patrocinadores, el mar con olas y un barco de vela, la arena, la sombrilla, la
/// toalla, el castillo de arena con su bandera, el cubo, la pala, la pelota de playa y una estrella de mar.
///
/// Se mueve suave: los rayos del sol giran, las olas avanzan, el barco se balancea, la bandera del castillo ondea, la pelota
/// da un botecito y las gaviotas flotan.
class CapaVerano extends StatelessWidget {
  const CapaVerano({super.key, required this.t, required this.c});

  final Animation<double> t;
  final Colocacion c;

  static const double instanteQuieto = 0;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_verano'),
    size: Size.infinite,
    painter: _PintorVerano(t, c),
  );
}

const Color _sol = Color(0xFFFFC23D);
const Color _discoSol = Color(0xFFFFD04F);
const Color _roja = Color(0xFFE8453C);
const Color _coral = Color(0xFFF2645A);
const Color _arena = Color(0xFFF3D79B);

final Path _casco = caminoSvg('M-18 0H18L12 9H-12Z');
final Path _velaGrande = caminoSvg('M0 -3V-34L16 -5Z');
final Path _velaPequena = caminoSvg('M-3 -5V-28L-14 -5Z');
final Path _playa = caminoSvg(
  'M0 634Q80 618 180 628T360 622V672Q300 684 240 674T120 676T0 672Z',
);
final Path _orilla = caminoSvg('M0 672Q60 684 120 676T240 674T360 672');

final Path _sombrillaPalo = caminoSvg('M0 4V-74');
final Path _sombrillaTela = caminoSvg(
  'M-52 -58C-46 -100 46 -100 52 -58Q43 -66 35 -58Q26 -66 17 -58Q9 -66 0 -58Q-9 -66 -17 -58Q-26 -66 -35 -58Q-43 -66 -52 -58Z',
);
final Path _sombrillaGajos = caminoSvg(
  'M-35 -58C-33 -80 -18 -90 0 -90C-10 -84 -16 -72 -17 -58Q-26 -66 -35 -58Z M35 -58C33 -80 18 -90 0 -90C10 -84 16 -72 17 -58Q26 -66 35 -58Z',
);

final Path _toalla = caminoSvg('M0 0H68L56 20H-14Z');
final Path _toallaRayas = caminoSvg(
  'M11 0H20L7 20H-3Z M34 0H43L31 20H21Z M57 0H64L52 20H44Z',
);
final Path _toallaFleco = caminoSvg('M-14 20H56');

final Path _castillo = caminoSvg(
  'M-26 6V-18h5v4h5v-4h5v4h6v-22h5v4h5v-4h5v4h5v-4h5v22h5v-4h5v4h5v-4h0V6Z',
);
final Path _castilloPuerta = caminoSvg('M-4 6V-4a5 5 0 0 1 11 0V6Z');
final Path _castilloAsta = caminoSvg('M4 -36V-54');

final Path _cuboAsa = caminoSvg('M-11 -4C-11 -20 13 -20 13 -4');
final Path _cuboCuerpo = caminoSvg('M-13 -4H15L11 22H-9Z');
final Path _cuboBorde = caminoSvg('M-14 -7H16V0H-14Z');
final Path _cuboEstrella = caminoSvg(
  'M1 5l2 4 5 .6-3.600 3 1 5-4.400-2.500-4.400 2.500 1-5-3.600-3 5-.6Z',
);

final Path _palaMango = caminoSvg('M0 0V-26');
final Path _palaAsa = caminoSvg('M-5 -28H5');
final Path _palaHoja = caminoSvg('M-6 -2H6V8Q0 15 -6 8Z');

final Path _pelotaRojo = caminoSvg(
  'M0 -17A17 17 0 0 1 14.700 -8.500L0 0Z M14.700 8.500A17 17 0 0 1 0 17L0 0Z M-14.700 8.500A17 17 0 0 1 -14.700 -8.500L0 0Z',
);
final Path _pelotaAzul = caminoSvg(
  'M14.700 -8.500A17 17 0 0 1 14.700 8.500L0 0Z',
);

final Path _estrellaMar = caminoSvg(
  'M0 -9L3 -3L9 -2L4.500 2L6 9L0 5L-6 9L-4.500 2L-9 -2L-3 -3Z',
);

final Path _gaviotaUno = caminoSvg('M250 90q8 -9 15 0q8 -9 15 0');
final Path _gaviotaDos = caminoSvg('M292 122q6 -7 11 0q6 -7 11 0');
final Path _gaviotaTres = caminoSvg('M224 128q5 -6 9 0q5 -6 9 0');

class _PintorVerano extends PintorEscena {
  _PintorVerano(super.t, super.c);

  /// Alto de la escena de abajo en el diseño (la zona central: lo más alto del lado, como la sombrilla, puede asomar
  /// por encima sin tapar el saludo) y su base.
  static const double _alto = 100;
  static const double _base = 684;

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;

    canvas.save();
    c.anclarArriba(canvas);
    _solYGaviotas(canvas, v);
    canvas.restore();

    final s = c.escalaAbajo(_alto);
    final sobra = c.sobrante(s);

    canvas.save();
    c.anclarAbajo(canvas, _base, s);
    _mar(canvas, v, sobra);
    _barco(canvas, v);
    _arenaYOrilla(canvas, sobra);
    _sombrilla(canvas);
    _toallaPlaya(canvas);
    _castilloDeArena(canvas, v);
    _cubo(canvas);
    _pala(canvas);
    _pelota(canvas, v);
    _estrellaDeMar(canvas);
    canvas.restore();
  }

  void _solYGaviotas(Canvas canvas, double v) {
    canvas.save();
    canvas.translate(62, 84);

    // Los rayos giran una vuelta por vuelta de la animación (su dibujo se repite cada 60°).
    canvas.rotate(dosPi * v);
    for (var i = 0; i < 12; i++) {
      canvas.save();
      canvas.rotate(i * math.pi / 6);
      canvas.drawLine(
        const Offset(0, -34),
        Offset(0, i.isEven ? -42 : -48),
        trazo(_sol, 4),
      );
      canvas.restore();
    }
    canvas.restore();

    canvas.drawCircle(
      const Offset(62, 84),
      27 + 0.7 * onda(v, 3),
      relleno(_discoSol),
    );

    // Las gaviotas flotan, cada una a su ritmo.
    final ala = trazo(Colors.white, 2.6);
    final gaviotas = [_gaviotaUno, _gaviotaDos, _gaviotaTres];

    for (var i = 0; i < gaviotas.length; i++) {
      canvas.save();
      canvas.translate(onda(v, 2, i * 0.3) * 4, onda(v, 3, i * 0.21) * 3.5);
      canvas.drawPath(gaviotas[i], ala);
      canvas.restore();
    }
  }

  /// Las olas (`q15 -6 30 0 t30 0 …` del SVG) llenando todo el ancho: una sola onda continua de [desde] a [hasta], que
  /// arranca en un múltiplo de 60 para que coincida con el dibujo. Sube (`-amp`) y baja (`+amp`) alternando cada 30.
  static Path _onda(double desde, double hasta, double y, double amp) {
    final inicio = (desde / 60).floor() * 60.0;
    final p = Path()..moveTo(inicio, y);
    var i = 0;

    for (var x = inicio; x < hasta; x += 30, i++) {
      p.quadraticBezierTo(x + 15, y + (i.isEven ? -amp : amp), x + 30, y);
    }

    return p;
  }

  /// Las olas avanzan hacia la derecha: el dibujo se repite cada 30, así que se corre de 0 a 30 y vuelve a empezar sin
  /// saltos.
  void _mar(Canvas canvas, double v, double sobra) {
    final corrimiento = 30 * fr(v * 2);
    final desde = -sobra - 90;
    final hasta = 360 + sobra + 60;

    final mar = _onda(desde, hasta, 606, 6);
    final borde = _onda(desde, hasta, 618, 5);
    // El relleno cierra por debajo (el SVG baja a y = 660 y vuelve a la izquierda).
    mar
      ..lineTo(mar.getBounds().right, 660)
      ..lineTo(mar.getBounds().left, 660)
      ..close();

    canvas.save();
    canvas.translate(corrimiento, 0);
    canvas.drawPath(mar, relleno(const Color(0xFF4FB3E8)));
    canvas.drawPath(
      borde,
      trazo(Colors.white.withValues(alpha: 0.5), 2)..strokeCap = StrokeCap.butt,
    );
    canvas.restore();
  }

  void _barco(Canvas canvas, double v) {
    canvas.save();
    canvas.translate(300, 604 + onda(v, 3, 0.1) * 1.5);
    canvas.rotate(onda(v, 3) * 0.06);
    canvas.drawPath(_casco, relleno(Colors.white));
    canvas.drawPath(_velaGrande, relleno(Colors.white));
    canvas.drawPath(_velaPequena, relleno(_coral));
    canvas.restore();
  }

  void _arenaYOrilla(Canvas canvas, double sobra) {
    final espuma = trazo(Colors.white.withValues(alpha: 0.85), 4)
      ..strokeCap = StrokeCap.butt;

    // La arena y la orilla siguen, planas, hasta los bordes (un solo trazado: sin costuras).
    canvas.drawPath(
      conSuelo(
        _playa,
        sobra,
        altoIzquierda: 634,
        altoDerecha: 622,
        fondoIzquierda: 672,
        fondoDerecha: 672,
      ),
      relleno(_arena),
    );

    canvas.drawPath(
      Path()
        ..moveTo(-sobra - 2, 672)
        ..extendWithPath(_orilla, Offset.zero)
        ..lineTo(362 + sobra, 672),
      espuma,
    );
  }

  void _sombrilla(Canvas canvas) {
    canvas.save();
    canvas.translate(70, 650);
    canvas.rotate(-10 * math.pi / 180);

    canvas.drawPath(_sombrillaPalo, trazo(Colors.white, 4));
    canvas.drawPath(_sombrillaTela, relleno(_roja));
    canvas.drawPath(_sombrillaGajos, relleno(Colors.white));
    canvas.drawCircle(const Offset(0, -91), 3.5, relleno(Colors.white));
    canvas.restore();
  }

  void _toallaPlaya(Canvas canvas) {
    canvas.save();
    canvas.translate(84, 646);

    canvas.drawPath(_toalla, relleno(const Color(0xFF1E88A8)));
    canvas.drawPath(_toallaRayas, relleno(const Color(0xFFFFF3C4)));
    canvas.drawPath(
      _toallaFleco,
      trazo(Colors.white, 2.5)..strokeCap = StrokeCap.butt,
    );
    canvas.restore();
  }

  void _castilloDeArena(Canvas canvas, double v) {
    canvas.save();
    canvas.translate(196, 652);

    canvas.drawPath(_castillo, relleno(const Color(0xFFDDB56C)));
    canvas.drawPath(_castilloPuerta, relleno(const Color(0xFFA97B36)));
    canvas.drawPath(_castilloAsta, trazo(const Color(0xFF7A5A28), 2));

    // La bandera ondea: la punta se mueve, el lado del asta no.
    final punta = Offset(18 + 2.2 * onda(v, 6), -49 + 1.6 * onda(v, 12));
    final bandera = Path()
      ..moveTo(4, -54)
      ..lineTo(punta.dx, punta.dy)
      ..lineTo(4, -44)
      ..close();
    canvas.drawPath(bandera, relleno(_roja));
    canvas.restore();
  }

  void _cubo(Canvas canvas) {
    canvas.save();
    canvas.translate(252, 640);

    canvas.drawPath(
      _cuboAsa,
      trazo(Colors.white, 2.5)..strokeCap = StrokeCap.butt,
    );
    canvas.drawPath(_cuboCuerpo, relleno(const Color(0xFF2E9E5B)));
    canvas.drawPath(_cuboBorde, relleno(const Color(0xFF46C077)));
    canvas.drawPath(_cuboEstrella, relleno(const Color(0xFFFFE27A)));
    canvas.restore();
  }

  void _pala(Canvas canvas) {
    canvas.save();
    canvas.translate(284, 662);
    canvas.rotate(24 * math.pi / 180);

    final rosa = trazo(_coral, 4);
    canvas.drawPath(_palaMango, rosa);
    canvas.drawPath(_palaAsa, rosa);
    canvas.drawPath(_palaHoja, relleno(_coral));
    canvas.restore();
  }

  void _pelota(Canvas canvas, double v) {
    // Un botecito: sube y baja sin pasar nunca del suelo, y gira despacio.
    final bote = -onda(v, 5).abs() * 6;

    canvas.save();
    canvas.translate(326, 640 + bote);
    canvas.rotate(dosPi * v * 2);

    canvas.drawCircle(Offset.zero, 17, relleno(Colors.white));
    canvas.drawPath(_pelotaRojo, relleno(_roja));
    canvas.drawPath(_pelotaAzul, relleno(const Color(0xFF2F7FD0)));
    canvas.drawCircle(Offset.zero, 3, relleno(Colors.white));
    canvas.restore();
  }

  void _estrellaDeMar(Canvas canvas) {
    canvas.save();
    canvas.translate(24, 662);
    canvas.rotate(12 * math.pi / 180);

    const naranja = Color(0xFFF2804A);
    canvas.drawPath(_estrellaMar, relleno(naranja));
    canvas.drawPath(
      _estrellaMar,
      trazo(naranja, 3), // stroke-width 3, round join, como en el SVG
    );
    canvas.restore();
  }
}
