import 'package:app_mutxamel_cf/features/splash/temas/pintura.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('caminoSvg traslada los path con sus mismas coordenadas', () {
    test('M, L, H, V y Z absolutos y relativos', () {
      final p = caminoSvg('M10 20L30 20V40h-20z');

      expect(p.getBounds(), const Rect.fromLTRB(10, 20, 30, 40));
    });

    test('pares repetidos tras una orden y números pegados', () {
      // M10 10 y luego dos L implícitas; "5 .6-3.600" son 5, .6 y -3.6.
      final p = caminoSvg('M10 10 20 10 20 30');
      expect(p.getBounds(), const Rect.fromLTRB(10, 10, 20, 30));

      final q = caminoSvg('M0 0l5 .6-3.600 3z').getBounds();
      expect(q.left, 0);
      expect(q.right, 5);
      expect(q.bottom, closeTo(3.6, 1e-5));
    });

    test('curvas: C, Q y T con la reflexión del punto de control', () {
      // q15 -6 30 0 : control (15, 600); t30 0 refleja ese control en (45, 612). Los límites son los de los puntos de control.
      final b = caminoSvg('M0 606q15 -6 30 0t30 0').getBounds();

      expect(b, const Rect.fromLTRB(0, 600, 60, 612));

      expect(caminoSvg('M0 0C0 10 10 10 10 0').getBounds().right, 10);
    });

    test('arcos: la media luna del SVG se queda en su caja', () {
      final luna = caminoSvg('M22 -36A42 42 0 1 0 22 36A37 37 0 1 1 22 -36Z');
      var minX = 1e9, maxX = -1e9, minY = 1e9, maxY = -1e9;

      for (final m in luna.computeMetrics()) {
        for (var d = 0.0; d <= m.length; d += 0.5) {
          final p = m.getTangentForOffset(d)!.position;
          minX = p.dx < minX ? p.dx : minX;
          maxX = p.dx > maxX ? p.dx : maxX;
          minY = p.dy < minY ? p.dy : minY;
          maxY = p.dy > maxY ? p.dy : maxY;
        }
      }

      // Círculo exterior de radio 42 centrado en x ≈ 0,4; la punta de arriba y de abajo en x = 22.
      expect(minX, closeTo(-41.6, 0.6));
      expect(maxX, closeTo(22, 0.6));
      expect(minY, closeTo(-42, 0.6));
      expect(maxY, closeTo(42, 0.6));
    });

    test('una orden que no existe da error', () {
      expect(() => caminoSvg('M0 0X1 1'), throwsFormatException);
    });
  });

  group('Colocacion', () {
    const movil = Size(360, 780);

    test(
      'la base de las escenas queda 4 px por encima de los patrocinadores',
      () {
        const c = Colocacion(size: movil);

        // Patrocinadores: 65 de alto y 24 de margen inferior.
        expect(c.patrocinadoresArriba, 780 - 24 - 65);
        expect(c.sueloEscena, c.patrocinadoresArriba - 4);
      },
    );

    test('cuenta el margen del sistema de abajo (barra de gestos)', () {
      const sin = Colocacion(size: movil);
      const con = Colocacion(size: movil, abajo: 34);

      expect(con.sueloEscena, sin.sueloEscena - 34);
    });

    test(
      'en un móvil estrecho los patrocinadores se reducen y la base baja',
      () {
        const c = Colocacion(size: Size(320, 568));

        // (320 - 32) / 328 = 0,878: los patrocinadores miden 57 de alto.
        expect(
          c.patrocinadoresArriba,
          closeTo(568 - 24 - 65 * 288 / 328, 1e-9),
        );
      },
    );

    test(
      'la escala es 1 en 360, menor en un móvil estrecho y con tope en tableta',
      () {
        expect(const Colocacion(size: movil).escala, 1);
        expect(
          const Colocacion(size: Size(320, 568)).escala,
          closeTo(0.889, 0.001),
        );
        expect(
          const Colocacion(size: Size(800, 1280)).escala,
          closeTo(520 / 360, 1e-9),
        );
        expect(
          const Colocacion(size: Size(1200, 1900)).escala,
          closeTo(520 / 360, 1e-9),
        );
      },
    );

    test(
      'una escena de 100 de alto cabe a escala 1 en 360 × 780 sin tapar el saludo',
      () {
        const c = Colocacion(size: movil);
        final s = c.escalaAbajo(100);

        expect(s, 1);
        expect(c.sueloEscena - 100 * s, greaterThan(c.limiteSaludo));
      },
    );

    test(
      'si no hay altura la escena se reduce en proporción y nunca sube sobre el saludo',
      () {
        const c = Colocacion(size: Size(320, 568));
        final s = c.escalaAbajo(100);

        expect(s, lessThan(0.5));
        expect(
          c.sueloEscena - 100 * s,
          greaterThanOrEqualTo(c.limiteSaludo - 1e-9),
        );
      },
    );

    test('lo de arriba cuelga de debajo del notch y no llega al escudo', () {
      const c = Colocacion(size: Size(320, 568), arriba: 47);
      final s = c.escalaArriba(218);

      // El escudo empieza 110 por encima del centro de la pantalla.
      expect(47 + 218 * s, lessThanOrEqualTo(568 / 2 - 110));
    });

    test('el suelo sobrante en tableta llega a los bordes', () {
      const c = Colocacion(size: Size(800, 1280));
      final s = c.escala;

      expect(c.sobrante(s) * 2 + 360, closeTo(800 / s, 1e-9));
      expect(const Colocacion(size: movil).sobrante(1), 0);
    });
  });
}
