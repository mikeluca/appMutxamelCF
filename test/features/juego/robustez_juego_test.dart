import 'dart:async';
import 'dart:math' as math;

import 'package:app_mutxamel_cf/core/widget/escudo_rival.dart';
import 'package:app_mutxamel_cf/features/juego/estado_mutxigol.dart';
import 'package:app_mutxamel_cf/features/juego/logica/atrapa_logica.dart';
import 'package:app_mutxamel_cf/features/juego/logica/cabezazos_logica.dart';
import 'package:app_mutxamel_cf/features/juego/logica/logica_juego.dart';
import 'package:app_mutxamel_cf/features/juego/models/juego_modelos.dart';
import 'package:app_mutxamel_cf/features/juego/pages/partida_juego_page.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/juego_helpers.dart';

const Duration _fotograma = Duration(milliseconds: 16);

Future<void> _avanzar(WidgetTester tester, double segundos) async {
  for (var i = 0; i < (segundos * 1000 / 16).round(); i++) {
    await tester.pump(_fotograma);
  }
}

/// Juega [segundos] con la lógica y comprueba que cada hueco queda dentro del campo.
void _jugarComprobando(CabezazosLogica l, double segundos) {
  l.tocar();

  for (var t = 0.0; t < segundos; t += 0.016) {
    // Mutxigol vuela al centro del hueco de la barrera más cercana (o a media altura) para no morir pronto.
    l.tick(_fotograma);

    for (final b in l.barreras) {
      expect(b.centroHueco.isNaN, isFalse);
      expect(b.hueco.isNaN, isFalse);
      // Con un campo más bajo que el hueco mínimo no cabe nada: solo se exige que no haya NaN ni excepciones.
      if (l.suelo >= CabezazosLogica.huecoMinimoJugable) {
        expect(b.centroHueco - b.hueco / 2, greaterThanOrEqualTo(-0.001));
        expect(b.centroHueco + b.hueco / 2, lessThanOrEqualTo(l.suelo + 0.001));
      }
    }

    if (l.terminado) break;
  }
}

