import 'package:app_mutxamel_cf/features/convocatorias/model/convocatoria_model.dart';
import 'package:app_mutxamel_cf/features/convocatorias/services/convocatoria_service.dart';
import 'package:app_mutxamel_cf/features/coordinacion/models/coordinacion_model.dart';
import 'package:app_mutxamel_cf/features/ficha_partido/models/ficha_partido_model.dart';
import 'package:app_mutxamel_cf/features/ficha_partido/widgets/ficha_cabecera.dart';
import 'package:app_mutxamel_cf/features/matches/models/match_model.dart';
import 'package:app_mutxamel_cf/features/matches/models/partido_estadisticas_model.dart';
import 'package:app_mutxamel_cf/features/matches/pages/matches_page.dart';
import 'package:app_mutxamel_cf/features/matches/pages/resultado_partido_form_page.dart';
import 'package:app_mutxamel_cf/features/matches/services/match_service.dart';
import 'package:app_mutxamel_cf/features/matches/widgets/match_card.dart';
import 'package:app_mutxamel_cf/features/teams/models/player_model.dart';
import 'package:app_mutxamel_cf/features/teams/services/team_services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import '../directo/harness.dart';

final DateTime _dia = DateTime.now().add(const Duration(days: 10));
final DateTime _diaSolo = DateTime(_dia.year, _dia.month, _dia.day);

MatchModel _partido({bool suspendido = false, String? motivo}) => MatchModel(
  id: 30,
  equipoId: 7,
  categoria: 'Cadete',
  equipo: 'Cadete A',
  rival: 'Pego',
  dia: _diaSolo,
  hora: '18:00',
  campo: 'Campo Municipal',
  suspendido: suspendido,
  motivoSuspension: motivo,
);

class _Partidos extends MatchService {
  final List<String> llamadas = [];
  String? motivo;
  bool? avisar;
  Object? error;

  @override
  Future<PartidoEstadisticasModel> obtenerEstadisticas(int partidoId) async =>
      PartidoEstadisticasModel(partidoId: partidoId, admiteEstadisticas: false);

  @override
  Future<MatchModel> suspenderPartido({
    required int partidoId,
    String? motivo,
    bool avisar = false,
  }) async {
    if (error != null) throw error!;

    llamadas.add('suspender');
    this.motivo = motivo;
    this.avisar = avisar;

    return _partido(suspendido: true, motivo: motivo);
  }

  @override
  Future<MatchModel> quitarSuspension(int partidoId) async {
    llamadas.add('quitar');

    return _partido();
  }
}

class _Equipos extends TeamService {
  @override
  Future<List<PlayerModel>> obtenerJugadores(int equipoId) async => const [];
}

class _Convocatorias extends ConvocatoriaService {
  @override
  Future<List<ConvocatoriaModel>> obtenerPorEquipo(int equipoId) async =>
      const [];
}

Widget _formulario(MatchModel partido, _Partidos partidos) => appCon(
  ResultadoPartidoFormPage(
    partido: partido,
    matchService: partidos,
    teamService: _Equipos(),
    convocatoriaService: _Convocatorias(),
  ),
);

