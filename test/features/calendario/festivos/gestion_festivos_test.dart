import 'dart:convert';

import 'package:app_mutxamel_cf/core/network/api_client.dart';
import 'package:app_mutxamel_cf/core/version/tema_arranque.dart';
import 'package:app_mutxamel_cf/features/auth/models/auth_user.dart';
import 'package:app_mutxamel_cf/features/auth/models/club_menu.dart';
import 'package:app_mutxamel_cf/features/auth/models/login_response.dart';
import 'package:app_mutxamel_cf/features/auth/services/auth_session.dart';
import 'package:app_mutxamel_cf/features/calendario/model/festivo_model.dart';
import 'package:app_mutxamel_cf/features/coordinacion/pages/festivos_page.dart';
import 'package:app_mutxamel_cf/features/coordinacion/services/festivos_service.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_secure_storage/test/test_flutter_secure_storage_platform.dart';
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/http_test_helpers.dart';

class _FestivosFalso extends FestivosService {
  _FestivosFalso({List<PeriodoFestivoModel>? periodos})
    : periodos = periodos ?? [];

  final List<PeriodoFestivoModel> periodos;
  List<String> categoriasClub = ['Benjamín', 'Alevín', 'Infantil'];

  final List<Map<String, Object?>> enviados = [];
  final List<int> borrados = [];
  ResumenFestivoModel resumen = const ResumenFestivoModel();
  Object? error;

  @override
  Future<List<PeriodoFestivoModel>> listar({int? temporadaId}) async =>
      List.of(periodos);

  @override
  Future<List<String>> categorias() async => categoriasClub;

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
    if (error != null) throw error!;

    enviados.add({
      'accion': 'crear',
      'nombre': nombre,
      'inicio': inicio,
      'fin': fin,
      'todoElClub': todoElClub,
      'categorias': categorias,
      'temaArranque': temaArranque,
      'soloTema': soloTema,
    });

    return resumen;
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
    if (error != null) throw error!;

    enviados.add({
      'accion': 'actualizar',
      'id': id,
      'nombre': nombre,
      'todoElClub': todoElClub,
      'categorias': categorias,
      'temaArranque': temaArranque,
      'soloTema': soloTema,
    });

    return resumen;
  }

  @override
  Future<ResumenFestivoModel> eliminar(int id) async {
    if (error != null) throw error!;

    borrados.add(id);

    return resumen;
  }
}

final _navidad = PeriodoFestivoModel(
  id: 7,
  nombre: 'Navidad',
  fechaInicio: DateTime(2026, 12, 22),
  fechaFin: DateTime(2027, 1, 6),
  dias: 16,
  todoElClub: true,
);

final _semanaSanta = PeriodoFestivoModel(
  id: 8,
  nombre: 'Semana Santa',
  fechaInicio: DateTime(2027, 3, 25),
  fechaFin: DateTime(2027, 4, 5),
  dias: 12,
  todoElClub: false,
  categorias: const ['Alevín', 'Infantil'],
);

