import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:app_mutxamel_cf/core/utils/imagenes_comunicacion.dart';
import 'package:app_mutxamel_cf/core/utils/selector_ficheros.dart';
import 'package:app_mutxamel_cf/features/auth/models/comunicacion_model.dart';
import 'package:app_mutxamel_cf/features/auth/models/login_response.dart';
import 'package:app_mutxamel_cf/features/auth/pages/comunicacion_detail_page.dart';
import 'package:app_mutxamel_cf/features/auth/pages/comunicacion_form_page.dart';
import 'package:app_mutxamel_cf/features/auth/services/auth_session.dart';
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
import '../../../support/imagenes_redes_soporte.dart' show pngDePrueba;

/// Imágenes en las comunicaciones a equipos y categorías y "Marcar todas" del formulario.
class _SelectorFalso implements SelectorImagenes {
  int llamadas = 0;
  List<FicheroElegido> Function(int llamada) elegidas = (n) => [
    FicheroElegido(nombre: 'foto$n.png', bytes: pngDePrueba),
  ];

  @override
  Future<List<FicheroElegido>> elegir() async => elegidas(llamadas++);
}

/// No reduce nada: devuelve lo mismo, salvo "ilegible" (no se puede leer) y "enorme" (más de 8 MB).
class _ProcesadorFalso implements ProcesadorImagenes {
  @override
  Future<ImagenAdjunta> preparar(FicheroElegido fichero) async {
    if (fichero.nombre.startsWith('ilegible')) {
      throw const ImagenNoLegibleException();
    }

    if (fichero.nombre.startsWith('enorme')) {
      throw const ImagenDemasiadoGrandeException();
    }

    return ImagenAdjunta(nombre: fichero.nombre, bytes: fichero.bytes);
  }
}

class _Servidor {
  final List<http.Request> peticiones = [];
  Completer<void>? bloqueoPost;
  int estadoPost = 201;
  int estadoImagen = 200;
  Map<String, dynamic>? comunicacion;

  Iterable<http.Request> get posts =>
      peticiones.where((r) => r.method == 'POST');

  Future<http.Response> responder(http.Request r) async {
    peticiones.add(r);
    final ruta = r.url.path;

    if (r.method == 'POST') {
      await bloqueoPost?.future;

      return estadoPost == 201
          ? respuestaJson({'id': 99}, 201)
          : respuestaUtf8('Una imagen no es válida', estadoPost);
    }

    if (ruta.endsWith('/app/perfil')) {
      return respuestaJson({
        'usuarioId': 1,
        'email': 'a@a.com',
        'roles': ['COORDINADOR'],
        'jugadores': [],
        'equipos': [],
      });
    }

    if (ruta.endsWith('/public/equipos')) {
      return respuestaJson([
        _equipo(1, 'Alevín A', 'Alevín'),
        _equipo(2, 'Alevín B', 'Alevín'),
        _equipo(3, 'Infantil A', 'Infantil'),
      ]);
    }

    if (ruta.endsWith('/comunicaciones/destinatarios')) {
      return respuestaJson([
        {'id': 5, 'nombre': 'Ana', 'apellidos': 'Pons', 'rol': 'ENTRENADOR'},
      ]);
    }

    if (ruta.contains('/imagenes/')) {
      return estadoImagen == 200
          ? http.Response.bytes(
              pngDePrueba,
              200,
              headers: {'content-type': 'image/jpeg'},
            )
          : respuestaUtf8('Error', estadoImagen);
    }

    if (ruta.contains('/app/comunicaciones/')) {
      return respuestaJson(comunicacion);
    }

    return respuestaJson({}, 404);
  }

  Map<String, dynamic> _equipo(int id, String nombre, String categoria) => {
    'id': id,
    'nombre': nombre,
    'categoria': categoria,
    'grupo': '1',
    'orden': '1',
    'deporte': 'Fútbol',
  };
}

Map<String, dynamic> _comunicacionJson(int imagenes) => {
  'id': 7,
  'tipo': 'GRUPAL',
  'titulo': 'Fotos del partido',
  'contenido': 'Mirad qué goles',
  'usuarioAutorId': 9,
  'autorNombre': 'Luis Mora',
  'autorRol': 'ENTRENADOR',
  'fechaPublicacion': '2026-12-01T09:00:00',
  'activa': 1,
  'imagenes': [
    for (var i = 1; i <= imagenes; i++)
      {'id': 70 + i, 'orden': i, 'ancho': 1600, 'alto': 900},
  ],
};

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

