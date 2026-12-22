import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Lo que dura una vuelta de los adornos. Todo se mueve un número entero de veces por vuelta: así el bucle no da saltos.
const Duration vueltaAdornos = Duration(seconds: 20);

const double dosPi = 2 * math.pi;

/// La parte fraccionaria: 0 <= fr(x) < 1.
double fr(double x) => x - x.floorToDouble();

/// Seno de [ciclos] vueltas por vuelta de la animación, desplazado [fase] (0 a 1).
double onda(double t, int ciclos, [double fase = 0]) =>
    math.sin(dosPi * (t * ciclos + fase));

/// Un adorno suelto con posición relativa (0 a 1), tamaño, velocidad (vueltas enteras) y fase aleatorios. Se genera una
/// sola vez, con semilla fija: los tests y los goldens salen siempre igual.
class Particula {
  const Particula({
    required this.x,
    required this.y,
    required this.tamano,
    required this.ciclos,
    required this.fase,
    required this.indice,
  });

  final double x;
  final double y;

  /// Entre 0 y 1: dentro del rango del tema.
  final double tamano;
  final int ciclos;
  final double fase;
  final int indice;
}

List<Particula> generarParticulas(
  int semilla,
  int cuantas, {
  List<int> ciclos = const [1, 2, 3],
}) {
  final azar = math.Random(semilla);

  return [
    for (var i = 0; i < cuantas; i++)
      Particula(
        x: azar.nextDouble(),
        y: azar.nextDouble(),
        tamano: azar.nextDouble(),
        ciclos: ciclos[azar.nextInt(ciclos.length)],
        fase: azar.nextDouble(),
        indice: i,
      ),
  ];
}

double mezcla(double a, double b, double u) => a + (b - a) * u;

/// Una estrella de [puntas] puntas.
Path caminoEstrella(
  Offset c,
  double radio, {
  int puntas = 5,
  double hundido = 0.45,
}) {
  final path = Path();

  for (var i = 0; i < puntas * 2; i++) {
    final r = i.isEven ? radio : radio * hundido;
    final a = -math.pi / 2 + i * math.pi / puntas;
    final p = Offset(c.dx + math.cos(a) * r, c.dy + math.sin(a) * r);

    if (i == 0) {
      path.moveTo(p.dx, p.dy);
    } else {
      path.lineTo(p.dx, p.dy);
    }
  }

  return path..close();
}

/// Un pintor de un tema: se repinta con la animación y nada más (sin `setState`).
abstract class PintorTema extends CustomPainter {
  PintorTema(this.t) : super(repaint: t);

  final Animation<double> t;

  @override
  bool shouldRepaint(covariant PintorTema oldDelegate) => oldDelegate.t != t;
}

Paint relleno(Color color) => Paint()..color = color;

Paint trazo(Color color, double grosor) => Paint()
  ..color = color
  ..style = PaintingStyle.stroke
  ..strokeWidth = grosor
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round;

// ---------------------------------------------------------------------------------------------------------------------
// Dibujos de los SVG de referencia (docs/temas_referencia/) y colocación en cualquier pantalla.
// ---------------------------------------------------------------------------------------------------------------------

final RegExp _pieza = RegExp(
  r'[MmLlHhVvCcSsQqTtAaZz]|[-+]?(?:\d*\.\d+|\d+\.?)(?:[eE][-+]?\d+)?',
);