Future<void> _pintar(WidgetTester tester, Widget pagina) async {
  tester.view.physicalSize = const Size(800, 2400);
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
      home: pagina,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
  });

  group('la lista', () {
    testWidgets(
      'enseña nombre, fechas, días y "Todo el club" o las categorías',
      (tester) async {
        await _pintar(
          tester,
          FestivosPage(
            servicio: _FestivosFalso(periodos: [_navidad, _semanaSanta]),
          ),
        );

        expect(find.text('Navidad'), findsOneWidget);
        expect(find.text('Semana Santa'), findsOneWidget);
        expect(find.textContaining('16 días'), findsOneWidget);
        expect(find.textContaining('Todo el club'), findsOneWidget);
        expect(find.textContaining('12 días'), findsOneWidget);
        expect(find.textContaining('Alevín, Infantil'), findsOneWidget);
      },
    );

    testWidgets('sin festivos lo dice', (tester) async {
      await _pintar(tester, FestivosPage(servicio: _FestivosFalso()));

      expect(
        find.text('No hay periodos festivos en esta temporada.'),
        findsOneWidget,
      );
    });

    testWidgets(
      'un 403 enseña el mensaje del servidor, no "No tienes permiso"',
      (tester) async {
        final servicio = _FestivosError(
          const ApiException(
            'Solo los coordinadores pueden gestionar los periodos festivos',
            statusCode: 403,
          ),
        );

        await _pintar(tester, FestivosPage(servicio: servicio));

        expect(
          find.text(
            'Solo los coordinadores pueden gestionar los periodos festivos',
          ),
          findsOneWidget,
        );
      },
    );
  });

  group('borrar', () {
    testWidgets(
      'pide confirmación ("Se volverán a generar…") y enseña el resumen',
      (tester) async {
        final servicio = _FestivosFalso(periodos: [_navidad])
          ..resumen = const ResumenFestivoModel(sesionesRegeneradas: 18);

        await _pintar(tester, FestivosPage(servicio: servicio));
        await tester.tap(find.byIcon(Icons.delete_outline));
        await tester.pumpAndSettle();

        expect(
          find.text('Se volverán a generar los entrenamientos de esas fechas.'),
          findsOneWidget,
        );
        expect(servicio.borrados, isEmpty);

        await tester.tap(
          find.byKey(const ValueKey('confirmar-borrar-festivo')),
        );
        await tester.pumpAndSettle();

        expect(servicio.borrados, [7]);
        expect(find.text('Hecho'), findsOneWidget);
        expect(
          find.text('Se han vuelto a generar 18 entrenamientos.'),
          findsOneWidget,
        );
      },
    );

    testWidgets('si se cancela la confirmación no se borra nada', (
      tester,
    ) async {
      final servicio = _FestivosFalso(periodos: [_navidad]);

      await _pintar(tester, FestivosPage(servicio: servicio));
      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();

      expect(servicio.borrados, isEmpty);
    });
  });

  group('el formulario', () {
    Future<void> elegirFecha(WidgetTester tester, String clave, int dia) async {
      await tester.tap(find.byKey(ValueKey(clave)));
      await tester.pumpAndSettle();
      await tester.tap(find.text('$dia').last);
      await tester.tap(find.byType(TextButton).last);
      await tester.pumpAndSettle();
    }

    testWidgets(
      'con "Todo el club": crea sin categorías y enseña el resumen del servidor',
      (tester) async {
        final servicio = _FestivosFalso()
          ..resumen = const ResumenFestivoModel(
            sesionesBorradas: 32,
            sesionesCanceladas: 2,
            equiposAvisados: 5,
          );

        await _pintar(tester, FestivosPage(servicio: servicio));
        await tester.tap(find.byKey(const ValueKey('anadir-festivo')));
        await tester.pumpAndSettle();

        // Sin categorías a la vista mientras "Todo el club" está activo
        expect(find.byKey(const ValueKey('categoria-Alevín')), findsNothing);

        await tester.enterText(
          find.byKey(const ValueKey('festivo-nombre')),
          'Navidad',
        );
        await elegirFecha(tester, 'festivo-inicio', 10);
        await elegirFecha(tester, 'festivo-fin', 20);
        await tester.tap(find.byKey(const ValueKey('guardar-festivo')));
        await tester.pumpAndSettle();

        final enviado = servicio.enviados.single;

        expect(enviado['accion'], 'crear');
        expect(enviado['nombre'], 'Navidad');
        expect(enviado['todoElClub'], isTrue);
        expect(enviado['categorias'], isEmpty);
        // Vuelve a la lista con el diálogo de resumen
        expect(
          find.text(
            'Se han quitado 34 entrenamientos (2 cancelados porque tenían asistencia). Se ha avisado a 5 equipos.',
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'sin "Todo el club": categorías en el orden del club y al menos una',
      (tester) async {
        final servicio = _FestivosFalso();

        await _pintar(tester, FestivosPage(servicio: servicio));
        await tester.tap(find.byKey(const ValueKey('anadir-festivo')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('festivo-nombre')),
          'Fiesta',
        );
        await elegirFecha(tester, 'festivo-inicio', 8);
        await elegirFecha(tester, 'festivo-fin', 9);
        await tester.tap(find.byKey(const ValueKey('festivo-todo-el-club')));
        await tester.pumpAndSettle();

        // Las casillas, en el orden del club
        final ys = [
          for (final c in ['Benjamín', 'Alevín', 'Infantil'])
            tester.getTopLeft(find.byKey(ValueKey('categoria-$c'))).dy,
        ];

        expect(ys, [...ys]..sort());

        // Sin ninguna marcada, no se envía y se explica
        await tester.tap(find.byKey(const ValueKey('guardar-festivo')));
        await tester.pumpAndSettle();

        expect(
          find.text('Elige al menos una categoría o activa «Todo el club».'),
          findsOneWidget,
        );
        expect(servicio.enviados, isEmpty);

        // Marcadas en otro orden, se envían en el del club
        await tester.tap(find.byKey(const ValueKey('categoria-Infantil')));
        await tester.tap(find.byKey(const ValueKey('categoria-Alevín')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('guardar-festivo')));
        await tester.pumpAndSettle();

        expect(servicio.enviados.single['todoElClub'], isFalse);
        expect(servicio.enviados.single['categorias'], ['Alevín', 'Infantil']);
      },
    );

    testWidgets('validaciones: nombre y fechas (fin no anterior al inicio)', (
      tester,
    ) async {
      final servicio = _FestivosFalso();

      await _pintar(tester, FestivosPage(servicio: servicio));
      await tester.tap(find.byKey(const ValueKey('anadir-festivo')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('guardar-festivo')));
      await tester.pumpAndSettle();
      expect(find.text('Escribe el nombre del festivo.'), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('festivo-nombre')),
        'Largo',
      );
      await elegirFecha(tester, 'festivo-inicio', 1);
      await tester.tap(find.byKey(const ValueKey('guardar-festivo')));
      await tester.pumpAndSettle();
      // Falta el fin
      expect(
        find.text('La fecha de fin no puede ser anterior a la de inicio.'),
        findsOneWidget,
      );
      expect(servicio.enviados, isEmpty);
    });

    testWidgets(
      'editar carga el periodo y un error del servidor (400 o 403) se muestra tal cual',
      (tester) async {
        final servicio = _FestivosFalso(periodos: [_semanaSanta])
          ..error = const ApiException(
            'Un periodo festivo no puede durar más de 90 días',
            statusCode: 400,
          );

        await _pintar(tester, FestivosPage(servicio: servicio));
        await tester.tap(find.byIcon(Icons.edit_outlined));
        await tester.pumpAndSettle();

        expect(find.widgetWithText(TextField, 'Semana Santa'), findsOneWidget);
        expect(
          tester
              .widget<SwitchListTile>(
                find.byKey(const ValueKey('festivo-todo-el-club')),
              )
              .value,
          isFalse,
        );
        expect(
          tester
              .widget<CheckboxListTile>(
                find.byKey(const ValueKey('categoria-Alevín')),
              )
              .value,
          isTrue,
        );
        expect(
          tester
              .widget<CheckboxListTile>(
                find.byKey(const ValueKey('categoria-Benjamín')),
              )
              .value,
          isFalse,
        );

        await tester.tap(find.byKey(const ValueKey('guardar-festivo')));
        await tester.pumpAndSettle();

        expect(
          find.text('Un periodo festivo no puede durar más de 90 días'),
          findsOneWidget,
        );

        servicio.error = const ApiException(
          'Solo los coordinadores pueden gestionar los periodos festivos',
          statusCode: 403,
        );
        await tester.tap(find.byKey(const ValueKey('guardar-festivo')));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Solo los coordinadores pueden gestionar los periodos festivos',
          ),
          findsOneWidget,
        );
      },
    );
  });

  group('el diálogo de resumen', () {
    test(
      'el texto del resumen, con singulares, plurales y sin cambios',
      () async {
        final es = await AppLocalizations.delegate.load(const Locale('es'));

        expect(
          textoResumenFestivo(
            es,
            const ResumenFestivoModel(sesionesBorradas: 1, equiposAvisados: 1),
          ),
          'Se ha quitado 1 entrenamiento. Se ha avisado a 1 equipo.',
        );
        expect(
          textoResumenFestivo(
            es,
            const ResumenFestivoModel(
              sesionesBorradas: 30,
              sesionesCanceladas: 1,
            ),
          ),
          'Se han quitado 31 entrenamientos (1 cancelado porque tenía asistencia).',
        );
        expect(
          textoResumenFestivo(es, const ResumenFestivoModel()),
          'No ha cambiado ningún entrenamiento.',
        );

        final en = await AppLocalizations.delegate.load(const Locale('en'));

        expect(
          textoResumenFestivo(
            en,
            const ResumenFestivoModel(sesionesRegeneradas: 4),
          ),
          '4 training sessions have been generated again.',
        );
      },
    );
  });

  group('el servicio', () {
    setUp(() async {
      FlutterSecureStoragePlatform.instance = TestFlutterSecureStoragePlatform(
        <String, String>{},
      );

      await AuthSession.guardarSesion(
        LoginResponse(
          token: 'tok',
          usuarioId: 1,
          email: 'a.com',
          roles: const [],
        ),
      );
    });

    test('listar pide siempre incluirSoloTema=true, con y sin temporada', () async {
      final urls = <Uri>[];

      Future<http.Response> responder(http.Request r) async {
        urls.add(r.url);

        return http.Response('[]', 200);
      }

      await conMockHttp(responder, () => const FestivosService().listar());
      await conMockHttp(
        responder,
        () => const FestivosService().listar(temporadaId: 4),
      );

      expect(urls[0].path, endsWith('/app/periodos-festivos'));
      expect(urls[0].query, 'incluirSoloTema=true');
      expect(urls[1].query, 'temporadaId=4&incluirSoloTema=true');
    });

    test(
      'con tema manda temaArranque y soloTema; con categorias o sin tema, null y false',
      () async {
        final cuerpos = <Map<String, dynamic>>[];

        Future<http.Response> responder(http.Request r) async {
          cuerpos.add(jsonDecode(r.body) as Map<String, dynamic>);

          return http.Response(jsonEncode({'resumen': {}}), 201);
        }

        await conMockHttp(
          responder,
          () => const FestivosService().crear(
            nombre: 'Cancer',
            inicio: DateTime(2026, 10, 19),
            fin: DateTime(2026, 10, 19),
            todoElClub: true,
            categorias: const [],
            temaArranque: TemaArranque.cancerMama,
            soloTema: true,
          ),
        );
        await conMockHttp(
          responder,
          () => const FestivosService().crear(
            nombre: 'Fiesta',
            inicio: DateTime(2026, 10, 19),
            fin: DateTime(2026, 10, 19),
            todoElClub: false,
            categorias: const ['Alevín'],
            temaArranque: TemaArranque.navidad,
            soloTema: true,
          ),
        );

        expect(cuerpos[0]['temaArranque'], 'CANCER_MAMA');
        expect(cuerpos[0]['soloTema'], isTrue);
        expect(cuerpos[1]['temaArranque'], isNull);
        expect(cuerpos[1]['soloTema'], isFalse);
      },
    );

    test(
      'crea con el cuerpo del contrato y lee el resumen; el borrado devuelve 200 con resumen',
      () async {
        late http.Request visto;

        final resumen = await conMockHttp(
          (request) async {
            visto = request;

            return http.Response(
              jsonEncode({
                'periodo': null,
                'resumen': {
                  'sesionesBorradas': 3,
                  'sesionesCanceladas': 1,
                  'equiposAvisados': 2,
                  'sesionesRegeneradas': 0,
                },
              }),
              201,
            );
          },
          () => const FestivosService().crear(
            nombre: 'Navidad',
            inicio: DateTime(2026, 12, 22),
            fin: DateTime(2027, 1, 6),
            todoElClub: false,
            categorias: const ['Alevín'],
          ),
        );

        expect(visto.method, 'POST');
        expect(visto.url.path, endsWith('/app/periodos-festivos'));
        expect(jsonDecode(visto.body), {
          'nombre': 'Navidad',
          'fechaInicio': '2026-12-22',
          'fechaFin': '2027-01-06',
          'todoElClub': false,
          'categorias': ['Alevín'],
          'temaArranque': null,
          'soloTema': false,
        });
        expect(resumen.sesionesBorradas, 3);
        expect(resumen.equiposAvisados, 2);
      },
    );

    test('con "Todo el club" no envía categorías', () async {
      late http.Request visto;

      await conMockHttp(
        (request) async {
          visto = request;

          return http.Response(jsonEncode({'resumen': {}}), 201);
        },
        () => const FestivosService().crear(
          nombre: 'Navidad',
          inicio: DateTime(2026, 12, 22),
          fin: DateTime(2027, 1, 6),
          todoElClub: true,
          categorias: const ['Alevín'],
        ),
      );

      expect(jsonDecode(visto.body)['categorias'], isEmpty);
    });
  });

  group('la entrada "Festivos" del Área Club', () {
    AuthUser de(List<String> roles) =>
        AuthUser(usuarioId: 1, email: 'a@b.c', roles: roles);

    bool tieneFestivos(List<String> roles) => construirSeccionesClub(
      de(roles),
    ).expand((s) => s.opciones).contains(OpcionClub.festivos);

    test('solo la ven el coordinador y ADMIN_APP', () {
      expect(tieneFestivos(['COORDINADOR']), isTrue);
      expect(tieneFestivos(['ADMIN_APP']), isTrue);
      expect(tieneFestivos(['ENTRENADOR']), isFalse);
      expect(tieneFestivos(['FAMILIAR']), isFalse);
      expect(tieneFestivos(['JUGADOR']), isFalse);
      expect(tieneFestivos(['FAMILIAR', 'ENTRENADOR']), isFalse);
      expect(tieneFestivos(['RRSS']), isFalse);
    });
  });

  group('FestivoModel', () {
    test(
      'contiene los extremos, y el rango se escribe como 22/12 – 06/01 (o un solo día)',
      () {
        final f = FestivoModel(
          nombre: 'Navidad',
          fechaInicio: DateTime(2026, 12, 22),
          fechaFin: DateTime(2027, 1, 6),
        );

        expect(f.contiene(DateTime(2026, 12, 22, 18)), isTrue);
        expect(f.contiene(DateTime(2027, 1, 6)), isTrue);
        expect(f.contiene(DateTime(2026, 12, 21)), isFalse);
        expect(f.contiene(DateTime(2027, 1, 7)), isFalse);
        expect(f.rangoTexto, '22/12 – 06/01');
        expect(
          FestivoModel(
            nombre: 'Inmaculada',
            fechaInicio: DateTime(2026, 12, 8),
            fechaFin: DateTime(2026, 12, 8),
          ).rangoTexto,
          '08/12',
        );
      },
    );

    test('se lee del JSON del calendario', () {
      final f = FestivoModel.fromJson({
        'nombre': 'Navidad',
        'fechaInicio': '2026-12-22',
        'fechaFin': '2027-01-06',
      });

      expect(f.fechaInicio, DateTime(2026, 12, 22));
      expect(f.fechaFin, DateTime(2027, 1, 6));
    });
  });
}

class _FestivosError extends _FestivosFalso {
  _FestivosError(this._error);

  final Object _error;

  @override
  Future<List<PeriodoFestivoModel>> listar({int? temporadaId}) async =>
      throw _error;
}