void main() {
  setUpAll(() async => initializeDateFormatting('es'));

  group('modelos', () {
    test('un JSON sin los campos nuevos sigue funcionando', () {
      final m = MatchModel.fromJson({
        'id': 1,
        'categoria': 'Cadete',
        'equipo': 'Cadete A',
        'rival': 'X',
      });

      expect(m.suspendido, isFalse);
      expect(m.motivoSuspension, isNull);
    });

    test('se leen suspendido y motivoSuspension', () {
      final m = MatchModel.fromJson({
        'id': 1,
        'categoria': 'Cadete',
        'equipo': 'Cadete A',
        'rival': 'X',
        'suspendido': true,
        'motivoSuspension': 'Lluvia',
      });

      expect(m.suspendido, isTrue);
      expect(m.motivoSuspension, 'Lluvia');
    });
  });

  group('formulario de resultado', () {
    testWidgets('por defecto es Jugado y muestra el marcador', (tester) async {
      pantalla(tester);
      await tester.pumpWidget(_formulario(_partido(), _Partidos()));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('selector-modo')), findsOneWidget);
      expect(find.text('Goles a favor'), findsOneWidget);
      expect(find.byKey(const ValueKey('boton-suspender')), findsNothing);
    });

    testWidgets(
      'Suspendido cambia el formulario y envía motivo y avisar (apagado por defecto)',
      (tester) async {
        pantalla(tester);
        final partidos = _Partidos();

        await tester.pumpWidget(_formulario(_partido(), partidos));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Suspendido'));
        await tester.pumpAndSettle();

        expect(find.text('Goles a favor'), findsNothing);
        expect(find.byKey(const ValueKey('suspension-motivo')), findsOneWidget);
        expect(
          tester
              .widget<SwitchListTile>(
                find.byKey(const ValueKey('suspension-avisar')),
              )
              .value,
          isFalse,
        );

        await tester.enterText(
          find.byKey(const ValueKey('suspension-motivo')),
          'Campo impracticable',
        );
        await tester.tap(find.byKey(const ValueKey('boton-suspender')));
        await tester.pumpAndSettle();

        expect(partidos.llamadas, ['suspender']);
        expect(partidos.motivo, 'Campo impracticable');
        expect(partidos.avisar, isFalse);
      },
    );

    testWidgets('con Avisar encendido se envía avisar true', (tester) async {
      pantalla(tester);
      final partidos = _Partidos();

      await tester.pumpWidget(_formulario(_partido(), partidos));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Suspendido'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('suspension-avisar')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('boton-suspender')));
      await tester.pumpAndSettle();

      expect(partidos.avisar, isTrue);
      expect(partidos.motivo ?? '', isEmpty);
    });

    testWidgets('si el servidor responde con error se enseña su mensaje', (
      tester,
    ) async {
      pantalla(tester);
      final partidos = _Partidos()..error = 'No puedes suspender este partido';

      await tester.pumpWidget(_formulario(_partido(), partidos));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Suspendido'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('boton-suspender')));
      await tester.pumpAndSettle();

      expect(find.textContaining('No puedes suspender'), findsOneWidget);
    });

    testWidgets(
      'un partido ya suspendido abre en Suspendido y permite quitarlo',
      (tester) async {
        pantalla(tester);
        final partidos = _Partidos();

        await tester.pumpWidget(
          _formulario(_partido(suspendido: true, motivo: 'Lluvia'), partidos),
        );
        await tester.pumpAndSettle();

        expect(find.text('Goles a favor'), findsNothing);
        expect(find.text('Lluvia'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('boton-quitar-suspension')));
        await tester.pumpAndSettle();

        expect(partidos.llamadas, ['quitar']);
      },
    );

    testWidgets('con goles sin guardar pide confirmación antes de suspender', (
      tester,
    ) async {
      pantalla(tester);
      await tester.pumpWidget(_formulario(_partido(), _Partidos()));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '3');
      await tester.tap(find.text('Suspendido'));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('descartar-goles')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('descartar-goles')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('boton-suspender')), findsOneWidget);
    });
  });

  group('etiquetas', () {
    testWidgets(
      'MatchCard: etiqueta Suspendido, motivo y "Pendiente de nueva fecha"; sin cuenta atrás ni calendario',
      (tester) async {
        pantalla(tester);
        await tester.pumpWidget(
          appCon(
            SingleChildScrollView(
              child: MatchCard(
                match: _partido(suspendido: true, motivo: 'Lluvia'),
                ahora: () => _diaSolo.subtract(const Duration(hours: 5)),
              ),
            ),
          ),
        );

        expect(find.text('Suspendido'), findsWidgets);
        expect(find.text('Lluvia'), findsOneWidget);
        expect(find.text('Pendiente de nueva fecha'), findsOneWidget);
        expect(find.byKey(const ValueKey('cuenta-atras')), findsNothing);
        expect(find.text('Añadir a mi calendario'), findsNothing);
        expect(find.text('Pendiente de resultado'), findsNothing);
      },
    );

    testWidgets('lista de Partidos: etiqueta y sin calendario', (tester) async {
      pantalla(tester);
      await tester.pumpWidget(
        appCon(
          SingleChildScrollView(
            child: PartidoListaCard(
              partido: _partido(suspendido: true, motivo: 'Lluvia'),
            ),
          ),
        ),
      );

      expect(find.text('Suspendido'), findsWidgets);
      expect(find.text('Lluvia'), findsOneWidget);
      expect(find.text('Pendiente de nueva fecha'), findsOneWidget);
      expect(find.text('Añadir a mi calendario'), findsNothing);
    });

    testWidgets(
      'cabecera de la ficha: Suspendido en lugar de la cuenta atrás',
      (tester) async {
        pantalla(tester);
        await tester.pumpWidget(
          appCon(
            SingleChildScrollView(
              child: FichaCabecera(
                cabecera: CabeceraFicha(
                  partidoId: 30,
                  equipoLocal: 'Mutxamel',
                  equipoVisitante: 'Pego',
                  dia: _diaSolo,
                  hora: '18:00',
                  suspendido: true,
                ),
              ),
            ),
          ),
        );

        expect(find.byKey(const ValueKey('ficha-suspendido')), findsOneWidget);
        expect(find.text('Suspendido'), findsOneWidget);
      },
    );

    test('Fin de semana lee la lista de suspendidos', () {
      final f = FinDeSemanaModel.fromJson({
        'suspendidos': [
          {
            'equipoId': 1,
            'equipo': 'Cadete A',
            'partidoId': 5,
            'rival': 'Pego',
            'motivo': 'Lluvia',
          },
        ],
      });

      expect(f.suspendidos.single.motivoSuspension, 'Lluvia');
      expect(FinDeSemanaModel.fromJson({}).suspendidos, isEmpty);
    });
  });
}
