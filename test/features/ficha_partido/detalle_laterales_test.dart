import 'package:app_mutxamel_cf/features/ficha_partido/models/ficha_partido_model.dart';
import 'package:app_mutxamel_cf/features/ficha_partido/widgets/ficha_detalle.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// El Detalle de la ficha: cada evento pegado al lateral de su equipo (local a la izquierda, visitante a la derecha).

const double _ancho = 400;

FichaPartido _ficha(List<EventoFicha> recientesPrimero, {bool local = true}) =>
    FichaPartido(
      cabecera: CabeceraFicha(
        partidoId: 30,
        equipoLocal: local ? 'Mutxamel CF' : 'Pego',
        equipoVisitante: local ? 'Pego' : 'Mutxamel CF',
        estado: EstadoFicha.enJuego,
      ),
      eventos: recientesPrimero,
    );

Future<void> _pintar(
  WidgetTester tester,
  FichaPartido ficha, {
  double ancho = _ancho,
  double escala = 1,
  Locale locale = const Locale('es'),
  void Function(String, int?)? alTocar,
}) async {
  tester.view.physicalSize = Size(ancho, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, hijo) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(escala)),
        child: hijo!,
      ),
      home: Scaffold(
        body: FichaDetalle(ficha: ficha, alTocarJugador: alTocar),
      ),
    ),
  );
}

const _gol73 = EventoFicha(
  tipo: EventoFicha.golFavor,
  minuto: 73,
  jugador: 'Raúl',
  golesFavor: 1,
  golesContra: 0,
);

const _amarillaRival = EventoFicha(
  tipo: EventoFicha.tarjetaAmarilla,
  minuto: 70,
  rival: true,
);

const _cambio = EventoFicha(
  tipo: EventoFicha.cambio,
  minuto: 73,
  jugador: 'Ángel',
  jugadorEntra: 'Raúl',
);

