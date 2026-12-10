import 'dart:convert';

import 'package:app_mutxamel_cf/core/widget/avatar_club.dart';
import 'package:app_mutxamel_cf/features/auth/models/comunicacion_model.dart';
import 'package:app_mutxamel_cf/features/auth/models/login_response.dart';
import 'package:app_mutxamel_cf/features/auth/models/mensaje_conversacion_model.dart';
import 'package:app_mutxamel_cf/features/auth/pages/chat_privado_page.dart';
import 'package:app_mutxamel_cf/features/auth/pages/comunicacion_detail_page.dart';
import 'package:app_mutxamel_cf/features/auth/pages/comunicaciones_page.dart';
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

/// Los avisos firmados por el club (sin autor): el servidor manda autorNombre "Mutxamel CF", autorRol "CLUB",
/// usuarioAutorId 0 y delClub. Se ven con el escudo del club, sin rol de persona, y no se pueden reportar ni responder.
Map<String, dynamic> _avisoDelClubJson({bool conDelClub = true}) => {
  'id': 50,
  'tipo': 'PRIVADA',
  'titulo': 'Sin entrenamiento',
  'contenido': 'Alevín A: no hay entrenamiento el 08/12 (Inmaculada).',
  'usuarioAutorId': 0,
  'autorNombre': 'Mutxamel CF',
  'autorRol': 'CLUB',
  if (conDelClub) 'delClub': true,
  'fechaPublicacion': '2026-12-01T10:00:00',
  'activa': 1,
};

Map<String, dynamic> _avisoNormalJson() => {
  'id': 51,
  'tipo': 'GRUPAL',
  'titulo': 'Aviso del míster',
  'contenido': 'Mañana se entrena a las 18:00.',
  'usuarioAutorId': 9,
  'autorNombre': 'Luis Mora',
  'autorRol': 'ENTRENADOR',
  'fechaPublicacion': '2026-12-01T09:00:00',
  'activa': 1,
};

