import 'package:app_mutxamel_cf/features/auth/models/perfil_app.dart';
import 'package:app_mutxamel_cf/features/calendario/model/calendario_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/horario_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/sesion_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/temporada_model.dart';
import 'package:app_mutxamel_cf/features/calendario/pages/calendario_gestion_page.dart';
import 'package:app_mutxamel_cf/features/calendario/services/calendario_service.dart';
import 'package:app_mutxamel_cf/features/calendario/widgets/horario_form_dialog.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

class _Servicio extends CalendarioService {
  final List<Map<String, Object?>> enviados = [];
  List<HorarioEntrenamientoModel> horarios = const [];
  List<SesionEntrenamientoModel> sesiones = const [];

  @override
  Future<TemporadaModel?> obtenerTemporadaActiva() async => null;

  @override
  Future<List<HorarioEntrenamientoModel>> obtenerHorarios(int equipoId) async =>
      horarios;

  @override
  Future<CalendarioModel> obtenerCalendario({
    required int equipoId,
    required DateTime desde,
    required DateTime hasta,
    int? jugadorId,
  }) async => CalendarioModel(
    sesiones: sesiones,
    partidos: const [],
    puedeGestionarHorario: true,
  );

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
    enviados.add({'accion': 'crear', 'hora': hora, 'horaFin': horaFin});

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

  @override
  Future<HorarioEntrenamientoModel> actualizarHorario({
    required int horarioId,
    required int diaSemana,
    required String hora,
    String? horaFin,
    String? lugar,
    String? observaciones,
    String? zona,
    required bool activo,
  }) async {
    enviados.add({'accion': 'editar', 'hora': hora, 'horaFin': horaFin});

    return HorarioEntrenamientoModel(
      id: horarioId,
      equipoId: 10,
      equipo: 'A',
      diaSemana: diaSemana,
      hora: hora,
      horaFin: horaFin,
      activo: activo,
    );
  }
}

Widget _app(Widget home) => MaterialApp(
  locale: const Locale('es'),
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

Future<void> _abrirFormulario(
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

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
  });

  group('el formulario del horario', () {
    testWidgets(
      'al elegir la hora de inicio con la de fin vacía propone inicio + 90 min y la envía',
      (tester) async {
        final servicio = _Servicio();

        await _abrirFormulario(tester, servicio);

        await tester.tap(find.byKey(const ValueKey('campo-hora')));
        await tester.pumpAndSettle();
        await tester.tap(
        find.byWidgetPredicate(
          (w) => w is Text && (w.data ?? '').toLowerCase() == 'aceptar',
        ),
      );
        await tester.pumpAndSettle();

        // 18:00 + 90 min
        expect(find.textContaining('19:30'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('guardar-horario')));
        await tester.pumpAndSettle();

        expect(servicio.enviados.single, {
          'accion': 'crear',
          'hora': '18:00',
          'horaFin': '19:30',
        });
      },
    );

    testWidgets('sin hora de fin envía null', (tester) async {
      final servicio = _Servicio();

      await _abrirFormulario(tester, servicio);
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['horaFin'], isNull);
    });

    testWidgets('quitar la hora de fin al editar envía horaFin null', (
      tester,
    ) async {
      final servicio = _Servicio();

      await _abrirFormulario(
        tester,
        servicio,
        existente: _existente('18:00', '19:30'),
      );
      await tester.tap(find.byKey(const ValueKey('quitar-hora-fin')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single, {
        'accion': 'editar',
        'hora': '18:00',
        'horaFin': null,
      });
    });

    testWidgets('al editar con hora de fin la envía siempre', (tester) async {
      final servicio = _Servicio();

      await _abrirFormulario(
        tester,
        servicio,
        existente: _existente('18:00', '19:30'),
      );
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['horaFin'], '19:30');
    });

    testWidgets('la hora de fin tiene que ser posterior al inicio', (
      tester,
    ) async {
      final servicio = _Servicio();

      await _abrirFormulario(
        tester,
        servicio,
        existente: _existente('18:00', '17:30'),
      );

      expect(
        find.text('La hora de fin tiene que ser posterior a la de inicio'),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados, isEmpty);
    });

    testWidgets('no puede durar más de 3 horas (3 h exactas sí)', (
      tester,
    ) async {
      final servicio = _Servicio();

      await _abrirFormulario(
        tester,
        servicio,
        existente: _existente('18:00', '21:01'),
      );

      expect(
        find.text('El entrenamiento no puede durar más de 3 horas'),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();
      expect(servicio.enviados, isEmpty);
    });

    testWidgets('exactamente 3 horas es válido', (tester) async {
      final servicio = _Servicio();

      await _abrirFormulario(
        tester,
        servicio,
        existente: _existente('18:00', '21:00'),
      );
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['horaFin'], '21:00');
    });
  });

  group('mostrar la franja', () {
    test('el modelo: con y sin hora de fin', () {
      expect(_existente('18:00', '19:30').franja, '18:00–19:30');
      expect(_existente('18:00', null).franja, '18:00');
      expect(
        SesionEntrenamientoModel.fromJson({
          'id': 1,
          'equipoId': 1,
          'fecha': '2026-10-20',
          'hora': '18:00',
          'horaFin': '19:30',
        }).franja,
        '18:00–19:30',
      );
    });

    testWidgets('Gestión del calendario: horario semanal y sesiones', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 3200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final servicio = _Servicio()
        ..horarios = [
          _existente('18:00', '19:30'),
          const HorarioEntrenamientoModel(
            id: 8,
            equipoId: 10,
            equipo: 'Alevín A',
            diaSemana: 4,
            hora: '17:00',
            activo: true,
          ),
        ];
      final manana = DateTime.now();

      servicio.sesiones = [
        SesionEntrenamientoModel(
          id: 1,
          equipoId: 10,
          equipo: 'Alevín A',
          fecha: DateTime(manana.year, manana.month, manana.day),
          hora: '18:00',
          horaFin: '19:30',
          estado: 'PROGRAMADA',
        ),
      ];

      await tester.pumpWidget(
        _app(
          CalendarioGestionPage(
            equipo: PerfilEquipo(id: 10, nombre: 'Alevín A'),
            calendarioService: servicio,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('Martes · 18:00–19:30'), findsOneWidget);
      expect(find.text('Jueves · 17:00'), findsOneWidget);
      expect(find.textContaining('· 18:00–19:30'), findsNWidgets(2));
    });
  });
}
