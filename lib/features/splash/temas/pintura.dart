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