Future<void> _pintar(WidgetTester tester, Widget pagina) async {
  tester.view.physicalSize = const Size(800, 2000);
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

  setUp(() async {
    FlutterSecureStoragePlatform.instance = TestFlutterSecureStoragePlatform(
      <String, String>{},
    );

    await AuthSession.guardarSesion(
      LoginResponse(
        token: 'tok',
        usuarioId: 1,
        email: 'a@a.com',
        roles: const ['FAMILIAR'],
      ),
    );
  });

  group('el modelo', () {
    test(
      'delClub: viene delClub, el rol es CLUB, o el id es 0 con el nombre del club',
      () {
        expect(ComunicacionModel.fromJson(_avisoDelClubJson()).delClub, isTrue);

        final soloRol = _avisoDelClubJson(conDelClub: false)
          ..['usuarioAutorId'] = 5;

        expect(ComunicacionModel.fromJson(soloRol).delClub, isTrue);

        final soloId = _avisoDelClubJson(conDelClub: false)..remove('autorRol');

        expect(ComunicacionModel.fromJson(soloId).delClub, isTrue);

        // Id 0 pero con otro nombre: no es el club
        final otro = _avisoDelClubJson(conDelClub: false)
          ..remove('autorRol')
          ..['autorNombre'] = 'Otro';

        expect(ComunicacionModel.fromJson(otro).delClub, isFalse);
        expect(ComunicacionModel.fromJson(_avisoNormalJson()).delClub, isFalse);
      },
    );

    test(
      'un mensaje del club (autorId 0 o delClub) se marca como del club',
      () {
        final json = {
          'id': 1,
          'contenido': 'x',
          'autorId': 0,
          'esMia': false,
          'leida': true,
        };

        expect(MensajeConversacionModel.fromJson(json).delClub, isTrue);
        expect(
          MensajeConversacionModel.fromJson({...json, 'autorId': 7}).delClub,
          isFalse,
        );
      },
    );
  });

  group('el detalle', () {
    testWidgets(
      'un aviso del club: "Mutxamel CF", el escudo y sin botón de reportar',
      (tester) async {
        await conMockHttp(
          (request) async =>
              http.Response(jsonEncode(_avisoDelClubJson()), 200),
          () => _pintar(
            tester,
            const ComunicacionDetallePage(comunicacionId: 50),
          ),
        );

        expect(find.byType(AvatarClub), findsOneWidget);
        expect(find.text('Mutxamel CF'), findsOneWidget);
        expect(find.text('Sin entrenamiento'), findsOneWidget);
        expect(find.byIcon(Icons.flag_outlined), findsNothing);
        // Sin el icono de campana de una persona
        expect(find.byIcon(Icons.notifications), findsNothing);
      },
    );

    testWidgets(
      'una comunicación normal sigue igual: campana y botón de reportar',
      (tester) async {
        await conMockHttp(
          (request) async => http.Response(jsonEncode(_avisoNormalJson()), 200),
          () => _pintar(
            tester,
            const ComunicacionDetallePage(comunicacionId: 51),
          ),
        );

        expect(find.byType(AvatarClub), findsNothing);
        expect(find.byIcon(Icons.notifications), findsOneWidget);
        expect(find.byIcon(Icons.flag_outlined), findsOneWidget);
        expect(find.text('Aviso del míster'), findsOneWidget);
      },
    );
  });

  group('la lista de conversaciones', () {
    http.Response responder(
      http.Request r,
      List<Map<String, dynamic>> conversaciones,
    ) {
      final ruta = r.url.path;

      if (ruta.endsWith('/app/perfil')) {
        return http.Response(
          jsonEncode({
            'usuarioId': 1,
            'email': 'a@a.com',
            'roles': ['FAMILIAR'],
            'jugadores': [],
            'equipos': [],
          }),
          200,
        );
      }

      if (ruta.endsWith('/comunicaciones/conversaciones')) {
        return http.Response(jsonEncode(conversaciones), 200);
      }

      return http.Response(jsonEncode([]), 200);
    }

    testWidgets(
      'el hilo del club lleva el escudo, "Mutxamel CF" y sin rol; el de una persona, como siempre',
      (tester) async {
        final club = {
          ..._avisoDelClubJson(),
          'contraparteId': 0,
          'contraparteNombre': 'Mutxamel CF',
          'contraparteRol': 'CLUB',
          'noLeidos': 1,
        };
        final persona = {
          'id': 60,
          'tipo': 'PRIVADA',
          'contenido': 'Hola, soy el míster',
          'usuarioAutorId': 9,
          'autorNombre': 'Luis Mora',
          'autorRol': 'ENTRENADOR',
          'contraparteId': 9,
          'contraparteNombre': 'Luis Mora',
          'contraparteRol': 'ENTRENADOR',
          'fechaPublicacion': '2026-12-01T08:00:00',
          'activa': 1,
        };

        await conMockHttp(
          (request) async => responder(request, [club, persona]),
          () => _pintar(tester, const ComunicacionesPage()),
        );

        // Una sola conversación con el escudo (la del club); la de la persona, con su rol
        expect(find.byType(AvatarClub), findsOneWidget);
        expect(find.text('Mutxamel CF'), findsOneWidget);
        expect(find.text('CLUB'), findsNothing);
        expect(find.text('Luis Mora'), findsOneWidget);
        expect(find.text('ENTRENADOR'), findsOneWidget);
      },
    );
  });

  group('el chat', () {
    testWidgets(
      'el hilo del club es de solo lectura: sin caja de envío ni reportar',
      (tester) async {
        await conMockHttp(
          (request) async => http.Response(
            jsonEncode([
              {
                'id': 50,
                'contenido': 'No hay entrenamiento el 08/12',
                'fecha': '2026-12-01T10:00:00',
                'autorId': 0,
                'esMia': false,
                'leida': true,
                'delClub': true,
              },
            ]),
            200,
          ),
          () => _pintar(
            tester,
            const ChatPrivadoPage(
              contraparteId: 0,
              contraparteNombre: 'Mutxamel CF',
              contraparteRol: 'CLUB',
              delClub: true,
            ),
          ),
        );

        expect(find.byType(AvatarClub), findsOneWidget);
        expect(find.text('Mutxamel CF'), findsOneWidget);
        expect(find.text('CLUB'), findsNothing);
        expect(find.text('No hay entrenamiento el 08/12'), findsOneWidget);
        expect(find.byType(TextField), findsNothing);
        expect(find.byIcon(Icons.send), findsNothing);
        expect(find.byIcon(Icons.flag_outlined), findsNothing);
      },
    );

    testWidgets(
      'el chat con una persona conserva la caja de envío y el reportar',
      (tester) async {
        await conMockHttp(
          (request) async => http.Response(
            jsonEncode([
              {
                'id': 60,
                'contenido': 'Hola',
                'fecha': '2026-12-01T10:00:00',
                'autorId': 9,
                'esMia': false,
                'leida': true,
              },
            ]),
            200,
          ),
          () => _pintar(
            tester,
            const ChatPrivadoPage(
              contraparteId: 9,
              contraparteNombre: 'Luis Mora',
              contraparteRol: 'ENTRENADOR',
            ),
          ),
        );

        expect(find.byType(AvatarClub), findsNothing);
        expect(find.byType(TextField), findsOneWidget);
        expect(find.byIcon(Icons.flag_outlined), findsOneWidget);
      },
    );
  });
}