/// Convierte los datos (`d`) de un `path` de SVG en un [Path] de Flutter con **las mismas coordenadas**: M→moveTo,
/// L/H/V→lineTo, C/S→cubicTo, Q/T→quadraticBezierTo, A→arcToPoint, Z→close, con sus variantes relativas (minúsculas) y
/// los pares repetidos de una misma orden. Es lo único que hace: no redibuja nada.
Path caminoSvg(String d) {
  if (RegExp(r'[^MmLlHhVvCcSsQqTtAaZz0-9eE.,+\s-]').hasMatch(d)) {
    throw FormatException('Datos de path SVG no válidos', d);
  }

  final piezas = _pieza.allMatches(d).map((m) => m.group(0)!).toList();
  final path = Path();

  var i = 0;
  var x = 0.0, y = 0.0; // punto actual
  var inicioX = 0.0, inicioY = 0.0; // inicio del subcamino
  var ultCx = 0.0, ultCy = 0.0; // último punto de control (para S y T)
  String orden = '';

  double num() => double.parse(piezas[i++]);

  while (i < piezas.length) {
    if (RegExp(r'[A-Za-z]').hasMatch(piezas[i])) {
      orden = piezas[i++];
    } else if (orden == 'M') {
      orden = 'L';
    } else if (orden == 'm') {
      orden = 'l';
    }

    final rel = orden == orden.toLowerCase();
    final bx = rel ? x : 0.0;
    final by = rel ? y : 0.0;

    switch (orden.toUpperCase()) {
      case 'M':
        x = bx + num();
        y = by + num();
        path.moveTo(x, y);
        inicioX = x;
        inicioY = y;
        ultCx = x;
        ultCy = y;
      case 'L':
        x = bx + num();
        y = by + num();
        path.lineTo(x, y);
        ultCx = x;
        ultCy = y;
      case 'H':
        x = bx + num();
        path.lineTo(x, y);
        ultCx = x;
        ultCy = y;
      case 'V':
        y = by + num();
        path.lineTo(x, y);
        ultCx = x;
        ultCy = y;
      case 'C':
        final x1 = bx + num(), y1 = by + num();
        final x2 = bx + num(), y2 = by + num();
        final x3 = bx + num(), y3 = by + num();
        path.cubicTo(x1, y1, x2, y2, x3, y3);
        ultCx = x2;
        ultCy = y2;
        x = x3;
        y = y3;
      case 'S':
        final x1 = 2 * x - ultCx, y1 = 2 * y - ultCy;
        final x2 = bx + num(), y2 = by + num();
        final x3 = bx + num(), y3 = by + num();
        path.cubicTo(x1, y1, x2, y2, x3, y3);
        ultCx = x2;
        ultCy = y2;
        x = x3;
        y = y3;
      case 'Q':
        final x1 = bx + num(), y1 = by + num();
        final x2 = bx + num(), y2 = by + num();
        path.quadraticBezierTo(x1, y1, x2, y2);
        ultCx = x1;
        ultCy = y1;
        x = x2;
        y = y2;
      case 'T':
        final x1 = 2 * x - ultCx, y1 = 2 * y - ultCy;
        final x2 = bx + num(), y2 = by + num();
        path.quadraticBezierTo(x1, y1, x2, y2);
        ultCx = x1;
        ultCy = y1;
        x = x2;
        y = y2;
      case 'A':
        final rx = num(), ry = num();
        final giro = num();
        final grande = num() != 0;
        final horario = num() != 0;
        final x2 = bx + num(), y2 = by + num();
        path.arcToPoint(
          Offset(x2, y2),
          radius: Radius.elliptical(rx, ry),
          rotation: giro,
          largeArc: grande,
          clockwise: horario,
        );
        x = x2;
        y = y2;
        ultCx = x;
        ultCy = y;
      case 'Z':
        path.close();
        x = inicioX;
        y = inicioY;
        ultCx = x;
        ultCy = y;
      default:
        throw FormatException('Orden SVG desconocida: $orden');
    }
  }

  return path;
}

/// Dónde cae cada cosa en una pantalla concreta. Los dibujos están en un lienzo de 360 de ancho (el de los SVG) y se
/// escalan con [escala]; lo de arriba cuelga de debajo de la barra de estado y el notch ([arriba] = `viewPadding.top`) y
/// las escenas de abajo se apoyan justo encima de los patrocinadores (contando [abajo] = `viewPadding.bottom`).
class Colocacion {
  const Colocacion({required this.size, this.arriba = 0, this.abajo = 0});

  final Size size;
  final double arriba;
  final double abajo;

  static const double anchoDiseno = 360;

  /// Ancho máximo de los dibujos en pantallas anchas (tableta): el suelo, el mar y la arena sí llegan a los bordes.
  static const double anchoMaximo = 520;

  /// Lo que queda entre la base de la escena y los patrocinadores.
  static const double holguraPatrocinadores = 4;

  /// Parte baja del saludo (texto de 17 px, centrado en su hueco) respecto al centro de la pantalla.
  static const double saludoBajoCentro = 170;

