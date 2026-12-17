import 'package:app_mutxamel_cf/features/auth/models/perfil_app.dart';
import 'package:app_mutxamel_cf/features/calendario/model/calendario_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/horario_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/lugares_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/sesion_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/temporada_model.dart';
import 'package:app_mutxamel_cf/features/calendario/pages/calendario_gestion_page.dart';
import 'package:app_mutxamel_cf/features/calendario/services/calendario_service.dart';
import 'package:app_mutxamel_cf/features/calendario/widgets/horario_form_dialog.dart';
import 'package:app_mutxamel_cf/features/calendario/widgets/selector_horas.dart';
import 'package:app_mutxamel_cf/features/calendario/widgets/selector_lugar_entrenamiento.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

const _fut = 'Polideportivo Mutxamel "Els Oms" Fútbol';
const _futSala = 'Polideportivo Mutxamel "Els Oms" Fútbol Sala';
const _hogar = 'Hogar Provincial de Alicante';

class _Servicio extends CalendarioService {
  _Servicio({this.sinRed = false, this.sesiones = const []});

  /// Como sin conexión: el desplegable usa los tres de siempre.
  final bool sinRed;
  final List<SesionEntrenamientoModel> sesiones;
  final List<Map<String, Object?>> enviados = [];

  @override
  Future<LugaresEntrenamientoModel> obtenerLugaresEntrenamiento() async =>
      LugaresEntrenamientoModel.porDefecto;

  @override
  Future<TemporadaModel?> obtenerTemporadaActiva() async => null;

  @override
  Future<List<HorarioEntrenamientoModel>> obtenerHorarios(int equipoId) async =>
      const [];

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
    enviados.add({
      'lugar': lugar,
      'observaciones': observaciones,
      'zona': zona,
    });

    return HorarioEntrenamientoModel(
      id: 1,
      equipoId: equipoId,
      equipo: 'A',
      diaSemana: diaSemana,
      hora: hora,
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
    enviados.add({
      'lugar': lugar,
      'observaciones': observaciones,
      'zona': zona,
    });

    return HorarioEntrenamientoModel(
      id: horarioId,
      equipoId: 10,
      equipo: 'A',
      diaSemana: diaSemana,
      hora: hora,
      activo: activo,
    );
  }

  @override
  Future<SesionEntrenamientoModel> crearSesion({
    required int equipoId,
    required DateTime fecha,
    String? hora,
    String? horaFin,
    String? lugar,
    String? observaciones,
  }) async {
    enviados.add({'lugar': lugar, 'observaciones': observaciones});

    return SesionEntrenamientoModel(
      id: 99,
      equipoId: equipoId,
      equipo: 'A',
      fecha: fecha,
      estado: 'PROGRAMADA',
    );
  }

  @override
  Future<SesionEntrenamientoModel> actualizarSesion({
    required int sesionId,
    String? hora,
    String? horaFin,
    String? lugar,
    String? observaciones,
  }) async {
    enviados.add({'lugar': lugar, 'observaciones': observaciones});

    return sesiones.first;
  }
}

Widget _app(Widget home, {String idioma = 'es'}) => MaterialApp(
  locale: Locale(idioma),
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
  String idioma = 'es',
  Size tamano = const Size(800, 3200),
}) async {
  tester.view.physicalSize = tamano;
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
              lugares: const ['Campo de Busot'],
            ),
          ),
          child: const Text('abrir'),
        ),
      ),
      idioma: idioma,
    ),
  );
  await tester.tap(find.text('abrir'));
  await tester.pumpAndSettle();
}

Future<void> _elegirLugar(WidgetTester tester, String texto) async {
  await tester.tap(find.byKey(const ValueKey('selector-lugar')));
  await tester.pumpAndSettle();
  await tester.tap(find.text(texto).last);
  await tester.pumpAndSettle();
}

HorarioEntrenamientoModel _existente({
  String? lugar,
  String? observaciones,
  String? zona,
}) => HorarioEntrenamientoModel(
  id: 7,
  equipoId: 10,
  equipo: 'Alevín A',
  diaSemana: 2,
  hora: '18:00',
  lugar: lugar,
  observaciones: observaciones,
  zona: zona,
  activo: true,
);

class _ServicioConHorario extends _Servicio {
  _ServicioConHorario(this.horario);

  final HorarioEntrenamientoModel horario;

