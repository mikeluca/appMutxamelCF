import 'package:app_mutxamel_cf/features/calendario/model/horario_club_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/horario_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/services/calendario_service.dart';
import 'package:app_mutxamel_cf/features/coordinacion/pages/horarios_club_page.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

HorarioClubModel _h(
  int id,
  int equipoId,
  String equipo,
  String categoria,
  int orden,
  int dia,
  String hora, {
  String? fin,
  String? lugar,
  String? observaciones,
  bool activo = true,
}) => HorarioClubModel(
  id: id,
  equipoId: equipoId,
  equipoNombre: equipo,
  categoria: categoria,
  ordenEquipo: orden,
  diaSemana: dia,
  hora: hora,
  horaFin: fin,
  lugar: lugar,
  observaciones: observaciones,
  activo: activo,
);

class _Servicio extends CalendarioService {
  _Servicio(this.cuadrante);

  CuadranteClubModel cuadrante;
  Object? error;
  int llamadas = 0;
  final List<Map<String, Object?>> creados = [];

  @override
  Future<CuadranteClubModel> obtenerCuadranteClub({int? temporadaId}) async {
    llamadas++;
    if (error != null) throw error!;

    return cuadrante;
  }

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
    creados.add({
      'equipoId': equipoId,
      'dia': diaSemana,
      'hora': hora,
      'horaFin': horaFin,
    });

    return HorarioEntrenamientoModel(
      id: 99,
      equipoId: equipoId,
      equipo: '',
      diaSemana: diaSemana,
      hora: hora,
      horaFin: horaFin,
      activo: true,
    );
  }
}

Future<void> _pintar(WidgetTester tester, _Servicio servicio) async {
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
      home: HorariosClubPage(servicio: servicio),
    ),
  );
  await tester.pumpAndSettle();
}

CuadranteClubModel _datos({bool sabado = false}) => CuadranteClubModel(
  horarios: [
    // El lunes: el Infantil (orden 3) antes de las 18:00 y dos a las 18:00 en orden de club
    _h(
      1,
      30,
      'Infantil A',
      'Infantil',
      3,
      1,
      '17:00',
      fin: '18:30',
      lugar: 'Els Oms',
    ),
    _h(
      2,
      20,
      'Alevín B',
      'Alevín',
      2,
      1,
      '18:00',
      fin: '19:30',
      lugar: 'Hogar',
    ),
    _h(3, 10, 'Alevín A', 'Alevín', 1, 1, '18:00', lugar: 'Els Oms'),
    _h(4, 10, 'Alevín A', 'Alevín', 1, 3, '18:00', fin: '19:30'),
    _h(5, 30, 'Infantil A', 'Infantil', 3, 1, '20:00', activo: false),
    if (sabado) _h(6, 10, 'Alevín A', 'Alevín', 1, 6, '10:00', fin: '11:30'),
  ],
  equiposSinHorario: const [
    EquipoSinHorarioModel(id: 40, nombre: 'Benjamín A', categoria: 'Benjamín'),
  ],
  lugares: const ['Els Oms', 'Hogar'],
);

void main() {
  testWidgets('chips L M X J V; S y D solo si hay horarios ese día', (
    tester,
  ) async {
    await _pintar(tester, _Servicio(_datos()));

    for (final d in [1, 2, 3, 4, 5]) {
      expect(find.byKey(ValueKey('dia-$d')), findsOneWidget);
    }
    expect(find.byKey(const ValueKey('dia-6')), findsNothing);
    expect(find.byKey(const ValueKey('dia-7')), findsNothing);
  });

  testWidgets('con horarios en sábado sale el chip S, y D sigue sin salir', (
    tester,
  ) async {
    await _pintar(tester, _Servicio(_datos(sabado: true)));

    expect(find.byKey(const ValueKey('dia-6')), findsOneWidget);
    expect(find.byKey(const ValueKey('dia-7')), findsNothing);
  });

  testWidgets(
    'la lista del día va por hora y, a igual hora, por orden del club',
    (tester) async {
      await _pintar(tester, _Servicio(_datos()));
      await tester.tap(find.byKey(const ValueKey('dia-1')));
      await tester.pumpAndSettle();

      final y = {
        for (final id in [1, 2, 3])
          id: tester.getTopLeft(find.byKey(ValueKey('horario-$id'))).dy,
      };

      expect(y[1]!, lessThan(y[3]!)); // 17:00 antes que 18:00
      expect(
        y[3]!,
        lessThan(y[2]!),
      ); // Alevín A (orden 1) antes que Alevín B (2)

      // Franja con y sin hora de fin
      expect(find.text('18:00–19:30'), findsOneWidget);
      expect(find.text('18:00'), findsOneWidget);
      expect(find.text('Hogar'), findsOneWidget);
    },
  );

  testWidgets(
    'los inactivos salen ocultos y el interruptor los muestra en gris con «Inactivo»',
    (tester) async {
      await _pintar(tester, _Servicio(_datos()));
      await tester.tap(find.byKey(const ValueKey('dia-1')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('horario-5')), findsNothing);
      expect(find.text('Inactivo'), findsNothing);

      await tester.tap(find.byKey(const ValueKey('ver-inactivos')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('horario-5')), findsOneWidget);
      expect(find.text('Inactivo'), findsOneWidget);
    },
  );

  testWidgets('el filtro de categoría deja solo sus equipos', (tester) async {
    await _pintar(tester, _Servicio(_datos()));
    await tester.tap(find.byKey(const ValueKey('dia-1')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('filtro-categoria')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Infantil').last);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('horario-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('horario-2')), findsNothing);
    expect(find.byKey(const ValueKey('horario-3')), findsNothing);
  });

  testWidgets(
    '«Equipos sin horario» abre el formulario con ese equipo y el día puesto',
    (tester) async {
      final servicio = _Servicio(_datos());

      await _pintar(tester, servicio);
      await tester.tap(find.byKey(const ValueKey('dia-3')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('sin-horario-40')));
      await tester.pumpAndSettle();

      expect(find.text('Benjamín A'), findsWidgets);

      await tester.tap(find.byKey(const ValueKey('guardar-horario')));
      await tester.pumpAndSettle();

      expect(servicio.creados.single['equipoId'], 40);
      expect(servicio.creados.single['dia'], 3);
      // Recarga y SnackBar
      expect(servicio.llamadas, 2);
      expect(
        find.text(
          'Horario guardado. El equipo recibirá el aviso en unos minutos.',
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'tocar una fila abre el formulario con el equipo en solo lectura y Borrar',
    (tester) async {
      await _pintar(tester, _Servicio(_datos()));
      await tester.tap(find.byKey(const ValueKey('dia-3')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('horario-4')));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('campo-equipo-solo-lectura')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('borrar-horario')), findsOneWidget);
    },
  );

  testWidgets('sin horarios en la temporada: el mensaje de vacío', (
    tester,
  ) async {
    await _pintar(tester, _Servicio(const CuadranteClubModel()));

    expect(
      find.text('Todavía no hay horarios en esta temporada'),
      findsOneWidget,
    );
  });

  testWidgets('un error del servidor se ve con Reintentar', (tester) async {
    final servicio = _Servicio(const CuadranteClubModel())
      ..error = Exception('x');

    await _pintar(tester, servicio);

    expect(find.byKey(const ValueKey('error-horarios')), findsOneWidget);

    servicio.error = null;
    servicio.cuadrante = _datos();
    await tester.tap(find.byKey(const ValueKey('reintentar-horarios')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('error-horarios')), findsNothing);
  });
}
