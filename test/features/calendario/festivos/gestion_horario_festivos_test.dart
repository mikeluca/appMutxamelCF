import 'package:app_mutxamel_cf/core/network/api_client.dart';
import 'package:app_mutxamel_cf/features/auth/models/perfil_app.dart';
import 'package:app_mutxamel_cf/features/calendario/model/calendario_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/festivo_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/horario_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/sesion_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/temporada_model.dart';
import 'package:app_mutxamel_cf/features/calendario/pages/calendario_gestion_page.dart';
import 'package:app_mutxamel_cf/features/calendario/services/calendario_service.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

class _ServicioFalso extends CalendarioService {
  _ServicioFalso({
    required this.puedeGestionarHorario,
    this.festivos = const [],
  });

  final bool puedeGestionarHorario;
  final List<FestivoModel> festivos;

  final List<({DateTime fecha, String? hora, String? lugar})> creadas = [];
  Object? errorAlCrear;

  @override
  Future<TemporadaModel?> obtenerTemporadaActiva() async => null;

  @override
  Future<List<HorarioEntrenamientoModel>> obtenerHorarios(int equipoId) async =>
      const [
        HorarioEntrenamientoModel(
          id: 1,
          equipoId: 10,
          equipo: 'Alevín A',
          diaSemana: 2,
          hora: '18:00',
          lugar: 'Campo Municipal',
          activo: true,
        ),
      ];

  @override
  Future<CalendarioModel> obtenerCalendario({
    required int equipoId,
    required DateTime desde,
    required DateTime hasta,
    int? jugadorId,
  }) async => CalendarioModel(
    sesiones: const [],
    partidos: const [],
    festivos: festivos,
    puedeGestionarHorario: puedeGestionarHorario,
  );

  @override
  Future<SesionEntrenamientoModel> crearSesion({
    required int equipoId,
    required DateTime fecha,
    String? hora,
    String? horaFin,
    String? lugar,
    String? observaciones,
  }) async {
    if (errorAlCrear != null) throw errorAlCrear!;

    creadas.add((fecha: fecha, hora: hora, lugar: lugar));

    return SesionEntrenamientoModel(
      id: 99,
      equipoId: equipoId,
      equipo: 'Alevín A',
      fecha: fecha,
      estado: 'PROGRAMADA',
    );
  }
}

