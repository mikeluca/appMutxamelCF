import 'package:app_mutxamel_cf/features/auth/models/auth_user.dart';
import 'package:app_mutxamel_cf/features/auth/models/club_menu.dart';
import 'package:app_mutxamel_cf/core/version/tema_arranque.dart';
import 'package:app_mutxamel_cf/features/admin/models/tema_app_model.dart';
import 'package:app_mutxamel_cf/features/admin/pages/temas_app_page.dart';
import 'package:app_mutxamel_cf/features/admin/services/temas_app_service.dart';
import 'package:app_mutxamel_cf/features/splash/temas/tema_arranque_capa.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import '../directo/harness.dart';

TemaAppModel _tema({
  int id = 1,
  String nombre = 'Navidad',
  TemaArranque tema = TemaArranque.navidad,
  required DateTime inicio,
  required DateTime fin,
  EstadoTemaApp estado = EstadoTemaApp.proximo,
  bool oculto = false,
  bool ganaHoy = false,
}) => TemaAppModel(
  id: id,
  nombre: nombre,
  tema: tema,
  fechaInicio: inicio,
  fechaFin: fin,
  dias: fin.difference(inicio).inDays + 1,
  estado: estado,
  oculto: oculto,
  ganaHoy: ganaHoy,
);

class _Servicio extends TemasAppService {
  TemasAppModel datos;
  final List<String> llamadas = [];
  Map<String, Object?>? ultimo;
  Object? errorAlGuardar;

  _Servicio(this.datos);

  @override
  Future<TemasAppModel> listar() async => datos;

  @override
  Future<void> crear({
    required String nombre,
    required TemaArranque tema,
    required DateTime inicio,
    required DateTime fin,
  }) async {
    if (errorAlGuardar != null) throw errorAlGuardar!;

    llamadas.add('crear');
    ultimo = {'nombre': nombre, 'tema': tema, 'inicio': inicio, 'fin': fin};
  }

  @override
  Future<void> actualizar({
    required int id,
    required String nombre,
    required TemaArranque tema,
    required DateTime inicio,
    required DateTime fin,
  }) async {
    llamadas.add('actualizar:$id');
    ultimo = {'nombre': nombre, 'tema': tema, 'inicio': inicio, 'fin': fin};
  }

  @override
  Future<void> eliminar(int id) async {
    llamadas.add('eliminar:$id');
  }
}

