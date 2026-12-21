import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'pintura.dart';

/// Un sol con rayos que giran despacio en una esquina de arriba, una ola suave abajo y un balón pequeño botando a un lado.
class CapaVerano extends StatelessWidget {
  const CapaVerano({super.key, required this.t});

  final Animation<double> t;

  static const double instanteQuieto = 0.12;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_verano'),
    size: Size.infinite,
    painter: _PintorVerano(t),
  );
}

class _PintorVerano extends PintorTema {
  _PintorVerano(super.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    _olas(canvas, w, h, v);
    _sol(canvas, Offset(w * 0.17, 74), v);
    _balon(canvas, w, h, v);
  }

  void _sol(Canvas canvas, Offset c, double v) {
    const rayos = 12;
    final giro = dosPi * v; // una vuelta cada 20 s

    for (var i = 0; i < rayos; i++) {
      final a = giro + dosPi * i / rayos;
      final dir = Offset(math.cos(a), math.sin(a));

      canvas.drawLine(
        c + dir * 26,
        c + dir * (i.isEven ? 40 : 34),
        trazo(const Color(0xFFFFC23D).withValues(alpha: 0.9), 3),
      );
    }

    canvas.drawCircle(
      c,
      22,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFFFFE27A), Color(0xFFFFA726)],
        ).createShader(Rect.fromCircle(center: c, radius: 22)),
    );
  }

  /// Dos olas suaves, una sobre otra, que se desplazan despacio.
  void _olas(Canvas canvas, double w, double h, double v) {
    void ola(
      double base,
      double amplitud,
      int ciclos,
      double fase,
      Color color,
    ) {
      final path = Path()..moveTo(0, h);
      for (double x = 0; x <= w; x += 6) {
        path.lineTo(
          x,
          base + math.sin(dosPi * (x / w * ciclos + v * 2 + fase)) * amplitud,
        );
      }
      path
        ..lineTo(w, h)
        ..close();
      canvas.drawPath(path, relleno(color));
    }

    ola(h - 82, 6, 2, 0.0, const Color(0xFF9AD7F5).withValues(alpha: 0.2));
    ola(h - 70, 5, 3, 0.4, const Color(0xFF7CC4EE).withValues(alpha: 0.22));
  }

  void _balon(Canvas canvas, double w, double h, double v) {
    const radio = 11.0;
    final suelo = h * 0.62;
    final salto = onda(v, 6).abs(); // bota cada 3,3 s
    final c = Offset(w * 0.89, suelo - salto * 70);

    // Sombra en el suelo, más pequeña cuanto más alto.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(c.dx, suelo + radio + 3),
        width: radio * 2 * (1 - salto * 0.5),
        height: 5,
      ),
      relleno(Colors.black.withValues(alpha: 0.18 * (1 - salto * 0.6))),
    );

    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(dosPi * v * 4);
    canvas.drawCircle(Offset.zero, radio, relleno(Colors.white));
    final oscuro = relleno(const Color(0xFF263238));
    canvas.drawPath(caminoEstrella(Offset.zero, 5.2, hundido: 0.8), oscuro);
    for (var i = 0; i < 5; i++) {
      final a = dosPi * i / 5;
      canvas.drawCircle(Offset(math.cos(a), math.sin(a)) * 9, 2.2, oscuro);
    }
    canvas.restore();
    canvas.drawCircle(c, radio, trazo(const Color(0xFF263238), 1));
  }
}
