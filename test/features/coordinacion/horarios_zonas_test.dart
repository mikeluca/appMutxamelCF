import 'package:app_mutxamel_cf/features/calendario/model/horario_club_model.dart';
import 'package:app_mutxamel_cf/features/calendario/model/lugares_entrenamiento_model.dart';
import 'package:app_mutxamel_cf/features/calendario/services/calendario_service.dart';
import 'package:app_mutxamel_cf/features/coordinacion/pages/horarios_club_page.dart';
import 'package:app_mutxamel_cf/features/coordinacion/widgets/horarios_dia_widgets.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _fut = 'Polideportivo Mutxamel "Els Oms" Fútbol';
const _futSala = 'Polideportivo Mutxamel "Els Oms" Fútbol Sala';
const _hogar = 'Hogar Provincial de Alicante';

HorarioClubModel _h(
  int id,
  String equipo,
  int orden,
  String hora, {
  String? fin,
  String? lugar,
  String? zona,
  String? observaciones,
  int dia = 1,
}) => HorarioClubModel(
  id: id,
  equipoId: id,
  equipoNombre: equipo,
  categoria: 'Alevín',
  ordenEquipo: orden,
  diaSemana: dia,
  hora: hora,
  horaFin: fin,
  lugar: lugar,
  zona: zona,
  observaciones: observaciones,
  activo: true,
);

class _Servicio extends CalendarioService {
  _Servicio(this.cuadrante);

  final CuadranteClubModel cuadrante;

  @override
  Future<CuadranteClubModel> obtenerCuadranteClub({int? temporadaId}) async =>
      cuadrante;

  @override
  Future<LugaresEntrenamientoModel> obtenerLugaresEntrenamiento() async =>
      LugaresEntrenamientoModel.porDefecto;
}