  @override
  Future<List<HorarioEntrenamientoModel>> obtenerHorarios(int equipoId) async =>
      [horario];
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
    await initializeDateFormatting('en');
  });

  group('horas en 24 h', () {
    testWidgets('el selector se abre en 24 h aunque el idioma sea el inglés', (
      tester,
    ) async {
      await _abrirFormulario(tester, _Servicio(), idioma: 'en');

      await tester.tap(find.byKey(const ValueKey('campo-hora')));
      await tester.pumpAndSettle();

      expect(find.text('AM'), findsNothing);
      expect(find.text('PM'), findsNothing);
      // El selector en 24 h enseña la hora 18, no 6 PM
      expect(find.text('18'), findsWidgets);
    });

    testWidgets('el campo de hora se ve siempre como HH:mm', (tester) async {
      await _abrirFormulario(tester, _Servicio(), idioma: 'en');

      expect(find.text('18:00'), findsOneWidget);
      expect(find.textContaining('PM'), findsNothing);
    });

    test('horaATexto da siempre dos cifras y 24 h', () {
      expect(horaATexto(const TimeOfDay(hour: 9, minute: 5)), '09:05');
      expect(horaATexto(const TimeOfDay(hour: 21, minute: 30)), '21:30');
    });
  });

  group('el desplegable del lugar', () {
    testWidgets('tiene Sin lugar, las tres opciones en orden y Otro…', (
      tester,
    ) async {
      await _abrirFormulario(tester, _Servicio());

      await tester.tap(find.byKey(const ValueKey('selector-lugar')));
      await tester.pumpAndSettle();

      final textos = ['Sin lugar', _fut, _futSala, _hogar, 'Otro…'];
      final ys = [
        for (final t in textos) tester.getTopLeft(find.text(t).last).dy,
      ];

      expect([...ys]..sort(), ys);
    });

    testWidgets('elegir una opción envía su texto exacto', (tester) async {
      final servicio = _Servicio();

      await _abrirFormulario(tester, servicio);
      await _elegirLugar(tester, _hogar);
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['lugar'], _hogar);
    });

    testWidgets('Otro… saca el campo de texto y envía lo escrito', (
      tester,
    ) async {
      final servicio = _Servicio();

      await _abrirFormulario(tester, servicio);

      expect(find.byKey(const ValueKey('campo-lugar')), findsNothing);

      await _elegirLugar(tester, 'Otro…');

      expect(find.byKey(const ValueKey('campo-lugar')), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('campo-lugar')),
        '  Campo de Busot ',
      );
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['lugar'], 'Campo de Busot');
    });

    testWidgets('un lugar antiguo se abre como Otro… con su texto', (
      tester,
    ) async {
      final servicio = _Servicio();

      await _abrirFormulario(
        tester,
        servicio,
        existente: _existente(lugar: 'Campo Municipal'),
      );

      expect(find.text('Otro…'), findsWidgets);
      expect(find.text('Campo Municipal'), findsOneWidget);

      // Sin tocarlo, se vuelve a enviar tal cual (no se pierde el dato)
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['lugar'], 'Campo Municipal');
    });

    testWidgets('un lugar predefinido guardado sale seleccionado', (
      tester,
    ) async {
      await _abrirFormulario(
        tester,
        _Servicio(),
        existente: _existente(lugar: _futSala),
      );

      expect(find.text(_futSala), findsOneWidget);
      expect(find.byKey(const ValueKey('campo-lugar')), findsNothing);
    });

    testWidgets('sin red salen las tres opciones de siempre', (tester) async {
      await _abrirFormulario(tester, _Servicio(sinRed: true));
      await tester.tap(find.byKey(const ValueKey('selector-lugar')));
      await tester.pumpAndSettle();

      expect(find.text(_fut), findsWidgets);
      expect(find.text(_futSala), findsWidgets);
      expect(find.text(_hogar), findsWidgets);
    });

    testWidgets('Sin lugar envía null', (tester) async {
      final servicio = _Servicio();

      await _abrirFormulario(
        tester,
        servicio,
        existente: _existente(lugar: _hogar),
      );
      await _elegirLugar(tester, 'Sin lugar');
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['lugar'], isNull);
    });

    testWidgets('no desborda con el lugar más largo en un ancho de 190 px', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: 190,
                child: SelectorLugarEntrenamiento(
                  calendarioService: _Servicio(),
                  lugarInicial: _futSala,
                  onChanged: (_) {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('selector-lugar')));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });

  group('observaciones', () {
    testWidgets('el horario las envía recortadas y vacías van como null', (
      tester,
    ) async {
      final servicio = _Servicio();

      await _abrirFormulario(tester, servicio);
      await tester.enterText(
        find.byKey(const ValueKey('campo-observaciones')),
        '  Traer petos ',
      );
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['observaciones'], 'Traer petos');

      final otro = _Servicio();

      await _abrirFormulario(
        tester,
        otro,
        existente: _existente(observaciones: 'Antiguas'),
      );
      await tester.enterText(
        find.byKey(const ValueKey('campo-observaciones')),
        '   ',
      );
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      // Explícito null: en el servidor las borra
      expect(otro.enviados.single.containsKey('observaciones'), isTrue);
      expect(otro.enviados.single['observaciones'], isNull);
    });

    testWidgets('el horario las enseña al editar y avisa del texto de ayuda', (
      tester,
    ) async {
      await _abrirFormulario(
        tester,
        _Servicio(),
        existente: _existente(observaciones: 'Llevar agua'),
      );

      expect(find.text('Llevar agua'), findsOneWidget);
      expect(
        find.text(
          'Se copia a todos los entrenamientos de este horario. Solo lo ve el cuerpo técnico.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('el campo no deja pasar de 500 caracteres', (tester) async {
      await _abrirFormulario(tester, _Servicio());
      await tester.enterText(
        find.byKey(const ValueKey('campo-observaciones')),
        'x' * 600,
      );
      await tester.pump();

      final campo = tester.widget<TextField>(
        find.byKey(const ValueKey('campo-observaciones')),
      );

      expect(campo.controller!.text.length, 500);
      expect(find.text('500/500'), findsOneWidget);
    });

    testWidgets('el texto 📝 sale si hay observaciones y nada si no', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(const ObservacionesEntrenamientoTexto('Traer balones')),
      );

      expect(find.text('📝 Traer balones'), findsOneWidget);

      await tester.pumpWidget(
        _app(const ObservacionesEntrenamientoTexto(null)),
      );

      expect(find.textContaining('📝'), findsNothing);
    });

    test('los modelos leen observaciones y sin ellas son null', () {
      final h = HorarioEntrenamientoModel.fromJson({
        'id': 1,
        'equipoId': 2,
        'diaSemana': 3,
        'hora': '18:00',
        'observaciones': 'Algo',
      });
      final s = SesionEntrenamientoModel.fromJson({
        'id': 1,
        'equipoId': 2,
        'fecha': '2026-10-27',
        'estado': 'PROGRAMADA',
      });

      expect(h.observaciones, 'Algo');
      expect(s.observaciones, isNull);
    });
  });

  group('la zona del campo', () {
    testWidgets('solo sale con el lugar Els Oms Fútbol', (tester) async {
      await _abrirFormulario(tester, _Servicio());

      expect(find.byKey(const ValueKey('campo-zona')), findsNothing);

      await _elegirLugar(tester, _futSala);
      expect(find.byKey(const ValueKey('campo-zona')), findsNothing);

      await _elegirLugar(tester, _fut);
      expect(find.byKey(const ValueKey('campo-zona')), findsOneWidget);

      await _elegirLugar(tester, _hogar);
      expect(find.byKey(const ValueKey('campo-zona')), findsNothing);
    });

    testWidgets('tiene Sin zona, Campo entero, Mitad 1 y Mitad 2 y se envía', (
      tester,
    ) async {
      final servicio = _Servicio();

      await _abrirFormulario(tester, servicio);
      await _elegirLugar(tester, _fut);
      await tester.tap(find.byKey(const ValueKey('campo-zona')));
      await tester.pumpAndSettle();

      expect(find.text('Sin zona'), findsWidgets);
      expect(find.text('Campo entero'), findsWidgets);
      expect(find.text('Mitad 1'), findsWidgets);
      expect(find.text('Mitad 2'), findsWidgets);

      await tester.tap(find.text('Mitad 2').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['lugar'], _fut);
      expect(servicio.enviados.single['zona'], 'MITAD_2');
    });

    testWidgets('si se oculta (otro lugar) se envía null', (tester) async {
      final servicio = _Servicio();

      await _abrirFormulario(
        tester,
        servicio,
        existente: _existente(lugar: _fut, zona: 'MITAD_1'),
      );

      expect(find.text('Mitad 1'), findsWidgets);

      await _elegirLugar(tester, _hogar);
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['zona'], isNull);
    });

    testWidgets('al editar sin tocarla se vuelve a enviar tal cual', (
      tester,
    ) async {
      final servicio = _Servicio();

      await _abrirFormulario(
        tester,
        servicio,
        existente: _existente(lugar: _fut, zona: 'CAMPO_ENTERO'),
      );
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['zona'], 'CAMPO_ENTERO');
    });

    testWidgets('sin zona elegida se envía null', (tester) async {
      final servicio = _Servicio();

      await _abrirFormulario(tester, servicio);
      await _elegirLugar(tester, _fut);
      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single['zona'], isNull);
    });

    test('el modelo lee la zona y los lugares con zonas del servidor', () {
      final h = HorarioEntrenamientoModel.fromJson({
        'id': 1,
        'equipoId': 2,
        'diaSemana': 3,
        'hora': '18:00',
        'zona': 'MITAD_1',
      });
      final lugares = LugaresEntrenamientoModel.fromJson({
        'predefinidos': [_fut, _futSala, _hogar],
        'conZonas': [_fut],
        'zonas': [
          {'codigo': 'CAMPO_ENTERO', 'nombre': 'Campo entero'},
        ],
      });

      expect(h.zona, 'MITAD_1');
      expect(lugares.tieneZonas(_fut), isTrue);
      expect(lugares.tieneZonas(_hogar), isFalse);
      expect(lugares.zonas, ['CAMPO_ENTERO']);
      // Un servidor antiguo no manda las zonas
      expect(
        LugaresEntrenamientoModel.fromJson({
          'predefinidos': [_fut],
        }).tieneZonas(_fut),
        isTrue,
      );
    });

    testWidgets('Gestión del calendario enseña lugar · zona', (tester) async {
      final servicio = _ServicioConHorario(
        _existente(lugar: _fut, zona: 'MITAD_1'),
      );

      tester.view.physicalSize = const Size(800, 3200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          CalendarioGestionPage(
            equipo: PerfilEquipo(id: 10, nombre: 'Alevín A'),
            calendarioService: servicio,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('$_fut · Mitad 1'), findsOneWidget);
    });
  });

  group('en Gestión del calendario', () {
    Future<void> pintar(WidgetTester tester, _Servicio servicio) async {
      tester.view.physicalSize = const Size(800, 3200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          CalendarioGestionPage(
            equipo: PerfilEquipo(id: 10, nombre: 'Alevín A'),
            calendarioService: servicio,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('el entrenamiento suelto envía lugar y observaciones', (
      tester,
    ) async {
      final servicio = _Servicio();

      await pintar(tester, servicio);
      await tester.ensureVisible(
        find.byKey(const ValueKey('boton-sesion-suelta')),
      );
      await tester.tap(find.byKey(const ValueKey('boton-sesion-suelta')));
      await tester.pumpAndSettle();

      await _elegirLugar(tester, _futSala);
      await tester.enterText(
        find.byKey(const ValueKey('campo-observaciones')),
        'Solo porteros',
      );
      await tester.tap(find.byKey(const ValueKey('guardar-sesion-suelta')));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single, {
        'lugar': _futSala,
        'observaciones': 'Solo porteros',
      });
    });

    testWidgets(
      'el calendario enseña las observaciones de una sesión si llegan',
      (tester) async {
        final hoy = DateTime.now();
        final servicio = _Servicio(
          sesiones: [
            SesionEntrenamientoModel(
              id: 5,
              equipoId: 10,
              equipo: 'Alevín A',
              fecha: DateTime(hoy.year, hoy.month, hoy.day),
              hora: '18:00',
              lugar: _hogar,
              observaciones: 'Solo cuerpo técnico',
              estado: 'PROGRAMADA',
            ),
          ],
        );

        await pintar(tester, servicio);

        expect(find.text('📝 Solo cuerpo técnico'), findsOneWidget);
      },
    );

    testWidgets('editar una sesión muestra y envía lugar y observaciones', (
      tester,
    ) async {
      final hoy = DateTime.now();
      final servicio = _Servicio(
        sesiones: [
          SesionEntrenamientoModel(
            id: 5,
            equipoId: 10,
            equipo: 'Alevín A',
            fecha: DateTime(hoy.year, hoy.month, hoy.day),
            hora: '18:00',
            lugar: 'Campo Municipal',
            observaciones: 'Antiguas',
            estado: 'PROGRAMADA',
          ),
        ],
      );

      await pintar(tester, servicio);
      await tester.tap(find.byIcon(Icons.edit_outlined).last);
      await tester.pumpAndSettle();

      // Un lugar que no es de la lista abre como Otro… con su texto
      expect(find.text('Campo Municipal'), findsWidgets);
      expect(find.byKey(const ValueKey('campo-lugar')), findsOneWidget);

      await _elegirLugar(tester, _fut);
      await tester.enterText(
        find.byKey(const ValueKey('campo-observaciones')),
        'Nuevas',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      expect(servicio.enviados.single, {
        'lugar': _fut,
        'observaciones': 'Nuevas',
      });
    });

    testWidgets('si el servidor no las manda no sale nada', (tester) async {
      final hoy = DateTime.now();
      final servicio = _Servicio(
        sesiones: [
          SesionEntrenamientoModel(
            id: 5,
            equipoId: 10,
            equipo: 'Alevín A',
            fecha: DateTime(hoy.year, hoy.month, hoy.day),
            hora: '18:00',
            estado: 'PROGRAMADA',
          ),
        ],
      );

      await pintar(tester, servicio);

      expect(find.textContaining('📝'), findsNothing);
    });
  });
}