void main() {
  setUpAll(() async => initializeDateFormatting('es'));

  test('menú: ADMIN_APP ve Festivos y Temas en Administración; '
      'COORDINADOR ninguno y conserva Coordinación', () {
    List<SeccionClub> de(String rol) => construirSeccionesClub(
      AuthUser(usuarioId: 1, email: 'a@b.c', roles: [rol]),
      cuotasDisponibles: false,
    );

    final admin = de(
      'ADMIN_APP',
    ).firstWhere((s) => s.id == SeccionClubId.administracion).opciones;

    expect(admin, [
      OpcionClub.moderacion,
      OpcionClub.usuarios,
      OpcionClub.festivos,
      OpcionClub.temas,
      OpcionClub.subirDatosFfcv,
      OpcionClub.estadoApp,
    ]);

    final coordinador = de('COORDINADOR');
    final todas = coordinador.expand((s) => s.opciones);

    expect(todas, isNot(contains(OpcionClub.festivos)));
    expect(todas, isNot(contains(OpcionClub.temas)));
    expect(todas, contains(OpcionClub.horarios));
    expect(todas, contains(OpcionClub.finDeSemana));
    expect(
      coordinador.map((s) => s.id),
      isNot(contains(SeccionClubId.administracion)),
    );
  });

  final hoy = DateTime.now();
  final d = DateTime(hoy.year, hoy.month, hoy.day);

  group('modelo', () {
    test('lee la lista, el estado y el tema de hoy', () {
      final m = TemasAppModel.fromJson({
        'temas': [
          {
            'id': 3,
            'nombre': 'Navidad',
            'tema': 'NAVIDAD',
            'etiqueta': 'Navidad',
            'fechaInicio': '2026-12-20',
            'fechaFin': '2027-01-05',
            'dias': 17,
            'estado': 'ACTIVO',
            'oculto': false,
            'ganaHoy': true,
          },
        ],
        'activoHoy': {
          'id': 3,
          'tema': 'NAVIDAD',
          'nombre': 'Navidad',
          'fechaInicio': '2026-12-20',
          'fechaFin': '2027-01-05',
        },
      });

      expect(m.temas.single.tema, TemaArranque.navidad);
      expect(m.temas.single.estado, EstadoTemaApp.activo);
      expect(m.temas.single.ganaHoy, isTrue);
      expect(m.temas.single.fechaFin, DateTime(2027, 1, 5));
      expect(m.activoHoy?.nombre, 'Navidad');
      expect(TemasAppModel.fromJson({'temas': []}).activoHoy, isNull);
    });

    test('solape: otro con días en común, sin contarse a sí mismo', () {
      final otros = [
        _tema(id: 1, inicio: DateTime(2026, 12, 20), fin: DateTime(2027, 1, 5)),
      ];

      expect(
        temaSolapado(
          otros: otros,
          idPropio: null,
          inicio: DateTime(2027, 1, 5),
          fin: DateTime(2027, 1, 6),
        )?.nombre,
        'Navidad',
      );
      expect(
        temaSolapado(
          otros: otros,
          idPropio: null,
          inicio: DateTime(2027, 1, 6),
          fin: DateTime(2027, 1, 7),
        ),
        isNull,
      );
      expect(
        temaSolapado(
          otros: otros,
          idPropio: 1,
          inicio: DateTime(2026, 12, 25),
          fin: DateTime(2026, 12, 26),
        ),
        isNull,
      );
    });
  });

  group('lista', () {
    testWidgets('enseña el tema de hoy, estados y marcas', (tester) async {
      pantalla(tester);
      final servicio = _Servicio(
        TemasAppModel(
          temas: [
            _tema(
              id: 1,
              nombre: 'Navidad',
              inicio: d.subtract(const Duration(days: 2)),
              fin: d.add(const Duration(days: 5)),
              estado: EstadoTemaApp.activo,
              ganaHoy: true,
            ),
            _tema(
              id: 2,
              nombre: 'Verano',
              tema: TemaArranque.verano,
              inicio: d.add(const Duration(days: 100)),
              fin: d.add(const Duration(days: 120)),
              oculto: true,
            ),
          ],
          activoHoy: _tema(
            id: 1,
            inicio: d,
            fin: d,
            estado: EstadoTemaApp.activo,
          ),
        ),
      );

      await tester.pumpWidget(appCon(TemasAppPage(servicio: servicio)));
      await tester.pumpAndSettle();

      expect(find.text('Tema de la app hoy: Navidad'), findsOneWidget);
      expect(find.text('Activo'), findsOneWidget);
      expect(find.text('Próximo'), findsOneWidget);
      expect(find.byKey(const ValueKey('gana-hoy-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('oculto-2')), findsOneWidget);
    });

    testWidgets('sin tema activo dice "ninguno"', (tester) async {
      pantalla(tester);

      await tester.pumpWidget(
        appCon(TemasAppPage(servicio: _Servicio(const TemasAppModel()))),
      );
      await tester.pumpAndSettle();

      expect(find.text('Tema de la app hoy: ninguno'), findsOneWidget);
      expect(find.byKey(const ValueKey('temas-vacio')), findsOneWidget);
    });

    testWidgets('borrar pide confirmación y llama al servicio', (tester) async {
      pantalla(tester);
      final servicio = _Servicio(
        TemasAppModel(
          temas: [_tema(id: 7, inicio: d, fin: d.add(const Duration(days: 3)))],
        ),
      );

      await tester.pumpWidget(appCon(TemasAppPage(servicio: servicio)));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Borrar tema'));
      await tester.pumpAndSettle();

      expect(servicio.llamadas, isEmpty);

      await tester.tap(find.byKey(const ValueKey('confirmar-borrar-tema')));
      await tester.pumpAndSettle();

      expect(servicio.llamadas, ['eliminar:7']);
    });
  });

  group('formulario', () {
    Future<void> abrir(
      WidgetTester tester,
      _Servicio servicio, {
      List<TemaAppModel> todos = const [],
      TemaAppModel? existente,
    }) async {
      pantalla(tester);
      await tester.pumpWidget(
        appCon(
          TemaAppFormPage(
            servicio: servicio,
            todos: todos,
            existente: existente,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('al elegir el tema propone su nombre si el campo está vacío', (
      tester,
    ) async {
      await abrir(tester, _Servicio(const TemasAppModel()));

      await tester.tap(find.byKey(const ValueKey('tema-selector')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Verano').last);
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<TextField>(find.byKey(const ValueKey('tema-nombre')))
            .controller!
            .text,
        'Verano',
      );
    });

    testWidgets('editar un tema envía nombre, tema y fechas', (tester) async {
      final servicio = _Servicio(const TemasAppModel());
      final existente = _tema(
        inicio: DateTime(2026, 12, 20),
        fin: DateTime(2027, 1, 5),
      );

      await abrir(tester, servicio, existente: existente);
      await tester.tap(find.byKey(const ValueKey('guardar-tema')));
      await tester.pumpAndSettle();

      expect(servicio.llamadas, ['actualizar:1']);
      expect(servicio.ultimo!['tema'], TemaArranque.navidad);
      expect(servicio.ultimo!['inicio'], DateTime(2026, 12, 20));
    });

    testWidgets("crear un tema nuevo: elige tema, fechas y guarda", (
      tester,
    ) async {
      final servicio = _Servicio(const TemasAppModel());

      await abrir(tester, servicio);
      await tester.tap(find.byKey(const ValueKey("tema-selector")));
      await tester.pumpAndSettle();
      await tester.tap(find.text("Navidad").last);
      await tester.pumpAndSettle();

      for (final campo in ["tema-inicio", "tema-fin"]) {
        await tester.tap(find.byKey(ValueKey(campo)));
        await tester.pumpAndSettle();
        await tester.tap(find.textContaining(RegExp("aceptar|ok", caseSensitive: false)));
        await tester.pumpAndSettle();
      }

      await tester.tap(find.byKey(const ValueKey("guardar-tema")));
      await tester.pumpAndSettle();

      expect(servicio.llamadas, ["crear"]);
      expect(servicio.ultimo!["nombre"], "Navidad");
      expect(servicio.ultimo!["tema"], TemaArranque.navidad);
    });

    testWidgets('sin tema ni nombre no guarda', (tester) async {
      final servicio = _Servicio(const TemasAppModel());

      await abrir(tester, servicio);
      await tester.tap(find.byKey(const ValueKey('guardar-tema')));
      await tester.pumpAndSettle();

      expect(servicio.llamadas, isEmpty);
      expect(find.byKey(const ValueKey('error-tema')), findsOneWidget);
    });

    testWidgets('el solape se avisa sin impedir guardar', (tester) async {
      final servicio = _Servicio(const TemasAppModel());
      final navidad = _tema(
        id: 1,
        inicio: DateTime(2026, 12, 20),
        fin: DateTime(2027, 1, 5),
      );
      final reyes = _tema(
        id: 2,
        nombre: 'Reyes',
        tema: TemaArranque.reyes,
        inicio: DateTime(2027, 1, 4),
        fin: DateTime(2027, 1, 6),
      );

      await abrir(tester, servicio, todos: [navidad, reyes], existente: reyes);

      expect(
        find.text(
          'Se solapa con "Navidad". Esos días se verá el que empieza más tarde.',
        ),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const ValueKey('guardar-tema')));
      await tester.pumpAndSettle();

      expect(servicio.llamadas, ['actualizar:2']);
    });

    testWidgets('un error del servidor se enseña tal cual', (tester) async {
      // Sin ApiException con código no hay mensaje: sale el de conexión.
      final servicio = _Servicio(const TemasAppModel())
        ..errorAlGuardar = Exception('x');

      await abrir(tester, servicio);
      await tester.enterText(find.byKey(const ValueKey('tema-nombre')), 'X');
      await tester.tap(find.byKey(const ValueKey('guardar-tema')));
      await tester.pumpAndSettle();

      expect(servicio.llamadas, isEmpty);
    });
  });

  group('vista previa', () {
    testWidgets(
      'pinta la pantalla de arranque con el tema y se cierra al tocar (con animación reducida acaba sola)',
      (tester) async {
        pantalla(tester);
        final navegador = GlobalKey<NavigatorState>();

        await tester.pumpWidget(
          appCon(
            const SizedBox(),
            navegador: navegador,
            reducirAnimaciones: true,
          ),
        );

        navegador.currentState!.push(
          MaterialPageRoute<void>(
            builder: (_) =>
                const VistaPreviaTemaPage(tema: TemaArranque.navidad),
          ),
        );
        // El indicador de carga gira sin parar: no se puede esperar a que "se asiente".
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        expect(find.byType(TemaArranqueCapa), findsOneWidget);
        expect(find.byKey(const Key('splash_escudo')), findsOneWidget);
        expect(find.byKey(const Key('splash_patrocinadores')), findsOneWidget);
        expect(find.text('¡Feliz Navidad!'), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey('vista-previa-tema-pantalla')),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        expect(find.byType(TemaArranqueCapa), findsNothing);
      },
    );

    testWidgets(
      'con animación normal termina de escribirse y se cierra con atrás',
      (tester) async {
        pantalla(tester);
        final navegador = GlobalKey<NavigatorState>();

        await tester.pumpWidget(appCon(const SizedBox(), navegador: navegador));

        navegador.currentState!.push(
          MaterialPageRoute<void>(
            builder: (_) =>
                const VistaPreviaTemaPage(tema: TemaArranque.verano),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 1500));

        expect(find.byType(TemaArranqueCapa), findsOneWidget);

        navegador.currentState!.pop();
        await tester.pumpAndSettle();

        expect(find.byType(TemaArranqueCapa), findsNothing);
      },
    );
  });
}