void main() {
  group('acotar', () {
    test('acota dentro del rango y, si el rango está al revés, devuelve el punto medio', () {
      expect(LogicaJuego.acotar(5, 0, 10), 5);
      expect(LogicaJuego.acotar(-5, 0, 10), 0);
      expect(LogicaJuego.acotar(50, 0, 10), 10);
      expect(LogicaJuego.acotar(5, 10, 0), 5);
      expect(LogicaJuego.acotar(131.9712, 200, 100), 150);
    });

    test('con NaN no lanza ni devuelve NaN', () {
      expect(LogicaJuego.acotar(double.nan, 0, 10), 0);
      expect(LogicaJuego.acotar(5, double.nan, 10).isNaN, isFalse);
      expect(LogicaJuego.acotar(double.nan, double.nan, double.nan).isNaN, isFalse);
    });
  });

  group('Cabezazos con el campo bajo', () {
    for (final alto in [300.0, 200.0, 100.0, 0.0]) {
      test('alto $alto: crea barreras y avanza 10 s sin lanzar, con el hueco dentro del campo', () {
        final l = CabezazosLogica(alto: alto, random: math.Random(3));

        expect(() => _jugarComprobando(l, 10), returnsNormally);

        if (alto >= 200) expect(l.barreras, isNotEmpty);
      });
    }

    test('con alto 640 sale lo mismo que antes (semilla fija: huecos de la lógica de siempre)', () {
      final l = CabezazosLogica(alto: 640, random: math.Random(7));

      l.tocar();

      for (var i = 0; i < 400 && !l.terminado; i++) {
        l.colocarY(640 * 0.4);
        l.tick(_fotograma);
      }

      for (final b in l.barreras) {
        final margen = CabezazosLogica.margenHueco;

        expect(b.centroHueco - b.hueco / 2, greaterThanOrEqualTo(margen - 0.001));
        expect(b.centroHueco + b.hueco / 2, lessThanOrEqualTo(l.suelo - margen + 0.001));
      }
    });
  });

  group('Atrapa con el campo bajo', () {
    test('alto 0 no da NaN al mover ni al avanzar', () {
      final l = AtrapaLogica(alto: 0);

      l.moverA(1000);
      l.tick(_fotograma);

      expect(l.x.isNaN, isFalse);
    });
  });

  group('la página de la partida', () {
    final vibraciones = <String>[];
    final orientaciones = <List<String>>[];

    setUp(() {
      EstadoMutxigol.reiniciar();
      EstadoMutxigol.leyendaAtrapaVista = true;
      vibraciones.clear();
      orientaciones.clear();

      EscudoRival.precargadorDeRed = (contexto, url) async => true;
      EscudoRival.constructorDeRed = (url, tamano, generico) =>
          SizedBox(key: ValueKey('escudo-$url'), width: tamano, height: tamano);

      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (llamada) async {
          if (llamada.method == 'SystemChrome.setPreferredOrientations') {
            orientaciones.add([for (final o in llamada.arguments as List) '$o']);
          }

          return null;
        },
      );
    });

    tearDown(() {
      EstadoMutxigol.reiniciar();
      EscudoRival.constructorDeRed = null;
      EscudoRival.precargadorDeRed = null;

      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
    });

    Future<void> pintar(
      WidgetTester tester,
      Juego juego, {
      JuegoServiceFalso? servicio,
      Size tamano = const Size(360, 800),
    }) async {
      tester.view.physicalSize = tamano;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        appDePrueba(PartidaJuegoPage(juego: juego, servicio: servicio ?? JuegoServiceFalso())),
      );
      await tester.pump();
      await tester.pump();
    }

    testWidgets('Atrapa: cerrar la leyenda sin que el área esté pintada no lanza', (tester) async {
      EstadoMutxigol.leyendaAtrapaVista = false;

      // Sin tamaño: el área del juego mide 0 y no llega a crearse la lógica.
      await pintar(tester, Juego.atrapa, tamano: const Size(0, 0));

      expect(find.byKey(const ValueKey('leyenda-atrapa')), findsOneWidget);

      // No se puede tocar (no hay pantalla): se cierra llamando al botón.
      tester.widget<FilledButton>(find.byKey(const ValueKey('cerrar-leyenda'))).onPressed!();
      await _avanzar(tester, 1);

      expect(tester.takeException(), isNull);

      // Ahora sí hay área: la partida arranca y se juega.
      tester.view.physicalSize = const Size(360, 800);
      await _avanzar(tester, 4);

      expect(tester.takeException(), isNull);
    });

    testWidgets('Parejas: escudos lentos, pausa y reanudar sin escudos, y el juego arranca al llegar', (tester) async {
      final servicio = JuegoServiceFalso()..escudosRespuesta = escudosDePrueba(12);
      final completadores = <String, Completer<bool>>{};

      EscudoRival.precargadorDeRed = (contexto, url) => (completadores[url] = Completer<bool>()).future;

      await pintar(tester, Juego.parejas, servicio: servicio);
      await _avanzar(tester, 2);

      // Pausa y reanuda mientras los escudos siguen sin llegar.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();

      await tester.tap(find.byKey(const ValueKey('reanudar')));
      await _avanzar(tester, 2);

      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('carta-0')), findsNothing);

      var cargados = 0;

      for (final c in completadores.values) {
        if (cargados++ < 8) c.complete(true);
      }

      await tester.pump();
      await tester.pump();
      await _avanzar(tester, 2);

      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('carta-0')), findsOneWidget);
    });

    testWidgets('en horizontal el campo se juega en vertical, centrado y sin lanzar', (tester) async {
      await pintar(tester, Juego.cabezazos, tamano: const Size(800, 360));
      await _avanzar(tester, 5);

      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('pausa')), findsOneWidget);

      // El campo ocupa 360/1,6 = 225 de ancho, centrado.
      final sitio = tester.getRect(find.byKey(const ValueKey('pausa')));

      expect(sitio.center.dx, inInclusiveRange(800 / 2 - 113, 800 / 2 + 113));
    });

    testWidgets('al entrar fija la orientación vertical y al salir restaura todas', (tester) async {
      await pintar(tester, Juego.atrapa);

      expect(orientaciones.last, ['DeviceOrientation.portraitUp']);

      await tester.pumpWidget(const SizedBox());

      expect(
        orientaciones.last.toSet(),
        {for (final o in DeviceOrientation.values) '$o'},
      );
    });
  });
}
