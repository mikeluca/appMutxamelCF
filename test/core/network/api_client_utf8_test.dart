import 'dart:convert';

import 'package:app_mutxamel_cf/core/network/api_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import '../../support/http_test_helpers.dart';

/// Las respuestas del servidor se leen siempre como UTF-8, con o sin charset en Content-Type.
http.Response _bytes(String texto, int estado, String contentType) =>
    http.Response.bytes(
      utf8.encode(texto),
      estado,
      headers: {'content-type': contentType},
    );

void main() {
  group('ApiClient lee las respuestas en UTF-8', () {
    test(
      'application/json sin charset: "Canción" y "García" salen bien',
      () async {
        final datos = await conMockHttp(
          (request) async => _bytes(
            jsonEncode({
              'titulo': 'Canción del Mutxamel CF',
              'jugador': 'García',
            }),
            200,
            'application/json',
          ),
          () => ApiClient.get('/public/fanzone/cancion'),
        );

        expect(datos['titulo'], 'Canción del Mutxamel CF');
        expect(datos['jugador'], 'García');
      },
    );

    test('con charset=utf-8, igual', () async {
      final datos = await conMockHttp(
        (request) async => _bytes(
          jsonEncode({
            'titulo': 'Canción del Mutxamel CF',
            'jugador': 'García',
          }),
          200,
          'application/json;charset=utf-8',
        ),
        () => ApiClient.get('/public/fanzone/cancion'),
      );

      expect(datos['titulo'], 'Canción del Mutxamel CF');
      expect(datos['jugador'], 'García');
    });

    test(
      'aunque la cabecera no sea JSON ni lleve charset (el paquete http usaría Latin-1)',
      () async {
        final datos = await conMockHttp(
          (request) async =>
              _bytes(jsonEncode({'titulo': 'Canción'}), 200, 'text/plain'),
          () => ApiClient.get('/x'),
        );

        expect(datos['titulo'], 'Canción');
      },
    );

    test(
      'un 400 con {"mensaje": "La categoría no existe"} trae el mensaje con su tilde',
      () async {
        final error = await conMockHttp(
          (request) async => _bytes(
            jsonEncode({'mensaje': 'La categoría no existe'}),
            400,
            'application/json',
          ),
          () async {
            try {
              await ApiClient.get('/x');
            } on ApiException catch (e) {
              return e;
            }

            return null;
          },
        );

        expect(error, isNotNull);
        expect(error!.message, 'La categoría no existe');
        expect(error.statusCode, 400);
        expect(error.datos['mensaje'], 'La categoría no existe');
      },
    );

    test(
      'un error de texto plano (no JSON) también conserva las tildes',
      () async {
        final error = await conMockHttp(
          (request) async => _bytes(
            'Los avisos del club no se pueden reportar',
            400,
            'text/plain',
          ),
          () async {
            try {
              await ApiClient.get('/x');
            } on ApiException catch (e) {
              return e;
            }

            return null;
          },
        );

        expect(error!.message, 'Los avisos del club no se pueden reportar');
      },
    );

    test('bytes mal formados no rompen la lectura (allowMalformed)', () async {
      final error = await conMockHttp(
        (request) async => http.Response.bytes(
          [
            0x7B,
            0x22,
            0x6D,
            0x65,
            0x6E,
            0x73,
            0x61,
            0x6A,
            0x65,
            0x22,
            0x3A,
            0x22,
            0xFF,
            0x22,
            0x7D,
          ],
          400,
          headers: {'content-type': 'application/json'},
        ),
        () async {
          try {
            await ApiClient.get('/x');
          } on ApiException catch (e) {
            return e;
          }

          return null;
        },
      );

      expect(error, isNotNull);
      expect(error!.statusCode, 400);
    });
  });
}
