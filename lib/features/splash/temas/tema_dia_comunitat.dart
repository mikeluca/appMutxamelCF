import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'pintura.dart';

/// La bandera oficial de la Comunitat Valenciana en un asta, arriba y centrada, ondeando despacio, y unas pocas chispas de
/// traca a los lados.
///
/// La bandera es la imagen `assets/images/senyera.png` (proporción 3:2, sin deformar ni recortar): es la única excepción a
/// «todo dibujado en código», porque el adorno de la franja azul tiene demasiado detalle. Ondea pintándola en tiras
/// verticales con un pequeño desplazamiento (cuanto más lejos del asta, más); las tiras se solapan medio píxel para que no
/// se vean cortes entre ellas. Mientras la imagen no ha cargado se ve solo el asta.
class CapaDiaComunitat extends StatelessWidget {
  const CapaDiaComunitat({
    super.key,
    required this.t,
    required this.c,
    this.senyera,
  });

  final Animation<double> t;
  final Colocacion c;

  /// La imagen de la bandera, ya cargada (la carga la capa; ver `TemaArranqueCapa`).
  final ui.Image? senyera;

  /// Ruta del asset (declarado en `pubspec.yaml`).
  static const String rutaSenyera = 'assets/images/senyera.png';

  static const double instanteQuieto = 0.1;

  @override
  Widget build(BuildContext context) => CustomPaint(
    key: const Key('tema_dia_comunitat'),
    size: Size.infinite,
    painter: _PintorDiaComunitat(t, c, senyera),
  );
}

const Color _amarilla = Color(0xFFFCDD09);
const Color _asta = Color(0xFFE5A928);

final List<Particula> _chispasTraca = generarParticulas(
  53,
  14,
  ciclos: [4, 5, 6],
);

class _PintorDiaComunitat extends PintorEscena {
  _PintorDiaComunitat(super.t, super.c, this.senyera);

  final ui.Image? senyera;

  // Medidas de la maqueta (lienzo de 360): el asta, y la bandera pegada a ella, centrada en la pantalla.
  static const double _anchoBandera = 216;
  static const double _astaX = 67;
  static const double _banderaX = 72;
  static const double _banderaY = 66;
  static const double _astaArriba = 49;
  static const double _astaAbajo = 255;

  /// Hasta dónde llega la bandera, con su ondulación (el asta baja más, pero queda a un lado del escudo).
  static const double _altoZona = 218;

  @override
  bool shouldRepaint(covariant PintorEscena oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      (oldDelegate as _PintorDiaComunitat).senyera != senyera;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final v = t.value;

    // La bandera (y el asta) no pueden llegar al escudo: si no caben, se reducen.
    canvas.save();
    c.anclarArriba(canvas, c.escalaArriba(_altoZona));
    _banderaOndeando(canvas, v);
    canvas.restore();

    _traca(canvas, w, h, v);
  }

  void _banderaOndeando(Canvas canvas, double v) {
    final imagen = senyera;

    if (imagen != null) {
      // La imagen es 3:2 (900 × 597); la bandera se pinta a 216 × 144 sin recortarla.
      final alto = _anchoBandera * imagen.height / imagen.width;
      const tiras = 72;
      const ancho = _anchoBandera / tiras;
      final origen = imagen.width / tiras;
      final pintura = Paint()..filterQuality = FilterQuality.medium;

      double desplazamiento(int i) {
        final u = i / (tiras - 1); // 0 junto al asta, 1 en el extremo libre
        // Cuanto más lejos del asta, más sube y baja; junto al asta, nada.
        return math.sin(dosPi * (u * 1.35 - v * 2)) * 5.5 * u;
      }

      // La silueta de la bandera, con la misma ondulación que las tiras: por arriba y por abajo, a medio paso de cada tira.
      Path silueta(double margen) {
        final p = Path()..moveTo(_banderaX - margen, _banderaY - margen);

        for (var i = 0; i < tiras; i++) {
          p.lineTo(
            _banderaX + (i + 0.5) * ancho,
            _banderaY + desplazamiento(i) - margen,
          );
        }
        final fin = _banderaX + _anchoBandera + margen;
        p.lineTo(fin, _banderaY + desplazamiento(tiras - 1) - margen);
        p.lineTo(fin, _banderaY + desplazamiento(tiras - 1) + alto + margen);

        for (var i = tiras - 1; i >= 0; i--) {
          p.lineTo(
            _banderaX + (i + 0.5) * ancho,
            _banderaY + desplazamiento(i) + alto + margen,
          );
        }

        return p
          ..lineTo(_banderaX - margen, _banderaY + alto + margen)
          ..close();
      }

      // Detrás, una sombra suave (negro al 25 %, desenfoque de ~6 px, 3 px más abajo) con la misma forma.
      canvas.drawPath(
        silueta(0).shift(const Offset(0, 3)),
        Paint()
          ..color = Colors.black.withValues(alpha: 0.25)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );

      for (var i = 0; i < tiras; i++) {
        final u = i / (tiras - 1);
        final fase = u * 1.35 - v * 2;
        final dy = desplazamiento(i);
        final sombra = math.cos(dosPi * fase) * u;

        final destino = Rect.fromLTWH(
          _banderaX + i * ancho,
          _banderaY + dy,
          ancho + 0.6,
          alto,
        );

        canvas.drawImageRect(
          imagen,
          Rect.fromLTWH(i * origen, 0, origen, imagen.height.toDouble()),
          destino,
          pintura,
        );

        // Un poco de sombra en las partes de la tela que bajan (da volumen sin tocar los colores).
        if (sombra > 0) {
          canvas.drawRect(
            destino,
            relleno(Colors.black.withValues(alpha: 0.10 * sombra)),
          );
        }
      }

      // Contorno blanco fino por FUERA del borde (a 0,75 px, con 1,5 de grosor): separa la franja azul del fondo sin tapar
      // la corona ni las barras.
      canvas.drawPath(
        silueta(0.75),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..strokeJoin = StrokeJoin.round
          ..color = Colors.white.withValues(alpha: 0.9),
      );
    }

    // El asta, por encima del borde de la bandera, con su remate.
    canvas.drawLine(
      const Offset(_astaX, _astaArriba),
      const Offset(_astaX, _astaAbajo),
      trazo(_asta, 5)..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(const Offset(_astaX, _astaArriba), 6, relleno(_asta));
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
