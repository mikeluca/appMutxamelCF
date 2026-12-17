import 'package:app_mutxamel_cf/features/calendario/model/horario_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/services/calendario_service.dart';
import 'package:app_mutxamel_cf/features/calendario/widgets/horario_form_dialog.dart';
import 'package:app_mutxamel_cf/features/calendario/widgets/selector_horas.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

const _mensajeEs =
    'Los entrenamientos del horario semanal son entre las 15:00 y las 23:00.';

class _Servicio extends CalendarioService {
  final enviados = <Map<String, dynamic>>[];

  @override
  Future<HorarioEntrenamientoModel> crearHorario({
    required int equipoId,
    required int diaSemana,
    required String hora,
    String? horaFin,
    String? lugar,
    String? observaciones,
  String? zona,
  }) async {
    enviados.add({'hora': hora, 'horaFin': horaFin});

    return HorarioEntrenamientoModel(
      id: 1,
      equipoId: equipoId,
      equipo: 'A',
      diaSemana: diaSemana,
      hora: hora,
      horaFin: horaFin,
      activo: true,
    );
  }
}

Widget _app(Widget home, {Locale locale = const Locale('es')}) => MaterialApp(
  locale: locale,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

HorarioEntrenamientoModel _existente(String hora, String? fin) =>
    HorarioEntrenamientoModel(
      id: 7,
      equipoId: 10,
      equipo: 'Alevín A',
      diaSemana: 2,
      hora: hora,
      horaFin: fin,
      activo: true,
    );

Future<void> _abrir(
  WidgetTester tester,
  _Servicio servicio, {
  HorarioEntrenamientoModel? existente,
}) async {
  tester.view.physicalSize = const Size(800, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    _app(
      Builder(
        builder: (context) => TextButton(
          onPressed: () => showDialog<ResultadoHorarioForm>(
            context: context,
            builder: (_) => HorarioFormDialog(
              calendarioService: servicio,
              equipoId: 10,
              horarioExistente: existente,
            ),
          ),
          child: const Text('abrir'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('abrir'));
  await tester.pumpAndSettle();
}

bool _guardarHabilitado(WidgetTester tester) => tester
    .widget<FilledButton>(find.byKey(const ValueKey('guardar-horario')))
    .enabled;

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
  });

  group('la franja del horario semanal (15:00–23:00)', () {
    test(
      'finPropuesto: +90 min, recortado a las 23:00 y ninguno desde las 22:59',
      () {
        const t = TimeOfDay(hour: 17, minute: 0);

        expect(
          finPropuesto(t, franjaSemanal: true),
          const TimeOfDay(hour: 18, minute: 30),
        );
        expect(
          finPropuesto(
            const TimeOfDay(hour: 22, minute: 0),
            franjaSemanal: true,
          ),
          const TimeOfDay(hour: 23, minute: 0),
        );
        expect(
          finPropuesto(
            const TimeOfDay(hour: 21, minute: 30),
            franjaSemanal: true,
          ),
          const TimeOfDay(hour: 23, minute: 0),
        );
        expect(
          finPropuesto(
            const TimeOfDay(hour: 22, minute: 59),
            franjaSemanal: true,
          ),
          isNull,
        );
        // Sin franja (sesiones sueltas) se propone igual que antes
        expect(
          finPropuesto(const TimeOfDay(hour: 22, minute: 0)),
          const TimeOfDay(hour: 23, minute: 30),
        );
      },
    );

    testWidgets('errorFranjaHorario: mismo criterio que el servidor', (
      tester,
    ) async {
      late AppLocalizations t;

      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) {
              t = AppLocalizations.of(context);
              return const SizedBox();
            },
          ),
        ),
      );

      String? e(int h, int m, [TimeOfDay? fin]) =>
          errorFranjaHorario(t, TimeOfDay(hour: h, minute: m), fin);

      expect(e(14, 59), _mensajeEs);
      expect(e(15, 0), isNull);
      expect(e(22, 30), isNull);
      expect(e(22, 59), isNull);
      expect(e(23, 0), _mensajeEs);
      expect(e(21, 30, const TimeOfDay(hour: 23, minute: 0)), isNull);
      expect(e(21, 30, const TimeOfDay(hour: 23, minute: 15)), _mensajeEs);
    });

    testWidgets('inicio 14:30: error y Guardar deshabilitado', (tester) async {
      final servicio = _Servicio();

      await _abrir(tester, servicio, existente: _existente('14:30', null));

      expect(find.text(_mensajeEs), findsOneWidget);
      expect(_guardarHabilitado(tester), isFalse);

      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados, isEmpty);
    });

    testWidgets('fin 23:15: error y Guardar deshabilitado', (tester) async {
      final servicio = _Servicio();

      await _abrir(tester, servicio, existente: _existente('21:30', '23:15'));

      expect(find.text(_mensajeEs), findsOneWidget);
      expect(_guardarHabilitado(tester), isFalse);
    });

    testWidgets('dentro de la franja (15:00 a 23:00) se puede guardar', (
      tester,
    ) async {
      final servicio = _Servicio();

      await _abrir(tester, servicio, existente: _existente('20:00', '23:00'));

      expect(find.text(_mensajeEs), findsNothing);
      expect(_guardarHabilitado(tester), isTrue);
    });

    testWidgets(
      'al elegir inicio 22:00 con la fin vacía propone las 23:00, no las 23:30',
      (tester) async {
        final servicio = _Servicio();

        await _abrir(tester, servicio);

        await tester.tap(find.byKey(const ValueKey('campo-hora')));
        await tester.pumpAndSettle();

        // El selector abre en la hora actual del formulario (18:00): se cambia al modo de teclado y se escribe 22:00
        await tester.tap(find.byIcon(Icons.keyboard_outlined));
        await tester.pumpAndSettle();

        // El 0 es el campo del lugar del formulario; el 1 y el 2, la hora y los minutos del selector
        final campos = find.byType(TextField);
        await tester.enterText(campos.at(1), '22');
        await tester.enterText(campos.at(2), '00');
        await tester.pumpAndSettle();

        await tester.tap(
          find.byWidgetPredicate(
            (w) => w is Text && (w.data ?? '').toLowerCase() == 'aceptar',
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('22:00'), findsOneWidget);
        expect(find.textContaining('23:00'), findsOneWidget);
        expect(find.textContaining('23:30'), findsNothing);
        expect(find.text(_mensajeEs), findsNothing);
      },
    );
  });

  group('las sesiones no tienen la franja', () {
    Future<void> pintar(
      WidgetTester tester, {
      required bool franjaSemanal,
    }) async {
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: SelectorHoras(
              horaInicial: const TimeOfDay(hour: 10, minute: 0),
              horaFinInicial: const TimeOfDay(hour: 11, minute: 30),
              etiquetaHora: 'Hora',
              onChanged: (_, _) {},
              franjaSemanal: franjaSemanal,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('una sesión suelta a las 10:00 es válida', (tester) async {
      await pintar(tester, franjaSemanal: false);

      expect(find.byKey(const ValueKey('error-franja-horario')), findsNothing);
      expect(find.byKey(const ValueKey('error-hora-fin')), findsNothing);
      expect(find.text(_mensajeEs), findsNothing);
    });

    testWidgets(
      'el mismo selector con la franja del horario semanal sí da error',
      (tester) async {
        await pintar(tester, franjaSemanal: true);

        expect(find.text(_mensajeEs), findsOneWidget);
      },
    );

    testWidgets('en catalán y en inglés', (tester) async {
      for (final (locale, texto) in [
        (
          const Locale('ca'),
          "Els entrenaments de l'horari setmanal són entre les 15:00 i les 23:00.",
        ),
        (
          const Locale('en'),
          'Weekly schedule training sessions must be between 15:00 and 23:00.',
        ),
      ]) {
        await tester.pumpWidget(
          _app(
            Scaffold(
              body: SelectorHoras(
                horaInicial: const TimeOfDay(hour: 10, minute: 0),
                etiquetaHora: 'Hora',
                onChanged: (_, _) {},
                franjaSemanal: true,
              ),
            ),
            locale: locale,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text(texto), findsOneWidget);
      }
    });
  });
}