  /// Escala por el ancho: 1 en 360, menos en móviles estrechos y hasta 1,44 en tableta.
  double get escala => math.min(size.width, anchoMaximo) / anchoDiseno;

  /// Arriba de los patrocinadores tal y como los pinta el splash (328 × 65, reducidos si no caben a lo ancho).
  double get patrocinadoresArriba {
    final reduccion = math.min(1.0, (size.width - 32) / 328);

    return size.height - 24 - abajo - 65 * reduccion;
  }

  /// La base de las escenas de abajo.
  double get sueloEscena => patrocinadoresArriba - holguraPatrocinadores;

  /// Hasta dónde puede subir una escena sin tapar el saludo.
  double get limiteSaludo => size.height / 2 + saludoBajoCentro + 2;

  /// La escala de una escena de abajo de [altoPrincipal] unidades de alto: la del ancho y, si no cabe entre el saludo y los
  /// patrocinadores, la que quepa (nunca menos de [minimo]).
  double escalaAbajo(double altoPrincipal, {double minimo = 0.2}) {
    final cabe = (sueloEscena - limiteSaludo) / altoPrincipal;

    return math.max(minimo, math.min(escala, cabe));
  }

  /// Unidades de diseño que se ven a cada lado del lienzo de 360 con la escala [s] (para el suelo, el mar y la arena).
  double sobrante(double s) => math.max(0, (size.width / s - anchoDiseno) / 2);

  /// La escala de un dibujo de arriba de [alto] unidades de alto que no debe llegar al escudo (que empieza 110 por encima
  /// del centro de la pantalla): la del ancho y, si no cabe, la que quepa.
  double escalaArriba(double alto, {double minimo = 0.4}) {
    final cabe = (size.height / 2 - 110 - arriba - 6) / alto;

    return math.max(minimo, math.min(escala, cabe));
  }

  /// Pone el origen del lienzo de 360 en el borde de arriba, centrado, con la escala [escalaPropia] (por defecto, [escala]).
  void anclarArriba(Canvas canvas, [double? escalaPropia]) {
    final s = escalaPropia ?? escala;

    canvas.translate(size.width / 2 - anchoDiseno / 2 * s, arriba);
    canvas.scale(s);
  }

  /// La línea [base] del dibujo cae en [sueloEscena], con la escala [s].
  void anclarAbajo(Canvas canvas, double base, double s) {
    canvas.translate(size.width / 2, sueloEscena);
    canvas.scale(s);
    canvas.translate(-anchoDiseno / 2, -base);
  }

  @override
  bool operator ==(Object other) =>
      other is Colocacion &&
      other.size == size &&
      other.arriba == arriba &&
      other.abajo == abajo;

  @override
  int get hashCode => Object.hash(size, arriba, abajo);
}

/// Un pintor de escena: además de la animación, sabe dónde colocarse.
abstract class PintorEscena extends PintorTema {
  PintorEscena(super.t, this.c);

  final Colocacion c;

  @override
  bool shouldRepaint(covariant PintorEscena oldDelegate) =>
      oldDelegate.t != t || oldDelegate.c != c;
}

/// Un [Paint] de relleno con el degradado ya montado.
Paint conShader(Shader shader) => Paint()..shader = shader;

/// Un `Path` con el [nucleo] y, a cada lado, un tramo plano de [sobra] unidades que sigue la altura del borde
/// ([altoIzquierda] en x = 0 y [altoDerecha] en x = 360) hasta [fondoIzquierda] / [fondoDerecha]. Es un solo trazado
/// (unión), sin costuras donde acaba el dibujo y empieza el suelo que llega a los bordes de la pantalla.
Path conSuelo(
  Path nucleo,
  double sobra, {
  required double altoIzquierda,
  required double altoDerecha,
  required double fondoIzquierda,
  required double fondoDerecha,
}) {
  if (sobra <= 0) return nucleo;

  final izquierda = Path()
    ..addRect(Rect.fromLTRB(-sobra - 2, altoIzquierda, 1, fondoIzquierda));
  final derecha = Path()
    ..addRect(Rect.fromLTRB(359, altoDerecha, 362 + sobra, fondoDerecha));

  return Path.combine(
    PathOperation.union,
    Path.combine(PathOperation.union, nucleo, izquierda),
    derecha,
  );
}
