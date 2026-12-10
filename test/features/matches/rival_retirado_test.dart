import 'package:app_mutxamel_cf/features/ficha_partido/models/ficha_partido_model.dart';
import 'package:app_mutxamel_cf/features/ficha_partido/widgets/ficha_cabecera.dart';
import 'package:app_mutxamel_cf/features/matches/models/match_model.dart';
import 'package:app_mutxamel_cf/features/matches/pages/matches_page.dart';
import 'package:app_mutxamel_cf/features/matches/widgets/match_card.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import '../directo/harness.dart';

/// Un partido dentro de diez días (para que sea "futuro" de verdad: el botón del calendario solo sale en los futuros).
final DateTime _dia = DateTime.now().add(const Duration(days: 10));
final DateTime _diaSolo = DateTime(_dia.year, _dia.month, _dia.day);

/// Faltan unas horas para las 18:00 de ese día.
final DateTime _ahora = DateTime(_dia.year, _dia.month, _dia.day, 13, 0);

MatchModel _partido({bool retirado = false, String equipo = 'Primer Equipo'}) =>
    MatchModel(
      id: 30,
      equipoId: 7,
      categoria: equipo,
      equipo: equipo,
      rival: retirado ? 'C.D. Ejemplo (Retirado)' : 'Pego',
      dia: _diaSolo,
      hora: '18:00',
      campo: 'Campo Municipal',
      rivalRetirado: retirado,
    );

void main() {
  setUpAll(() async => initializeDateFormatting('es'));

  test(
    'rivalRetirado se lee del JSON del partido (y por defecto es false)',
    () {
      final json = {
        'id': 1,
        'categoria': 'Cadete',
        'equipo': 'Cadete A',
        'rival': 'X (Retirado)',
        'rivalRetirado': true,
      };

      expect(MatchModel.fromJson(json).rivalRetirado, isTrue);
      expect(
        MatchModel.fromJson({...json}..remove('rivalRetirado')).rivalRetirado,
        isFalse,
      );
    },
  );

  group('la tarjeta de Inicio y de Mis partidos (MatchCard)', () {
    testWidgets(
      'con el rival retirado: etiqueta "Rival retirado" en gris, sin cuenta atrás ni botón de calendario',
      (tester) async {
        pantalla(tester);
        await tester.pumpWidget(
          appCon(
            SingleChildScrollView(
              child: MatchCard(
                match: _partido(retirado: true),
                mostrarPrimerEquipo: true,
                ahora: () => _ahora,
              ),
            ),
          ),
        );

        expect(find.text('Rival retirado'), findsOneWidget);
        expect(find.text('PRÓXIMO PARTIDO'), findsNothing);
        expect(find.byKey(const ValueKey('cuenta-atras')), findsNothing);
        expect(find.text('Añadir a mi calendario'), findsNothing);

        // La etiqueta es gris
        final cabecera = tester.widget<Container>(
          find
              .ancestor(
                of: find.text('Rival retirado'),
                matching: find.byType(Container),
              )
              .first,
        );

        expect(
          (cabecera.color ?? (cabecera.decoration as BoxDecoration?)?.color),
          Colors.grey.shade600,
        );
      },
    );

    testWidgets(
      'un partido normal: próximo partido, cuenta atrás y botón de calendario',
      (tester) async {
        pantalla(tester);
        await tester.pumpWidget(
          appCon(
            SingleChildScrollView(
              child: MatchCard(
                match: _partido(),
                mostrarPrimerEquipo: true,
                ahora: () => _ahora,
              ),
            ),
          ),
        );

        expect(find.text('Rival retirado'), findsNothing);
        expect(find.byKey(const ValueKey('cuenta-atras')), findsOneWidget);
        expect(find.text('Añadir a mi calendario'), findsOneWidget);
      },
    );
  });

  group('la lista de Partidos (PartidoListaCard)', () {
    testWidgets(
      'con el rival retirado: etiqueta y sin botón de calendario; el normal, como siempre',
      (tester) async {
        pantalla(tester);

        await tester.pumpWidget(
          appCon(
            SingleChildScrollView(
              child: PartidoListaCard(
                partido: _partido(retirado: true, equipo: 'Cadete A'),
              ),
            ),
          ),
        );

        expect(find.text('Rival retirado'), findsOneWidget);
        expect(find.text('Añadir a mi calendario'), findsNothing);

        await tester.pumpWidget(
          appCon(
            SingleChildScrollView(
              child: PartidoListaCard(partido: _partido(equipo: 'Cadete A')),
            ),
          ),
        );
        await tester.pump();

        expect(find.text('Rival retirado'), findsNothing);
        expect(find.text('PRÓXIMO PARTIDO'), findsOneWidget);
      },
    );

    testWidgets(
      'un rival retirado de un partido ya pasado sigue en la lista, sin pedir resultado',
      (tester) async {
        pantalla(tester);

        final pasado = MatchModel(
          id: 31,
          equipoId: 7,
          categoria: 'Cadete',
          equipo: 'Cadete A',
          rival: 'RETIRADO',
          dia: DateTime(2020, 1, 1),
          hora: '11:00',
          pendienteResultado: true,
          rivalRetirado: true,
        );

        await tester.pumpWidget(
          appCon(
            SingleChildScrollView(child: PartidoListaCard(partido: pasado)),
          ),
        );

        expect(find.text('Rival retirado'), findsOneWidget);
      },
    );
  });

  group('la ficha del partido', () {
    testWidgets(
      'con el rival retirado: "Rival retirado" en lugar del estado y la cuenta atrás',
      (tester) async {
        pantalla(tester);

        await tester.pumpWidget(
          appCon(
            FichaCabecera(
              cabecera: CabeceraFicha(
                partidoId: 30,
                equipoLocal: 'Mutxamel CF',
                equipoVisitante: 'C.D. Ejemplo (Retirado)',
                dia: DateTime(2026, 11, 14),
                hora: '18:00',
                estado: EstadoFicha.proximo,
                competicion: 'Liga',
                rivalRetirado: true,
              ),
              ahora: () => _ahora,
            ),
          ),
        );

        expect(
          find.byKey(const ValueKey('ficha-rival-retirado')),
          findsOneWidget,
        );
        expect(find.text('Rival retirado'), findsOneWidget);
        expect(find.byKey(const ValueKey('cuenta-atras')), findsNothing);
      },
    );
  });

  testWidgets('los tres idiomas', (tester) async {
    expect(
      (await AppLocalizations.delegate.load(
        const Locale('es'),
      )).matchRivalWithdrawn,
      'Rival retirado',
    );
    expect(
      (await AppLocalizations.delegate.load(
        const Locale('ca'),
      )).matchRivalWithdrawn,
      'Rival retirat',
    );
    expect(
      (await AppLocalizations.delegate.load(
        const Locale('en'),
      )).matchRivalWithdrawn,
      'Opponent withdrawn',
    );
  });
}
