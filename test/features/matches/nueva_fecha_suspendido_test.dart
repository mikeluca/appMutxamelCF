import 'package:app_mutxamel_cf/features/auth/pages/mis_partidos_page.dart';
import 'package:app_mutxamel_cf/features/matches/models/match_model.dart';
import 'package:app_mutxamel_cf/features/matches/services/match_service.dart';
import 'package:app_mutxamel_cf/features/matches/widgets/suspender_partido_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import '../directo/harness.dart';

/// El día 15 del mes pasado: seguro que ya ha pasado.
DateTime _pasado() {
  final hoy = DateTime.now();

  return DateTime(hoy.year, hoy.month - 1, 15);
}

MatchModel _partido({
  bool suspendido = true,
  String? resultado,
  int? golesFavor,
}) => MatchModel(
  id: 1,
  equipoId: 7,
  categoria: 'Cadete',
  equipo: 'Cadete A',
  rival: 'Pego',
  dia: _pasado(),
  hora: '18:00',
  campo: 'Els Oms',
  tipo: 'AMISTOSO',
  suspendido: suspendido,
  motivoSuspension: suspendido ? 'Lluvia' : null,
  resultado: resultado,
  golesFavor: golesFavor,
  golesContra: golesFavor == null ? null : 0,
);

class _Partidos extends MatchService {
  final List<MatchModel> lista;
  final List<String> llamadas = [];
  Map<String, Object?>? enviado;

  _Partidos(this.lista);

  @override
  Future<List<MatchModel>> obtenerUltimosPorEquipoId(
    int equipoId, {
    int limite = 5,
  }) async => lista;

  @override
  Future<MatchModel> actualizarPartido({
    required int partidoId,
    required int equipoId,
    required String rival,
    String? dia,
    String? hora,
    String? campo,
    String? resultado,
    String? tipo,
  }) async {
    llamadas.add('actualizar');
    enviado = {
      'rival': rival,
      'dia': dia,
      'hora': hora,
      'campo': campo,
      'resultado': resultado,
      'tipo': tipo,
    };

    return _partido(suspendido: false);
  }

  @override
  Future<MatchModel> quitarSuspension(int partidoId) async {
    llamadas.add('quitar');

    return _partido(suspendido: false);
  }
}

Future<void> _abrir(WidgetTester tester, _Partidos partidos) async {
  pantalla(tester);
  await tester.pumpWidget(
    appCon(
      SingleChildScrollView(
        child: EquipoSeccionPartidos(
          matchService: partidos,
          titulo: 'Cadete A',
          equipoNombre: 'Cadete A',
          equipoId: 7,
          puedeGestionar: true,
        ),
      ),
    ),
  );
  await tester.tap(find.text('Cadete A'));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async => initializeDateFormatting('es'));

  testWidgets(
    'un suspendido con la fecha pasada se puede editar; al cambiar el día avisa y manda el resto de datos intactos',
    (tester) async {
      final partidos = _Partidos([_partido()]);

      await _abrir(tester, partidos);

      expect(find.byKey(const ValueKey('accion-nueva-fecha')), findsOneWidget);
      // Y conserva el botón del resultado
      expect(find.byTooltip('Introducir resultado'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('accion-nueva-fecha')));
      await tester.pumpAndSettle();

      // Cambia el día: del 15 al 20 del mes pasado
      await tester.tap(find.byIcon(Icons.calendar_today_outlined).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('20'));
      await tester.pump();
      await tester.tap(
        find.textContaining(RegExp('aceptar|ok', caseSensitive: false)),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Al cambiar la fecha, el partido dejará de estar suspendido.',
        ),
        findsOneWidget,
      );
      expect(partidos.llamadas, isEmpty);

      await tester.tap(find.byKey(const ValueKey('confirmar-cambio-fecha')));
      await tester.pumpAndSettle();

      expect(partidos.llamadas, ['actualizar']);

      final hoy = DateTime.now();
      final nuevo = DateTime(hoy.year, hoy.month - 1, 20);

      expect(partidos.enviado, {
        'rival': 'Pego',
        'dia':
            '${nuevo.year.toString().padLeft(4, '0')}-${nuevo.month.toString().padLeft(2, '0')}-20',
        'hora': '18:00',
        'campo': 'Els Oms',
        'resultado': null,
        'tipo': 'AMISTOSO',
      });
    },
  );

  testWidgets('un partido con resultado no enseña el icono de suspender', (
    tester,
  ) async {
    await _abrir(
      tester,
      _Partidos([_partido(suspendido: false, resultado: '2-1', golesFavor: 2)]),
    );

    expect(find.byKey(const ValueKey('accion-suspender')), findsNothing);
    expect(find.byKey(const ValueKey('accion-nueva-fecha')), findsNothing);
  });

  testWidgets('un partido pasado sin resultado sí lo enseña', (tester) async {
    await _abrir(tester, _Partidos([_partido(suspendido: false)]));

    expect(find.byKey(const ValueKey('accion-suspender')), findsOneWidget);
  });

  test('admiteSuspension: no con resultado, cancelado ni rival retirado', () {
    expect(admiteSuspension(_partido(suspendido: false)), isTrue);
    expect(admiteSuspension(_partido()), isTrue);
    expect(
      admiteSuspension(_partido(suspendido: false, golesFavor: 1)),
      isFalse,
    );
    expect(
      admiteSuspension(
        const MatchModel(
          equipoId: 7,
          categoria: 'C',
          equipo: 'C',
          rival: 'X',
          rivalRetirado: true,
        ),
      ),
      isFalse,
    );
    expect(
      admiteSuspension(
        const MatchModel(
          equipoId: 7,
          categoria: 'C',
          equipo: 'C',
          rival: 'X',
          cancelado: true,
        ),
      ),
      isFalse,
    );
  });

  testWidgets('quitar la suspensión pide confirmación', (tester) async {
    final partidos = _Partidos([_partido()]);

    await _abrir(tester, partidos);

    await tester.tap(find.byKey(const ValueKey('accion-suspender')));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'El partido volverá a estar pendiente de jugar o de resultado. ¿Quitar la suspensión?',
      ),
      findsOneWidget,
    );
    expect(partidos.llamadas, isEmpty);

    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();

    expect(partidos.llamadas, isEmpty);

    await tester.tap(find.byKey(const ValueKey('accion-suspender')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('confirmar-quitar-suspension')));
    await tester.pumpAndSettle();

    expect(partidos.llamadas, ['quitar']);
  });
}