void _pantalla(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Abre el formulario desde otra pantalla (al guardar hace pop) y espera a que cargue.
Future<void> _abrirFormulario(
  WidgetTester tester,
  _SelectorFalso selector,
) async {
  _pantalla(tester);

  await tester.pumpWidget(
    _app(
      Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<bool>(
                  builder: (_) => ComunicacionFormPage(
                    selector: selector,
                    procesador: _ProcesadorFalso(),
                  ),
                ),
              ),
              child: const Text('abrir'),
            ),
          ),
        ),
      ),
    ),
  );

  await tester.tap(find.text('abrir'));
  await tester.pumpAndSettle();
}

Finder _anadir() => find.byKey(const ValueKey('anadir-imagen'));

Future<void> _anadirImagen(WidgetTester tester) async {
  await tester.tap(_anadir());
  await tester.pumpAndSettle();
}

Future<void> _verDetalle(WidgetTester tester) async {
  _pantalla(tester);

  await tester.pumpWidget(
    _app(const ComunicacionDetallePage(comunicacionId: 7)),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
  });

  setUp(() async {
    FlutterSecureStoragePlatform.instance = TestFlutterSecureStoragePlatform(
      <String, String>{},
    );

    await AuthSession.guardarSesion(
      LoginResponse(
        token: 'tok',
        usuarioId: 1,
        email: 'a@a.com',
        roles: const ['COORDINADOR'],
      ),
    );
  });

  group('Marcar todas', () {
    testWidgets('en equipos: marca todos y luego dice Desmarcar todas', (
      tester,
    ) async {
      await conMockHttp(_Servidor().responder, () async {
        await _abrirFormulario(tester, _SelectorFalso());

        final boton = find.byKey(const ValueKey('marcar-todos-equipos'));

        expect(find.text('Marcar todas'), findsOneWidget);
        expect(
          tester.widgetList<CheckboxListTile>(find.byType(CheckboxListTile)),
          hasLength(3),
        );

        await tester.tap(boton);
        await tester.pumpAndSettle();

        expect(
          tester
              .widgetList<CheckboxListTile>(find.byType(CheckboxListTile))
              .every((c) => c.value == true),
          isTrue,
        );
        expect(find.text('Desmarcar todas'), findsOneWidget);

        await tester.tap(boton);
        await tester.pumpAndSettle();

        expect(
          tester
              .widgetList<CheckboxListTile>(find.byType(CheckboxListTile))
              .every((c) => c.value == false),
          isTrue,
        );
        expect(find.text('Marcar todas'), findsOneWidget);
      });
    });

    testWidgets('si falta una, sigue diciendo Marcar todas y marca las demás', (
      tester,
    ) async {
      await conMockHttp(_Servidor().responder, () async {
        await _abrirFormulario(tester, _SelectorFalso());

        await tester.tap(find.byType(CheckboxListTile).first);
        await tester.pumpAndSettle();

        expect(find.text('Marcar todas'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('marcar-todos-equipos')));
        await tester.pumpAndSettle();

        expect(find.text('Desmarcar todas'), findsOneWidget);
      });
    });

    testWidgets('en categorías: igual', (tester) async {
      await conMockHttp(_Servidor().responder, () async {
        await _abrirFormulario(tester, _SelectorFalso());

        await tester.tap(find.text('Categorías'));
        await tester.pumpAndSettle();

        final boton = find.byKey(const ValueKey('marcar-todas-categorias'));

        // Alevín e Infantil
        expect(
          tester.widgetList<CheckboxListTile>(find.byType(CheckboxListTile)),
          hasLength(2),
        );

        await tester.tap(boton);
        await tester.pumpAndSettle();

        expect(
          tester
              .widgetList<CheckboxListTile>(find.byType(CheckboxListTile))
              .every((c) => c.value == true),
          isTrue,
        );
        expect(find.text('Desmarcar todas'), findsOneWidget);

        await tester.tap(boton);
        await tester.pumpAndSettle();

        expect(
          tester
              .widgetList<CheckboxListTile>(find.byType(CheckboxListTile))
              .every((c) => c.value == false),
          isTrue,
        );
        expect(find.text('Marcar todas'), findsOneWidget);
      });
    });
  });

  group('el formulario con imágenes', () {
    testWidgets('se pueden añadir 3 imágenes y no la cuarta', (tester) async {
      await conMockHttp(_Servidor().responder, () async {
        final selector = _SelectorFalso();

        await _abrirFormulario(tester, selector);

        expect(find.text('Añadir imagen'), findsOneWidget);

        for (var i = 0; i < 3; i++) {
          await _anadirImagen(tester);
        }

        expect(find.byKey(const ValueKey('quitar-imagen-2')), findsOneWidget);
        expect(find.byKey(const ValueKey('quitar-imagen-3')), findsNothing);
        expect(find.text('Máximo 3 imágenes'), findsOneWidget);
        expect(tester.widget<OutlinedButton>(_anadir()).onPressed, isNull);

        // Tocar el botón desactivado no abre el selector
        await tester.tap(_anadir(), warnIfMissed: false);
        await tester.pumpAndSettle();

        expect(selector.llamadas, 3);

        // Quitar una libera el botón
        await tester.tap(find.byKey(const ValueKey('quitar-imagen-0')));
        await tester.pumpAndSettle();

        expect(find.text('Añadir imagen'), findsOneWidget);
        expect(tester.widget<OutlinedButton>(_anadir()).onPressed, isNotNull);
      });
    });

    testWidgets('si el selector da varias, solo caben hasta 3', (tester) async {
      await conMockHttp(_Servidor().responder, () async {
        final selector = _SelectorFalso()
          ..elegidas = (_) => [
            for (var i = 0; i < 5; i++)
              FicheroElegido(nombre: 'f$i.png', bytes: pngDePrueba),
          ];

        await _abrirFormulario(tester, selector);
        await _anadirImagen(tester);

        expect(find.byKey(const ValueKey('quitar-imagen-2')), findsOneWidget);
        expect(find.byKey(const ValueKey('quitar-imagen-3')), findsNothing);
      });
    });

    testWidgets('una ilegible o enorme avisa y se quita; las demás se añaden', (
      tester,
    ) async {
      await conMockHttp(_Servidor().responder, () async {
        final selector = _SelectorFalso()
          ..elegidas = (_) => [
            FicheroElegido(nombre: 'ilegible.heic', bytes: pngDePrueba),
            FicheroElegido(nombre: 'enorme.png', bytes: pngDePrueba),
            FicheroElegido(nombre: 'buena.png', bytes: pngDePrueba),
          ];

        await _abrirFormulario(tester, selector);
        await _anadirImagen(tester);

        expect(find.byKey(const ValueKey('quitar-imagen-0')), findsOneWidget);
        expect(find.byKey(const ValueKey('quitar-imagen-1')), findsNothing);
        expect(find.textContaining('ilegible.heic'), findsOneWidget);
        expect(find.textContaining('enorme.png'), findsOneWidget);
      });
    });

    testWidgets('en el modo privado no hay botón de imagen', (tester) async {
      await conMockHttp(_Servidor().responder, () async {
        await _abrirFormulario(tester, _SelectorFalso());

        expect(_anadir(), findsOneWidget);

        await tester.tap(find.text('Privado'));
        await tester.pumpAndSettle();

        expect(_anadir(), findsNothing);
        expect(find.text('Imágenes'), findsNothing);

        await tester.tap(find.text('Equipos'));
        await tester.pumpAndSettle();

        expect(_anadir(), findsOneWidget);
      });
    });

    testWidgets(
      'con imágenes se envía en multipart y se puede enviar sin texto',
      (tester) async {
        final servidor = _Servidor();

        await conMockHttp(servidor.responder, () async {
          await _abrirFormulario(tester, _SelectorFalso());

          await tester.enterText(find.byType(TextFormField).first, 'Fotos');
          await tester.tap(find.byType(CheckboxListTile).first);
          await tester.pumpAndSettle();
          await _anadirImagen(tester);
          await _anadirImagen(tester);

          await tester.tap(find.text('Guardar comunicación'));
          await tester.pumpAndSettle();

          expect(servidor.posts, hasLength(1));

          final post = servidor.posts.single;
          final cuerpo = utf8.decode(post.bodyBytes, allowMalformed: true);

          expect(
            post.headers['content-type'],
            startsWith('multipart/form-data'),
          );
          expect(post.headers['Authorization'], 'Bearer tok');
          expect(cuerpo, contains('name="datos"'));
          expect(RegExp('name="imagenes"').allMatches(cuerpo), hasLength(2));
          expect(cuerpo, contains('"titulo":"Fotos"'));
          expect(cuerpo, contains('"equipoIds":[1]'));
          expect(cuerpo, contains('"contenido":""'));

          // Enviada: el formulario se cierra
          expect(find.text('Nueva comunicación'), findsNothing);
        });
      },
    );

    testWidgets('sin imágenes se envía el JSON de siempre', (tester) async {
      final servidor = _Servidor();

      await conMockHttp(servidor.responder, () async {
        await _abrirFormulario(tester, _SelectorFalso());

        await tester.enterText(find.byType(TextFormField).first, 'Aviso');
        await tester.enterText(find.byType(TextFormField).at(1), 'Hola');
        await tester.tap(find.byType(CheckboxListTile).first);
        await tester.pumpAndSettle();

        await tester.tap(find.text('Guardar comunicación'));
        await tester.pumpAndSettle();

        final post = servidor.posts.single;

        expect(post.headers['content-type'], startsWith('application/json'));
        expect(jsonDecode(post.body)['contenido'], 'Hola');
      });
    });

    testWidgets('sin texto y sin imágenes sigue pidiendo el mensaje', (
      tester,
    ) async {
      final servidor = _Servidor();

      await conMockHttp(servidor.responder, () async {
        await _abrirFormulario(tester, _SelectorFalso());

        await tester.enterText(find.byType(TextFormField).first, 'Aviso');
        await tester.tap(find.byType(CheckboxListTile).first);
        await tester.pumpAndSettle();

        await tester.tap(find.text('Guardar comunicación'));
        await tester.pumpAndSettle();

        expect(find.text('El mensaje es obligatorio.'), findsOneWidget);
        expect(servidor.posts, isEmpty);
      });
    });

    testWidgets('mientras se envía no se puede enviar dos veces', (
      tester,
    ) async {
      final servidor = _Servidor()..bloqueoPost = Completer<void>();

      await conMockHttp(servidor.responder, () async {
        await _abrirFormulario(tester, _SelectorFalso());

        await tester.enterText(find.byType(TextFormField).first, 'Fotos');
        await tester.tap(find.byType(CheckboxListTile).first);
        await tester.pumpAndSettle();
        await _anadirImagen(tester);

        await tester.tap(find.text('Guardar comunicación'));
        await tester.pump();

        // Enviando: botón desactivado con indicador, y nada más se puede tocar
        expect(find.text('Guardando...'), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsWidgets);
        expect(tester.widget<OutlinedButton>(_anadir()).onPressed, isNull);

        await tester.tap(find.byType(FilledButton), warnIfMissed: false);
        await tester.pump();

        expect(servidor.posts, hasLength(1));

        servidor.bloqueoPost!.complete();
        await tester.pumpAndSettle();

        expect(servidor.posts, hasLength(1));
      });
    });

    testWidgets('si falla, el formulario sigue con todo lo puesto', (
      tester,
    ) async {
      final servidor = _Servidor()..estadoPost = 400;

      await conMockHttp(servidor.responder, () async {
        await _abrirFormulario(tester, _SelectorFalso());

        await tester.enterText(find.byType(TextFormField).first, 'Fotos');
        await tester.tap(find.byType(CheckboxListTile).first);
        await tester.pumpAndSettle();
        await _anadirImagen(tester);

        await tester.tap(find.text('Guardar comunicación'));
        await tester.pumpAndSettle();

        expect(find.text('Nueva comunicación'), findsOneWidget);
        expect(find.text('Fotos'), findsOneWidget);
        expect(find.byKey(const ValueKey('quitar-imagen-0')), findsOneWidget);
        expect(
          tester
              .widget<CheckboxListTile>(find.byType(CheckboxListTile).first)
              .value,
          isTrue,
        );
        expect(find.textContaining('Una imagen no es válida'), findsOneWidget);
        // Y se puede volver a intentar
        expect(
          tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
          isNotNull,
        );
      });
    });
  });

  group('el detalle con imágenes', () {
    testWidgets('con una imagen: arriba del todo y el texto debajo', (
      tester,
    ) async {
      final servidor = _Servidor()..comunicacion = _comunicacionJson(1);

      await conMockHttp(servidor.responder, () async {
        await _verDetalle(tester);

        final imagen = find.byKey(const ValueKey('imagen-unica'));

        expect(imagen, findsOneWidget);
        expect(find.byKey(const ValueKey('carrusel')), findsNothing);
        expect(find.byType(PageView), findsNothing);

        final titulo = find.text('Fotos del partido');
        final texto = find.text('Mirad qué goles');

        expect(
          tester.getTopLeft(imagen).dy,
          lessThan(tester.getTopLeft(titulo).dy),
        );
        expect(
          tester.getTopLeft(titulo).dy,
          lessThan(tester.getTopLeft(texto).dy),
        );

        // A todo el ancho de la tarjeta y con la proporción del servidor (1600x900)
        final tamano = tester.getSize(imagen);

        expect(tamano.width, greaterThan(600));
        expect(tamano.width / tamano.height, closeTo(1600 / 900, 0.02));

        // Pide la miniatura de la tarjeta, con la sesión
        final peticion = servidor.peticiones.firstWhere(
          (r) => r.url.path.contains('/imagenes/71'),
        );

        expect(peticion.url.queryParameters['ancho'], '1080');
        expect(peticion.headers['Authorization'], 'Bearer tok');
      });
    });

    testWidgets('con tres: un carrusel con puntos', (tester) async {
      final servidor = _Servidor()..comunicacion = _comunicacionJson(3);

      await conMockHttp(servidor.responder, () async {
        await _verDetalle(tester);

        final carrusel = find.byKey(const ValueKey('carrusel'));

        expect(carrusel, findsOneWidget);
        expect(find.byType(PageView), findsOneWidget);
        expect(find.byKey(const ValueKey('imagen-unica')), findsNothing);

        for (var i = 0; i < 3; i++) {
          expect(find.byKey(ValueKey('punto-$i')), findsOneWidget);
        }

        expect(
          tester.getTopLeft(carrusel).dy,
          lessThan(tester.getTopLeft(find.text('Fotos del partido')).dy),
        );

        // Deslizar a la segunda imagen mueve el punto activo
        Color? color(int i) =>
            ((tester.widget<Container>(
                      find.byKey(ValueKey('punto-$i')),
                    )).decoration
                    as BoxDecoration)
                .color;

        final primero = color(0);

        await tester.drag(find.byType(PageView), const Offset(-500, 0));
        await tester.pumpAndSettle();

        expect(color(1), primero);
        expect(color(0), isNot(primero));
      });
    });

    testWidgets('al tocarla se abre a pantalla completa y se cierra con la X', (
      tester,
    ) async {
      final servidor = _Servidor()..comunicacion = _comunicacionJson(2);

      await conMockHttp(servidor.responder, () async {
        await _verDetalle(tester);

        await tester.tap(find.byType(PageView));
        await tester.pumpAndSettle();

        expect(find.byType(InteractiveViewer), findsWidgets);
        expect(find.byKey(const ValueKey('cerrar-visor')), findsOneWidget);
        expect(find.text('1 / 2'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('cerrar-visor')));
        await tester.pumpAndSettle();

        expect(find.byType(InteractiveViewer), findsNothing);
        expect(find.text('Fotos del partido'), findsOneWidget);
      });
    });

    testWidgets('si la imagen falla, icono de imagen rota y Reintentar', (
      tester,
    ) async {
      final servidor = _Servidor()
        ..comunicacion = _comunicacionJson(1)
        ..estadoImagen = 500;

      await conMockHttp(servidor.responder, () async {
        await _verDetalle(tester);

        expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
        expect(find.text('Reintentar'), findsOneWidget);

        // Al reintentar, ya carga
        servidor.estadoImagen = 200;

        await tester.tap(find.text('Reintentar'));
        await tester.pumpAndSettle();

        expect(find.text('Reintentar'), findsNothing);
        expect(find.byIcon(Icons.broken_image_outlined), findsNothing);
      });
    });

    testWidgets('una comunicación sin imágenes se ve como siempre', (
      tester,
    ) async {
      final servidor = _Servidor()..comunicacion = _comunicacionJson(0);

      await conMockHttp(servidor.responder, () async {
        await _verDetalle(tester);

        expect(find.byKey(const ValueKey('imagen-unica')), findsNothing);
        expect(find.byKey(const ValueKey('carrusel')), findsNothing);
        expect(find.text('Mirad qué goles'), findsOneWidget);
        expect(
          servidor.peticiones.where((r) => r.url.path.contains('/imagenes/')),
          isEmpty,
        );
      });
    });
  });

  group('el modelo', () {
    test('lee las imágenes por orden y sin ellas queda vacía', () {
      final json = _comunicacionJson(3);

      (json['imagenes'] as List).shuffle();

      final modelo = ComunicacionModel.fromJson(json);

      expect(modelo.imagenes.map((i) => i.orden), [1, 2, 3]);
      expect(modelo.imagenes.first.id, 71);
      expect(modelo.imagenes.first.proporcion, closeTo(16 / 9, 0.001));
      expect(
        ComunicacionModel.fromJson(_comunicacionJson(0)).imagenes,
        isEmpty,
      );

      final sinClave = _comunicacionJson(0)..remove('imagenes');

      expect(ComunicacionModel.fromJson(sinClave).imagenes, isEmpty);
    });
  });

  group('reducir imágenes en el móvil', () {
    Future<Uint8List> pngDe(int ancho, int alto) async {
      final grabadora = ui.PictureRecorder();
      final lienzo = ui.Canvas(grabadora);

      lienzo.drawRect(
        Rect.fromLTWH(0, 0, ancho.toDouble(), alto.toDouble()),
        ui.Paint()..color = const Color(0xFF3366CC),
      );

      final imagen = await grabadora.endRecording().toImage(ancho, alto);
      final datos = await imagen.toByteData(format: ui.ImageByteFormat.png);

      return datos!.buffer.asUint8List();
    }

    Future<ui.Image> decodificar(Uint8List bytes) async {
      final codec = await ui.instantiateImageCodec(bytes);

      return (await codec.getNextFrame()).image;
    }

    testWidgets('una grande se reduce a 1600 px de lado mayor', (tester) async {
      await tester.runAsync(() async {
        final grande = await pngDe(3200, 1600);

        final adjunta = await const ProcesadorImagenesSistema().preparar(
          FicheroElegido(nombre: 'IMG_1.HEIC', bytes: grande),
        );

        final imagen = await decodificar(adjunta.bytes);

        expect(imagen.width, 1600);
        expect(imagen.height, 800);
        expect(adjunta.nombre, 'IMG_1.png');
        expect(adjunta.bytes.length, lessThanOrEqualTo(8 * 1024 * 1024));
      });
    });

    testWidgets('una vertical grande se reduce por el alto', (tester) async {
      await tester.runAsync(() async {
        final alta = await pngDe(1000, 3000);

        final adjunta = await const ProcesadorImagenesSistema().preparar(
          FicheroElegido(nombre: 'a.png', bytes: alta),
        );

        final imagen = await decodificar(adjunta.bytes);

        expect(imagen.height, 1600);
        expect(imagen.width, closeTo(533, 1));
      });
    });

    testWidgets('una que ya cabe se envía tal cual', (tester) async {
      await tester.runAsync(() async {
        final pequena = await pngDe(400, 300);

        final adjunta = await const ProcesadorImagenesSistema().preparar(
          FicheroElegido(nombre: 'a.png', bytes: pequena),
        );

        expect(adjunta.bytes, pequena);
      });
    });

    testWidgets('lo que no es una imagen es ilegible', (tester) async {
      await tester.runAsync(() async {
        await expectLater(
          const ProcesadorImagenesSistema().preparar(
            FicheroElegido(
              nombre: 'a.jpg',
              bytes: Uint8List.fromList(utf8.encode('no soy una imagen')),
            ),
          ),
          throwsA(isA<ImagenNoLegibleException>()),
        );
      });
    });
  });
}