CuadranteClubModel _datos() => CuadranteClubModel(
  horarios: [
    _h(1, 'Equipo Otros', 7, '17:00', fin: '18:00', lugar: 'Campo X'),
    _h(2, 'Equipo Hogar', 6, '17:00', fin: '18:00', lugar: _hogar),
    _h(3, 'Equipo Sala', 5, '17:00', fin: '18:00', lugar: _futSala),
    _h(4, 'Equipo SinZona', 4, '17:00', fin: '18:00', lugar: _fut),
    _h(
      5,
      'Equipo Entero',
      3,
      '17:00',
      fin: '18:30',
      lugar: _fut,
      zona: 'CAMPO_ENTERO',
    ),
    _h(6, 'Equipo M2', 2, '18:00', fin: '19:30', lugar: _fut, zona: 'MITAD_2'),
    _h(
      7,
      'Equipo M1',
      1,
      '18:30',
      lugar: _fut,
      zona: 'MITAD_1',
      observaciones: 'Traer petos',
    ),
  ],
  lugares: const [_fut, _futSala, _hogar, 'Campo X'],
);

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
  await tester.tap(find.byKey(const ValueKey('dia-1')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'el día se agrupa por zona y lugar en el orden del panel, con sus cabeceras',
    (tester) async {
      await _pintar(tester, _Servicio(_datos()));

      final claves = [
        'grupo-mitad1',
        'grupo-mitad2',
        'grupo-campoEntero',
        'grupo-sinZona',
        'grupo-futSala',
        'grupo-hogar',
        'grupo-otros',
      ];
      final y = [
        for (final c in claves) tester.getTopLeft(find.byKey(ValueKey(c))).dy,
      ];

      expect([...y]..sort(), y);
      expect(find.text('Mitad 1'), findsOneWidget);
      expect(find.text('Mitad 2'), findsOneWidget);
      expect(find.text('Campo entero'), findsOneWidget);
      expect(find.text('Els Oms · sin zona'), findsOneWidget);
      expect(find.text('Fútbol Sala'), findsOneWidget);
      expect(find.text('Hogar Provincial'), findsOneWidget);
      expect(find.text('Otros'), findsOneWidget);
    },
  );

  testWidgets('cada fila lleva la duración y el lugar con su zona', (
    tester,
  ) async {
    await _pintar(tester, _Servicio(_datos()));

    expect(
      tester.widget<Text>(find.byKey(const ValueKey('duracion-6'))).data,
      '1 h 30',
    );
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('duracion-1'))).data,
      '1 h',
    );
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('duracion-7'))).data,
      'sin hora de fin',
    );
    expect(find.text('$_fut · Mitad 2'), findsOneWidget);
    expect(find.text('$_fut · Campo entero'), findsOneWidget);
    expect(find.text('📝 Traer petos'), findsOneWidget);
  });

  testWidgets(
    'Ver como cuadrante pinta las columnas de zona y Campo entero ocupa las dos mitades',
    (tester) async {
      await _pintar(tester, _Servicio(_datos()));

      expect(find.byKey(const ValueKey('cuadrante-dia')), findsNothing);

      await tester.tap(find.byKey(const ValueKey('ver-cuadrante')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('cuadrante-dia')), findsOneWidget);
      for (final c in [
        'columna-mitad1',
        'columna-mitad2',
        'columna-sinZona',
        'columna-futSala',
        'columna-hogar',
        'columna-otros',
      ]) {
        expect(find.byKey(ValueKey(c)), findsOneWidget, reason: c);
      }

      // Campo entero (id 5) ocupa las dos mitades: el doble que el rectángulo a todo el ancho de Mitad 2 (id 6)
      final entero = tester.getSize(find.byKey(const ValueKey('bloque-5')));
      final mitad = tester.getSize(find.byKey(const ValueKey('bloque-6')));

      expect(entero.width, closeTo(mitad.width * 2 + 2, 0.5));
      // El 6 coincide con Campo entero hasta las 18:30 (media columna) y luego va a todo el ancho: dos rectángulos
      expect(
        tester.getSize(find.byKey(const ValueKey('rect-6-0'))).width,
        closeTo(mitad.width / 2 - 1, 0.5),
      );
      // Mitad 1 a la izquierda de Mitad 2
      expect(
        tester.getTopLeft(find.byKey(const ValueKey('bloque-7'))).dx,
        lessThan(tester.getTopLeft(find.byKey(const ValueKey('bloque-6'))).dx),
      );

      // Tocar un bloque abre el formulario del horario
      await tester.tap(find.byKey(const ValueKey('bloque-6')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('guardar-horario')), findsOneWidget);
    },
  );

  testWidgets(
    'un horario con ancho cambiante sale como dos rectángulos del mismo color y un solo texto',
    (tester) async {
      await _pintar(tester, _Servicio(_datos()));
      await tester.tap(find.byKey(const ValueKey('ver-cuadrante')));
      await tester.pumpAndSettle();

      // Equipo M2 (id 6): medio ancho con Campo entero y luego todo el ancho
      Color? color(String clave) =>
          ((tester
                      .widget<Container>(
                        find.descendant(
                          of: find.byKey(ValueKey(clave)),
                          matching: find.byType(Container),
                        ),
                      )
                      .decoration)!
                  as BoxDecoration)
              .color;

      expect(find.byKey(const ValueKey('rect-6-0')), findsOneWidget);
      expect(find.byKey(const ValueKey('bloque-6')), findsOneWidget);
      expect(color('rect-6-0'), color('bloque-6'));
      expect(find.textContaining('Equipo M2'), findsOneWidget);

      // Tocar el rectángulo sin texto abre el mismo formulario
      await tester.tap(find.byKey(const ValueKey('rect-6-0')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('guardar-horario')), findsOneWidget);
    },
  );

  testWidgets(
    'bloques estrechos con el código corto y 2 px entre horarios distintos, ninguna entre trozos del mismo',
    (tester) async {
      await _pintar(
        tester,
        _Servicio(
          CuadranteClubModel(
            horarios: [
              _h(1, 'Benjamín A', 1, '17:00', fin: '18:30', lugar: _hogar),
              _h(2, 'Benjamín B', 2, '17:00', fin: '18:30', lugar: _hogar),
              _h(3, 'Primer Equipo', 3, '17:00', fin: '18:30', lugar: _hogar),
              _h(4, 'Filial', 4, '18:30', fin: '20:00', lugar: _hogar),
              _h(5, 'Juvenil "B"', 5, '18:00', fin: '19:00', lugar: _hogar),
            ],
            lugares: const [_hogar],
          ),
        ),
      );
      await tester.tap(find.byKey(const ValueKey('ver-cuadrante')));
      await tester.pumpAndSettle();

      expect(find.text('B-A'), findsOneWidget);
      expect(find.text('B-B'), findsOneWidget);
      expect(find.text('1er Equipo'), findsOneWidget);
      expect(find.text('Benjamín A'), findsNothing);

      // Los dos primeros, uno al lado del otro: 2 px de separación
      final a = tester.getRect(find.byKey(const ValueKey('bloque-1')));
      final b = tester.getRect(find.byKey(const ValueKey('bloque-2')));

      expect(b.left - a.right, closeTo(2, 0.01));

      // Dos horarios uno encima del otro (el 3 acaba a las 18:30 y el 4 empieza a las 18:30): 2 px
      final tres = tester.getRect(find.byKey(const ValueKey('rect-3-1')));
      final cuatro = tester.getRect(find.byKey(const ValueKey('rect-4-0')));

      expect(cuatro.top - tres.bottom, closeTo(2, 0.01));
    },
  );

  testWidgets(
    'el nombre completo sale siempre que quepa de verdad y si no el código corto',
    (tester) async {
      await _pintar(
        tester,
        _Servicio(
          CuadranteClubModel(
            horarios: [
              // Dos a la vez: 64 px cada uno; tres a la vez: 42 px cada uno
              _h(1, 'Cad B', 1, '17:00', fin: '18:30', lugar: _hogar),
              _h(2, 'Prebenjamín A', 2, '17:00', fin: '18:30', lugar: _hogar),
              _h(3, 'Cad B', 3, '19:00', fin: '20:30', lugar: _fut),
              _h(4, 'Cad B', 4, '19:00', fin: '20:30', lugar: _fut),
              _h(5, 'Cad B', 5, '19:00', fin: '20:30', lugar: _fut),
            ],
            lugares: const [_hogar, _fut],
          ),
        ),
      );
      await tester.tap(find.byKey(const ValueKey('ver-cuadrante')));
      await tester.pumpAndSettle();

      // 64 px: «Cad B» cabe y sale completo (en los tests la letra Ahem mide 11 px por carácter) (con su franja si cabe o la hora); «Prebenjamín A» no cabe
      expect(find.text('Cad B'), findsOneWidget);
      expect(find.text('PreB-A'), findsOneWidget);
      expect(find.text('Prebenjamín A'), findsNothing);
      // 42 px: los tres Cad B salen como Cad-B
      expect(find.text('Cad-B'), findsNWidgets(3));
    },
  );

  test('anchoTexto y franjaQueCabe: franja completa, solo la hora o nada', () {
    const estilo = TextStyle(fontSize: 11);
    final franja = anchoTexto('17:30 - 19:00', estilo);
    final hora = anchoTexto('17:30', estilo);

    expect(
      franjaQueCabe('17:30 - 19:00', '17:30', estilo, franja),
      '17:30 - 19:00',
    );
    expect(
      franjaQueCabe('17:30 - 19:00', '17:30', estilo, franja - 1),
      '17:30',
    );
    expect(franjaQueCabe('17:30 - 19:00', '17:30', estilo, hora - 1), '');
    expect(
      anchoTexto(
        'Cadete B',
        const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
      ),
      lessThan(100),
    );
  });

  testWidgets(
    'sin horarios en Els Oms Fútbol no salen las columnas de las mitades',
    (tester) async {
      await _pintar(
        tester,
        _Servicio(
          CuadranteClubModel(
            horarios: [
              _h(1, 'Equipo Hogar', 1, '18:00', fin: '19:00', lugar: _hogar),
            ],
            lugares: const [_hogar],
          ),
        ),
      );
      await tester.tap(find.byKey(const ValueKey('ver-cuadrante')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('columna-mitad1')), findsNothing);
      expect(find.byKey(const ValueKey('columna-hogar')), findsOneWidget);
    },
  );

  testWidgets('el cuadrante del día no desborda en 320 px y se desplaza', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 2400);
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
        home: Scaffold(
          body: CuadranteDia(
            horarios: _datos().horarios,
            colorDe: (_) => Colors.blue,
            onTap: (_) {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  test('grupoDe agrupa por lugar y zona', () {
    expect(
      grupoDe(_h(1, 'A', 1, '18:00', lugar: _fut, zona: 'MITAD_1')),
      GrupoHorario.mitad1,
    );
    expect(grupoDe(_h(1, 'A', 1, '18:00', lugar: _fut)), GrupoHorario.sinZona);
    expect(
      grupoDe(_h(1, 'A', 1, '18:00', lugar: _futSala)),
      GrupoHorario.futSala,
    );
    expect(grupoDe(_h(1, 'A', 1, '18:00')), GrupoHorario.otros);
  });
}
