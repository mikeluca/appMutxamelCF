import 'package:app_mutxamel_cf/core/version/tema_arranque.dart';
import 'package:app_mutxamel_cf/features/calendario/model/festivo_model.dart';
import 'package:app_mutxamel_cf/features/coordinacion/pages/festivos_page.dart';
import 'package:app_mutxamel_cf/features/coordinacion/services/festivos_service.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

class _Falso extends FestivosService {
  _Falso({this.periodos = const []});

  final List<PeriodoFestivoModel> periodos;
  final List<Map<String, Object?>> enviados = [];

  @override
  Future<List<PeriodoFestivoModel>> listar({int? temporadaId}) async =>
      List.of(periodos);

  @override
  Future<List<String>> categorias() async => ['Alevín', 'Infantil'];

  @override
  Future<ResumenFestivoModel> crear({
    required String nombre,
    required DateTime inicio,
    required DateTime fin,
    required bool todoElClub,
    required List<String> categorias,
    TemaArranque temaArranque = TemaArranque.ninguno,
    bool soloTema = false,
  }) async {
    enviados.add({
      'accion': 'crear',
      'todoElClub': todoElClub,
      'temaArranque': temaArranque,
      'soloTema': soloTema,
    });

    return const ResumenFestivoModel();
  }

  @override
  Future<ResumenFestivoModel> actualizar({
    required int id,
    required String nombre,
    required DateTime inicio,
    required DateTime fin,
    required bool todoElClub,
    required List<String> categorias,
    TemaArranque temaArranque = TemaArranque.ninguno,
    bool soloTema = false,
  }) async {
    enviados.add({
      'accion': 'actualizar',
      'todoElClub': todoElClub,
      'temaArranque': temaArranque,
      'soloTema': soloTema,
    });

    return const ResumenFestivoModel();
  }
}

PeriodoFestivoModel _periodo({
  TemaArranque tema = TemaArranque.ninguno,
  bool soloTema = false,
  bool todo = true,
}) => PeriodoFestivoModel(
  id: 9,
  nombre: 'Cáncer de mama',
  fechaInicio: DateTime(2026, 10, 19),
  fechaFin: DateTime(2026, 10, 19),
  dias: 1,
  todoElClub: todo,
  categorias: todo ? const [] : const ['Alevín'],
  temaArranque: tema,
  soloTema: soloTema,
);

Future<void> _pintar(
  WidgetTester tester,
  Widget pagina, {
  String idioma = 'es',
}) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      locale: Locale(idioma),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: pagina,
    ),
  );
  await tester.pumpAndSettle();
}

DropdownButtonFormField<TemaArranque> _desplegable(WidgetTester tester) =>
    tester.widget(find.byKey(const ValueKey('festivo-tema')));

SwitchListTile _soloTema(WidgetTester tester) =>
    tester.widget(find.byKey(const ValueKey('festivo-solo-tema')));