void main() {
  group('lateral de cada equipo', () {
    testWidgets(
      'Mutxamel visitante: lo suyo a la derecha (minuto en el borde) y el rival a la izquierda',
      (tester) async {
        await _pintar(tester, _ficha([_gol73, _amarillaRival], local: false));

        final nuestro = tester.getRect(find.text("73'"));
        final rival = tester.getRect(find.text("70'"));

        // Minuto en el borde (12 px de margen) de su lado.
        expect(nuestro.right, closeTo(_ancho - 12, 1));
        expect(rival.left, closeTo(12, 1));

        // Visitante: texto · icono · minuto (de izquierda a derecha).
        final nombre = tester.getRect(find.text('Raúl'));
        final icono = tester.getRect(find.byKey(const ValueKey('icono-gol')));

        expect(nombre.right, lessThan(icono.left));
        expect(icono.right, lessThan(nuestro.left));

        // El rival: minuto · icono · texto.
        final tarjeta = tester.getRect(
          find.byKey(const ValueKey('tarjeta-amarilla')),
        );

        expect(rival.right, lessThan(tarjeta.left));
        expect(
          tarjeta.right,
          lessThan(tester.getRect(find.text('Rival')).left),
        );
        expect(tester.getRect(find.text('Rival')).left, lessThan(_ancho / 2));
      },
    );

    testWidgets('Mutxamel local: al revés', (tester) async {
      await _pintar(tester, _ficha([_gol73, _amarillaRival]));

      final nuestro = tester.getRect(find.text("73'"));
      final rival = tester.getRect(find.text("70'"));

      expect(nuestro.left, closeTo(12, 1));
      expect(rival.right, closeTo(_ancho - 12, 1));

      // Local: minuto · icono · pastilla · nombre.
      expect(
        tester.getRect(find.byKey(const ValueKey('icono-gol'))).right,
        lessThan(
          tester.getRect(find.byKey(const ValueKey('marcador-gol'))).left,
        ),
      );
      expect(
        tester.getRect(find.byKey(const ValueKey('marcador-gol'))).right,
        lessThan(tester.getRect(find.text('Raúl')).left),
      );
    });

    testWidgets('tarjetas, cambios y goles del rival van todos a su lado', (
      tester,
    ) async {
      await _pintar(
        tester,
        _ficha(const [
          EventoFicha(
            tipo: EventoFicha.tarjetaRoja,
            minuto: 80,
            rival: true,
            dorsalRival: 5,
          ),
          EventoFicha(
            tipo: EventoFicha.golContra,
            minuto: 60,
            golesFavor: 0,
            golesContra: 1,
          ),
          EventoFicha(
            tipo: EventoFicha.cambio,
            minuto: 50,
            rival: true,
            jugador: 'X',
            jugadorEntra: 'Y',
          ),
        ]),
      );

      for (final m in ["80'", "60'", "50'"]) {
        expect(tester.getRect(find.text(m)).right, closeTo(_ancho - 12, 1));
      }
    });
  });

  group('textos', () {
    testWidgets(
      'tarjeta del rival: sin dorsal "Rival", con dorsal "Rival · 7"',
      (tester) async {
        await _pintar(
          tester,
          _ficha(const [
            EventoFicha(
              tipo: EventoFicha.tarjetaAmarilla,
              minuto: 40,
              rival: true,
              dorsalRival: 7,
            ),
            _amarillaRival,
          ]),
        );

        expect(find.text('Rival'), findsOneWidget);
        expect(find.text('Rival · 7'), findsOneWidget);
      },
    );

    testWidgets('gol del rival con pastilla: "Rival · 9" o "Rival"', (
      tester,
    ) async {
      await _pintar(
        tester,
        _ficha(const [
          EventoFicha(
            tipo: EventoFicha.golContra,
            minuto: 30,
            golesFavor: 0,
            golesContra: 2,
            dorsalRival: 9,
          ),
          EventoFicha(
            tipo: EventoFicha.golContra,
            minuto: 10,
            golesFavor: 0,
            golesContra: 1,
          ),
        ]),
      );

      expect(find.text('Rival · 9'), findsOneWidget);
      expect(find.text('Rival'), findsOneWidget);
      expect(find.text('0-2'), findsOneWidget);
      expect(find.text('0-1'), findsOneWidget);
    });

    for (final idioma in ['ca', 'en']) {
      testWidgets('"Rival" se queda igual en $idioma', (tester) async {
        await _pintar(tester, _ficha([_amarillaRival]), locale: Locale(idioma));

        expect(find.text('Rival'), findsOneWidget);
      });
    }

    testWidgets('cambio en una línea: entra en negrita y sale en gris', (
      tester,
    ) async {
      await _pintar(tester, _ficha([_cambio]));

      final entra = tester.widget<Text>(
        find.byKey(const ValueKey('cambio-entra')),
      );
      final sale = tester.widget<Text>(
        find.byKey(const ValueKey('cambio-sale')),
      );

      expect(entra.style!.fontWeight, FontWeight.bold);
      expect(sale.style!.fontWeight, isNot(FontWeight.bold));
      expect(sale.style!.color, isNot(entra.style!.color));

      final re = tester.getRect(find.byKey(const ValueKey('cambio-entra')));
      final rs = tester.getRect(find.byKey(const ValueKey('cambio-sale')));

      // Una sola línea: misma altura, el que entra primero.
      expect(re.center.dy, closeTo(rs.center.dy, 1));
      expect(re.right, lessThan(rs.left));
    });

    testWidgets(
      'cambio del visitante en espejo: sale · entra · icono · minuto',
      (tester) async {
        await _pintar(tester, _ficha([_cambio], local: false));

        final re = tester.getRect(find.byKey(const ValueKey('cambio-entra')));
        final rs = tester.getRect(find.byKey(const ValueKey('cambio-sale')));
        final icono = tester.getRect(
          find.byKey(const ValueKey('icono-cambio')),
        );

        expect(rs.right, lessThan(re.left));
        expect(re.right, lessThan(icono.left));
        expect(icono.right, lessThan(tester.getRect(find.text("73'")).left));
      },
    );

    testWidgets('doble amarilla: iconos amarilla + roja y la nota', (
      tester,
    ) async {
      await _pintar(
        tester,
        _ficha(const [
          EventoFicha(
            tipo: EventoFicha.tarjetaRoja,
            minuto: 60,
            jugador: 'Pablo',
            dobleAmarilla: true,
          ),
        ]),
      );

      expect(
        find.byKey(const ValueKey('tarjetas-doble-amarilla')),
        findsOneWidget,
      );
      expect(find.text('Pablo'), findsOneWidget);
      expect(find.text('Doble amarilla'), findsOneWidget);
    });

    testWidgets('gol de penalti: "(p)" detrás del nombre', (tester) async {
      await _pintar(
        tester,
        _ficha(const [
          EventoFicha(
            tipo: EventoFicha.golFavor,
            minuto: 24,
            jugador: 'Planelles',
            golesFavor: 1,
            golesContra: 0,
            penalti: true,
          ),
        ]),
      );

      expect(find.text('Planelles (p)'), findsOneWidget);
    });

    testWidgets('lectura de accesibilidad: empieza por el equipo', (
      tester,
    ) async {
      final semantica = tester.ensureSemantics();

      await _pintar(tester, _ficha([_cambio, _amarillaRival]));

      expect(
        find.bySemanticsLabel("Mutxamel, 73', cambio: entra Raúl, sale Ángel"),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel("Rival, 70', tarjeta amarilla"),
        findsOneWidget,
      );

      semantica.dispose();
    });
  });

  group('separadores y tamaños', () {
    testWidgets(
      'el descanso y el final siguen a todo el ancho con su marcador',
      (tester) async {
        await _pintar(
          tester,
          _ficha(const [
            EventoFicha(
              tipo: EventoFicha.finalPartido,
              golesFavor: 1,
              golesContra: 0,
            ),
            _gol73,
            EventoFicha(
              tipo: EventoFicha.descanso,
              golesFavor: 0,
              golesContra: 0,
            ),
          ]),
        );

        expect(find.text('Final 1-0'), findsOneWidget);
        expect(find.text('Descanso 0-0'), findsOneWidget);
        expect(
          tester.getSize(find.byKey(const ValueKey('evento-0'))).width,
          _ancho,
        );
      },
    );

    testWidgets('minuto de 13 px, iconos de 16 y nombres de 14', (
      tester,
    ) async {
      await _pintar(tester, _ficha([_gol73]));

      expect(tester.widget<Text>(find.text("73'")).style!.fontSize, 13);
      expect(tester.getSize(find.byKey(const ValueKey('icono-gol'))).width, 16);
      expect(tester.widget<Text>(find.text('Raúl')).style!.fontSize, 14);
    });

    for (final escala in [1.0, 2.0]) {
      testWidgets('en 360 px nada desborda (letra x$escala)', (tester) async {
        await _pintar(
          tester,
          _ficha(const [
            EventoFicha(
              tipo: EventoFicha.cambio,
              minuto: 88,
              jugador: 'Juan Francisco Hernández de la Cruz',
              jugadorEntra: 'Alejandro Fernández-Montesinos',
            ),
            EventoFicha(
              tipo: EventoFicha.golFavor,
              minuto: 80,
              jugador: 'Cristian Manuel Rodríguez Gómez',
              golesFavor: 10,
              golesContra: 12,
              penalti: true,
            ),
            EventoFicha(
              tipo: EventoFicha.tarjetaRoja,
              minuto: 70,
              jugador: 'Francisco José Martínez López',
              dobleAmarilla: true,
            ),
            EventoFicha(
              tipo: EventoFicha.golContra,
              minuto: 60,
              golesFavor: 0,
              golesContra: 1,
              dorsalRival: 99,
            ),
          ]),
          ancho: 360,
          escala: escala,
        );

        expect(tester.takeException(), isNull);

        // Ninguna fila se sale de la pantalla.
        for (var i = 1; i <= 4; i++) {
          final r = tester.getRect(find.byKey(ValueKey('evento-${i - 1}')));

          expect(r.left, greaterThanOrEqualTo(0));
          expect(r.right, lessThanOrEqualTo(360));
        }
      });
    }
  });

  group('jugadores pulsables', () {
    testWidgets('los nuestros sí; los del rival no', (tester) async {
      final tocados = <String>[];

      await _pintar(
        tester,
        _ficha(const [
          _amarillaRival,
          EventoFicha(
            tipo: EventoFicha.tarjetaAmarilla,
            minuto: 40,
            rival: true,
            dorsalRival: 7,
            jugador: 'Dorsal 7',
          ),
          _gol73,
        ]),
        alTocar: (nombre, dorsal) => tocados.add(nombre),
      );

      await tester.tap(find.text('Raúl'));
      await tester.tap(find.text('Rival'));
      await tester.tap(find.text('Rival · 7'));

      expect(tocados, ['Raúl']);
    });
  });
}
