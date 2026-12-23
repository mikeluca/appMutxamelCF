import 'package:app_mutxamel_cf/features/calendario/model/festivo_model.dart';
import 'package:app_mutxamel_cf/features/coordinacion/pages/festivos_page.dart';
import 'package:app_mutxamel_cf/features/coordinacion/services/festivos_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import '../directo/harness.dart';

class _Falso extends FestivosService {
  @override
  Future<List<PeriodoFestivoModel>> listar({int? temporadaId}) async => [
    PeriodoFestivoModel(
      id: 9,
      nombre: 'Navidad',
      fechaInicio: DateTime(2026, 12, 22),
      fechaFin: DateTime(2027, 1, 6),
      dias: 16,
      todoElClub: true,
    ),
  ];

  @override
  Future<List<String>> categorias() async => ['Alevín'];
}

void main() {
  setUpAll(() async => initializeDateFormatting('es'));

  testWidgets('el formulario y la lista de Festivos no llevan tema', (
    tester,
  ) async {
    pantalla(tester);
    await tester.pumpWidget(appCon(FestivosPage(servicio: _Falso())));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('tema-festivo-9')), findsNothing);
    expect(find.byKey(const ValueKey('solo-tema-festivo-9')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('anadir-festivo')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('festivo-tema')), findsNothing);
    expect(find.byKey(const ValueKey('festivo-solo-tema')), findsNothing);
    expect(find.text('Tema de la app'), findsNothing);
    expect(find.text('Solo tema'), findsNothing);
  });
}