Future<void> _elegirTema(WidgetTester tester, String texto) async {
  await tester.tap(find.byKey(const ValueKey('festivo-tema')));
  await tester.pumpAndSettle();
  await tester.tap(find.text(texto).last);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
    await initializeDateFormatting('ca');
    await initializeDateFormatting('en');
  });

  group('formulario: tema de la app', () {
    testWidgets('el desplegable solo está activo con "Todo el club" y "Solo '
        'tema" solo con tema', (tester) async {
      final servicio = _Falso();

      await _pintar(
        tester,
        FestivoFormPage(servicio: servicio, existente: _periodo()),
      );

      expect(_desplegable(tester).enabled, isTrue);
      // Sin tema, "Solo tema" no se puede activar.
      expect(_soloTema(tester).onChanged, isNull);

      await _elegirTema(tester, 'Navidad');

      expect(_soloTema(tester).onChanged, isNotNull);

      // Con categorías concretas, el desplegable se bloquea y vuelve a Ninguno.
      await tester.tap(find.byKey(const ValueKey('festivo-todo-el-club')));
      await tester.pumpAndSettle();

      expect(_desplegable(tester).enabled, isFalse);
      expect(_soloTema(tester).onChanged, isNull);
      expect(_desplegable(tester).initialValue, TemaArranque.ninguno);
      expect(_soloTema(tester).value, isFalse);
    });

    testWidgets('trae Ninguno y los siete temas, y la ayuda', (tester) async {
      await _pintar(
        tester,
        FestivoFormPage(servicio: _Falso(), existente: _periodo()),
      );

      await tester.tap(find.byKey(const ValueKey('festivo-tema')));
      await tester.pumpAndSettle();

      for (final nombre in [
        'Ninguno',
        'Navidad',
        'Año Nuevo',
        'Día de Reyes',
        'Verano',
        'Día de la Comunitat Valenciana',
        'Moros i Cristians',
        'Día del cáncer de mama',
      ]) {
        expect(find.text(nombre), findsWidgets, reason: nombre);
      }

      // Siete temas más Ninguno: Pascua y Hogueras ya no están.
      expect(TemaArranque.conAdornos, hasLength(7));
      expect(
        find
            .byType(DropdownMenuItem<TemaArranque>)
            .evaluate()
            .map((e) => (e.widget as DropdownMenuItem<TemaArranque>).value)
            .toSet(),
        {...TemaArranque.conAdornos, TemaArranque.ninguno},
      );
      expect(find.text('Pascua'), findsNothing);
      expect(find.text('Hogueras'), findsNothing);

      await tester.tap(find.text('Navidad').last);
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Mientras dure el periodo, la pantalla de arranque de la app lleva adornos de esa época. Activa "Solo tema" para fechas en las que se entrena con normalidad.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('la petición lleva siempre temaArranque y soloTema', (
      tester,
    ) async {
      final servicio = _Falso();

      await _pintar(
        tester,
        FestivoFormPage(servicio: servicio, existente: _periodo()),
      );

      // Sin tema: Ninguno y false (el servicio los manda como null y false).
      await tester.tap(find.byKey(const ValueKey('guardar-festivo')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['temaArranque'], TemaArranque.ninguno);
      expect(servicio.enviados.single['soloTema'], isFalse);
    });

    testWidgets('con tema y "Solo tema" los manda y el resumen no habla de '
        'entrenamientos', (tester) async {
      final servicio = _Falso();

      await _pintar(
        tester,
        FestivoFormPage(servicio: servicio, existente: _periodo()),
      );
      await _elegirTema(tester, 'Día del cáncer de mama');
      await tester.tap(find.byKey(const ValueKey('festivo-solo-tema')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('guardar-festivo')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['accion'], 'actualizar');
      expect(servicio.enviados.single['temaArranque'], TemaArranque.cancerMama);
      expect(servicio.enviados.single['soloTema'], isTrue);
    });

    testWidgets('al editar, el formulario parte del tema y de "Solo tema"', (
      tester,
    ) async {
      await _pintar(
        tester,
        FestivoFormPage(
          servicio: _Falso(),
          existente: _periodo(
            tema: TemaArranque.morosCristianos,
            soloTema: true,
          ),
        ),
      );

      expect(_desplegable(tester).initialValue, TemaArranque.morosCristianos);
      expect(_soloTema(tester).value, isTrue);
    });
  });

  group('la lista', () {
    testWidgets('etiqueta el tema y "Solo tema"', (tester) async {
      await _pintar(
        tester,
        FestivosPage(
          servicio: _Falso(
            periodos: [_periodo(tema: TemaArranque.cancerMama, soloTema: true)],
          ),
        ),
      );

      expect(find.byKey(const ValueKey('tema-festivo-9')), findsOneWidget);
      expect(find.text('Día del cáncer de mama'), findsWidgets);
      expect(find.byKey(const ValueKey('solo-tema-festivo-9')), findsOneWidget);
      expect(find.text('Solo tema'), findsOneWidget);
    });

    testWidgets('sin tema, sin etiquetas', (tester) async {
      await _pintar(
        tester,
        FestivosPage(servicio: _Falso(periodos: [_periodo()])),
      );

      expect(find.byKey(const ValueKey('tema-festivo-9')), findsNothing);
      expect(find.byKey(const ValueKey('solo-tema-festivo-9')), findsNothing);
    });
  });

  group('resumen', () {
    test('de un periodo solo tema no habla de entrenamientos', () async {
      final r = const ResumenFestivoModel().conSoloTema(true);
      late String texto;

      // Un MaterialApp mínimo para tener localizaciones.
      final t = await AppLocalizations.delegate.load(const Locale('es'));
      texto = textoResumenFestivo(t, r);

      expect(texto, 'Periodo guardado. No cambia ningún entrenamiento.');
      expect(
        textoResumenFestivo(t, const ResumenFestivoModel()),
        'No ha cambiado ningún entrenamiento.',
      );
    });
  });

  group('modelo', () {
    test('lee temaArranque y soloTema, y sin ellos usa ninguno y false', () {
      final con = PeriodoFestivoModel.fromJson({
        'id': 1,
        'nombre': 'x',
        'fechaInicio': '2026-10-19',
        'fechaFin': '2026-10-19',
        'temaArranque': 'CANCER_MAMA',
        'soloTema': true,
      });
      final sin = PeriodoFestivoModel.fromJson({
        'id': 1,
        'nombre': 'x',
        'fechaInicio': '2026-10-19',
        'fechaFin': '2026-10-19',
      });

      expect(con.temaArranque, TemaArranque.cancerMama);
      expect(con.soloTema, isTrue);
      expect(sin.temaArranque, TemaArranque.ninguno);
      expect(sin.soloTema, isFalse);
    });
  });
}