Future<void> _pintar(WidgetTester tester, _ServicioFalso servicio) async {
  tester.view.physicalSize = const Size(800, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('es'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: CalendarioGestionPage(
        equipo: PerfilEquipo(id: 10, nombre: 'Alevín A'),
        calendarioService: servicio,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

DateTime _hoy() {
  final n = DateTime.now();

  return DateTime(n.year, n.month, n.day);
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
  });

  testWidgets(
    'la barra de la pantalla dice "Gestión del calendario" y cabe en 360 px',
    (tester) async {
      await _pintar(tester, _ServicioFalso(puedeGestionarHorario: false));

      expect(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.text('Gestión del calendario'),
        ),
        findsOneWidget,
      );

      // En una pantalla estrecha el título se recorta con puntos suspensivos, sin desbordar.
      tester.view.physicalSize = const Size(360, 3200);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    },
  );

  group('el horario semanal', () {
    testWidgets(
      'un entrenador lo ve en solo lectura, con el texto de coordinación',
      (tester) async {
        await _pintar(tester, _ServicioFalso(puedeGestionarHorario: false));

        // Se ve el horario...
        expect(find.textContaining('18:00'), findsWidgets);
        expect(find.text('Campo Municipal'), findsOneWidget);
        // ...sin botones de añadir, editar ni borrar
        expect(
          find.byKey(const ValueKey('boton-anadir-horario')),
          findsNothing,
        );
        expect(find.byIcon(Icons.edit_outlined), findsNothing);
        expect(find.byIcon(Icons.block), findsNothing);
        expect(
          find.text(
            'El horario semanal lo gestiona la coordinación. Puedes cancelar un entrenamiento o crear uno suelto.',
          ),
          findsOneWidget,
        );
        // Y siguen las acciones de entrenamientos sueltos
        expect(
          find.byKey(const ValueKey('boton-sesion-suelta')),
          findsOneWidget,
        );
      },
    );

    testWidgets('un coordinador lo edita como hasta ahora', (tester) async {
      await _pintar(tester, _ServicioFalso(puedeGestionarHorario: true));

      expect(
        find.byKey(const ValueKey('boton-anadir-horario')),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
      expect(find.byIcon(Icons.block), findsOneWidget);
      expect(
        find.byKey(const ValueKey('nota-horario-coordinacion')),
        findsNothing,
      );
    });

    testWidgets(
      'un servidor que no manda el permiso se trata como antes (se puede editar)',
      (tester) async {
        final calendario = CalendarioModel.fromJson({
          'sesiones': [],
          'partidos': [],
        });

        expect(calendario.puedeGestionarHorario, isTrue);
        expect(calendario.festivos, isEmpty);
      },
    );
  });

  group('crear un entrenamiento suelto', () {
    Future<void> abrirFormulario(WidgetTester tester) async {
      await tester.ensureVisible(
        find.byKey(const ValueKey('boton-sesion-suelta')),
      );
      await tester.tap(find.byKey(const ValueKey('boton-sesion-suelta')));
      await tester.pumpAndSettle();
    }

    testWidgets('fuera de festivo se crea sin preguntar', (tester) async {
      final servicio = _ServicioFalso(puedeGestionarHorario: false);

      await _pintar(tester, servicio);
      await abrirFormulario(tester);
      await tester.tap(find.byKey(const ValueKey('guardar-sesion-suelta')));
      await tester.pumpAndSettle();

      expect(servicio.creadas, hasLength(1));
      expect(servicio.creadas.single.fecha, _hoy());
      expect(find.textContaining('Es festivo'), findsNothing);
      expect(find.text('Entrenamiento creado.'), findsOneWidget);
    });

    testWidgets(
      'en festivo pregunta antes de enviar: "Es festivo (Navidad)…"',
      (tester) async {
        final servicio = _ServicioFalso(
          puedeGestionarHorario: false,
          festivos: [
            FestivoModel(
              nombre: 'Navidad',
              fechaInicio: _hoy().subtract(const Duration(days: 2)),
              fechaFin: _hoy().add(const Duration(days: 5)),
            ),
          ],
        );

        await _pintar(tester, servicio);
        await abrirFormulario(tester);
        await tester.tap(find.byKey(const ValueKey('guardar-sesion-suelta')));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Es festivo (Navidad). ¿Crear el entrenamiento igualmente?',
          ),
          findsOneWidget,
        );
        // Todavía no se ha enviado nada
        expect(servicio.creadas, isEmpty);

        await tester.tap(find.byKey(const ValueKey('crear-igualmente')));
        await tester.pumpAndSettle();

        expect(servicio.creadas, hasLength(1));
      },
    );

    testWidgets('si se cancela la pregunta, no se crea nada', (tester) async {
      final servicio = _ServicioFalso(
        puedeGestionarHorario: true,
        festivos: [
          FestivoModel(
            nombre: 'Navidad',
            fechaInicio: _hoy(),
            fechaFin: _hoy(),
          ),
        ],
      );

      await _pintar(tester, servicio);
      await abrirFormulario(tester);
      await tester.tap(find.byKey(const ValueKey('guardar-sesion-suelta')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancelar').last);
      await tester.pumpAndSettle();

      expect(servicio.creadas, isEmpty);
      // El formulario sigue abierto
      expect(
        find.byKey(const ValueKey('guardar-sesion-suelta')),
        findsOneWidget,
      );
    });

    testWidgets('un error del servidor se muestra tal cual, también un 403', (
      tester,
    ) async {
      final servicio = _ServicioFalso(puedeGestionarHorario: false)
        ..errorAlCrear = const ApiException(
          'No tienes permiso para gestionar este equipo',
          statusCode: 403,
        );

      await _pintar(tester, servicio);
      await abrirFormulario(tester);
      await tester.tap(find.byKey(const ValueKey('guardar-sesion-suelta')));
      await tester.pumpAndSettle();

      expect(
        find.text('No tienes permiso para gestionar este equipo'),
        findsOneWidget,
      );
    });
  });

  group('los festivos en el calendario de gestión', () {
    testWidgets(
      'el día festivo seleccionado enseña la fila "Festivo: Navidad (22/12 – 06/01)"',
      (tester) async {
        final servicio = _ServicioFalso(
          puedeGestionarHorario: true,
          festivos: [
            FestivoModel(
              nombre: 'Navidad',
              fechaInicio: _hoy(),
              fechaFin: _hoy().add(const Duration(days: 3)),
            ),
          ],
        );

        await _pintar(tester, servicio);

        final f = servicio.festivos.single;

        expect(find.byKey(const ValueKey('fila-festivo')), findsOneWidget);
        expect(find.text('Festivo: Navidad (${f.rangoTexto})'), findsOneWidget);
        expect(find.byIcon(Icons.event_available), findsWidgets);
      },
    );
  });
}
