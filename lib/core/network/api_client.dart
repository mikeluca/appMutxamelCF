import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../../features/auth/services/auth_manager.dart';
import '../../features/auth/services/auth_session.dart';
import '../config/app_config.dart';

/// Excepción lanzada ante cualquier fallo de una llamada a la API
/// (red, timeout, respuesta de error del backend...).
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  /// El cuerpo JSON de la respuesta de error si lo había (p. ej. el "codigo" y la hora
  /// del último recordatorio de un 429); null en otro caso.
  final dynamic datos;

  const ApiException(this.message, {this.statusCode, this.datos});

  @override
  String toString() => message;
}

enum _HttpMethod { get, post, put, patch, delete }

/// Cliente HTTP centralizado: añade cabeceras (incluido el token de sesión),
/// aplica un timeout, decodifica el JSON de la respuesta y traduce
/// los fallos de red/HTTP a [ApiException] de forma consistente.
class ApiClient {
  ApiClient._();

  static const Map<String, String> jsonHeaders = {'Accept': 'application/json'};

  static String get baseUrl => AppConfig.apiBaseUrl;

  static const Duration _timeout = Duration(seconds: 15);

  /// Subir un fichero y que el servidor lo procese tarda más que una consulta.
  static const Duration _timeoutSubida = Duration(seconds: 90);

  /// [headers] añade cabeceras (p. ej. Accept-Language) a las de siempre.
  static Future<dynamic> get(
    String path, {
    bool autenticado = false,
    Map<String, String>? headers,
  }) {
    return _enviar(
      _HttpMethod.get,
      path,
      autenticado: autenticado,
      headers: headers,
    );
  }

  /// GET que devuelve el cuerpo tal cual (una imagen, por ejemplo) en vez de
  /// decodificar JSON. Los errores se traducen igual que en [get].
  static Future<Uint8List> getBytes(
    String path, {
    bool autenticado = false,
  }) async {
    final cabeceras = <String, String>{};

    if (autenticado) {
      final token = await AuthSession.obtenerToken();

      if (token == null || token.isEmpty) {
        throw const ApiException('No hay una sesión activa.');
      }

      cabeceras['Authorization'] = 'Bearer $token';
    }

    http.Response response;

    try {
      response = await http
          .get(Uri.parse('$baseUrl$path'), headers: cabeceras)
          .timeout(_timeout);
    } on TimeoutException {
      throw const ApiException('El servidor no responde. Inténtalo de nuevo.');
    } on SocketException {
      throw const ApiException('No hay conexión a internet.');
    } on http.ClientException catch (e) {
      throw ApiException('Error de red: ${e.message}');
    }

    if (response.statusCode == 401 && autenticado) {
      await AuthManager.cerrarSesion(desregistrarDispositivo: false);
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.bodyBytes;
    }

    throw ApiException(
      _extraerMensaje(_texto(response)) ??
          'Error en la petición (${response.statusCode}).',
      statusCode: response.statusCode,
      datos: _decodificar(_texto(response)),
    );
  }

  static Future<dynamic> post(
    String path, {
    Object? body,
    bool autenticado = false,
  }) {
    return _enviar(
      _HttpMethod.post,
      path,
      body: body,
      autenticado: autenticado,
    );
  }

  /// Sube un fichero (multipart/form-data, campo [campo]) y decodifica la respuesta JSON como [post]. El tiempo
  /// máximo es mayor: el servidor lee y procesa el fichero antes de contestar. Los errores se traducen igual que en
  /// [post] (el [ApiException.message] es el texto del servidor).
  static Future<dynamic> postArchivo(
    String path, {
    required String campo,
    required List<int> bytes,
    required String nombreArchivo,
    bool autenticado = false,
  }) async {
    final cabeceras = <String, String>{...jsonHeaders};

    if (autenticado) {
      final token = await AuthSession.obtenerToken();

      if (token == null || token.isEmpty) {
        throw const ApiException('No hay una sesión activa.');
      }

      cabeceras['Authorization'] = 'Bearer $token';
    }

    final peticion = http.MultipartRequest('POST', Uri.parse('$baseUrl$path'))
      ..headers.addAll(cabeceras)
      ..files.add(
        http.MultipartFile.fromBytes(campo, bytes, filename: nombreArchivo),
      );

    http.Response response;

    try {
      final respuesta = await peticion.send().timeout(_timeoutSubida);

      response = await http.Response.fromStream(respuesta);
    } on TimeoutException {
      throw const ApiException('El servidor no responde. Inténtalo de nuevo.');
    } on SocketException {
      throw const ApiException('No hay conexión a internet.');
    } on http.ClientException catch (e) {
      throw ApiException('Error de red: ${e.message}');
    }

    return _resolver(response, autenticado: autenticado);
  }

  /// POST multipart/form-data con campos de texto ([campos]) y varios ficheros de un mismo [campoArchivos], como el
  /// alta de una comunicación con imágenes. Mismo tiempo máximo y traducción de errores que [postArchivo].
  static Future<dynamic> postMultipart(
    String path, {
    required Map<String, String> campos,
    required String campoArchivos,
    required List<({List<int> bytes, String nombre})> archivos,
    bool autenticado = false,
  }) async {
    final cabeceras = <String, String>{...jsonHeaders};

    if (autenticado) {
      final token = await AuthSession.obtenerToken();

      if (token == null || token.isEmpty) {
        throw const ApiException('No hay una sesión activa.');
      }

      cabeceras['Authorization'] = 'Bearer $token';
    }

    final peticion = http.MultipartRequest('POST', Uri.parse('$baseUrl$path'))
      ..headers.addAll(cabeceras)
      ..fields.addAll(campos);

    for (final archivo in archivos) {
      peticion.files.add(
        http.MultipartFile.fromBytes(
          campoArchivos,
          archivo.bytes,
          filename: archivo.nombre,
        ),
      );
    }

    http.Response response;

    try {
      final respuesta = await peticion.send().timeout(_timeoutSubida);

      response = await http.Response.fromStream(respuesta);
    } on TimeoutException {
      throw const ApiException('El servidor no responde. Inténtalo de nuevo.');
    } on SocketException {
      throw const ApiException('No hay conexión a internet.');
    } on http.ClientException catch (e) {
      throw ApiException('Error de red: ${e.message}');
    }

    return _resolver(response, autenticado: autenticado);
  }

  static Future<dynamic> put(
    String path, {
    Object? body,
    bool autenticado = false,
  }) {
    return _enviar(_HttpMethod.put, path, body: body, autenticado: autenticado);
  }

  static Future<dynamic> patch(
    String path, {
    Object? body,
    bool autenticado = false,
  }) {
    return _enviar(
      _HttpMethod.patch,
      path,
      body: body,
      autenticado: autenticado,
    );
  }

  static Future<dynamic> delete(
    String path, {
    Object? body,
    bool autenticado = false,
  }) {
    return _enviar(
      _HttpMethod.delete,
      path,
      body: body,
      autenticado: autenticado,
    );
  }

  static Future<dynamic> _enviar(
    _HttpMethod metodo,
    String path, {
    Object? body,
    bool autenticado = false,
    Map<String, String>? headers,
  }) async {
    final cabeceras = <String, String>{...jsonHeaders, ...?headers};

    if (body != null) {
      cabeceras['Content-Type'] = 'application/json';
    }

    if (autenticado) {
      final token = await AuthSession.obtenerToken();

      if (token == null || token.isEmpty) {
        throw const ApiException('No hay una sesión activa.');
      }

      cabeceras['Authorization'] = 'Bearer $token';
    }

    final uri = Uri.parse('$baseUrl$path');
    final bodyJson = body == null ? null : jsonEncode(body);

    http.Response response;

    try {
      switch (metodo) {
        case _HttpMethod.get:
          response = await http.get(uri, headers: cabeceras).timeout(_timeout);
          break;
        case _HttpMethod.post:
          response = await http
              .post(uri, headers: cabeceras, body: bodyJson)
              .timeout(_timeout);
          break;
        case _HttpMethod.put:
          response = await http
              .put(uri, headers: cabeceras, body: bodyJson)
              .timeout(_timeout);
          break;
        case _HttpMethod.patch:
          response = await http
              .patch(uri, headers: cabeceras, body: bodyJson)
              .timeout(_timeout);
          break;
        case _HttpMethod.delete:
          response = await http
              .delete(uri, headers: cabeceras, body: bodyJson)
              .timeout(_timeout);
          break;
      }
    } on TimeoutException {
      throw const ApiException('El servidor no responde. Inténtalo de nuevo.');
    } on SocketException {
      throw const ApiException('No hay conexión a internet.');
    } on http.ClientException catch (e) {
      throw ApiException('Error de red: ${e.message}');
    }

    return _resolver(response, autenticado: autenticado);
  }

  /// La respuesta ya recibida: 401 (sesión caducada), 2xx (JSON decodificado) o el error del servidor.
  static Future<dynamic> _resolver(
    http.Response response, {
    required bool autenticado,
  }) async {
    if (response.statusCode == 401) {
      if (autenticado) {
        // N-01: el token ya no es válido, así que el backend tampoco
        // aceptaría el DELETE de desregistro del dispositivo -- llamarlo
        // aquí con este mismo token provocaría otro 401 y una llamada
        // recursiva a cerrarSesion() sin fin. Se purga solo la sesión
        // local; el token FCM quedará huérfano hasta el próximo
        // registrarDispositivoActual() (login) o hasta que Firebase lo
        // renueve.
        await AuthManager.cerrarSesion(desregistrarDispositivo: false);
      }

      throw ApiException(
        _extraerMensaje(_texto(response)) ??
            'La sesión ha caducado o no es válida.',
        statusCode: 401,
      );
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final texto = _texto(response);

      if (texto.isEmpty) {
        return null;
      }

      try {
        return jsonDecode(texto);
      } on FormatException {
        throw const ApiException('Respuesta inesperada del servidor.');
      }
    }

    throw ApiException(
      _extraerMensaje(_texto(response)) ??
          'Error en la petición (${response.statusCode}).',
      statusCode: response.statusCode,
      datos: _decodificar(_texto(response)),
    );
  }

  /// El cuerpo de la respuesta como texto, siempre en UTF-8: el paquete http decide la codificación por el charset de
  /// Content-Type (y sin él, Latin-1), y el servidor manda `application/json` sin charset. Las tildes no dependen de eso.
  static String _texto(http.Response response) =>
      utf8.decode(response.bodyBytes, allowMalformed: true);

  static dynamic _decodificar(String body) {
    try {
      return jsonDecode(body);
    } catch (_) {
      return null;
    }
  }

  static String? _extraerMensaje(String body) {
    if (body.trim().isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(body);

      if (decoded is String && decoded.trim().isNotEmpty) {
        return decoded;
      }

      if (decoded is Map<String, dynamic>) {
        for (final clave in ['message', 'mensaje', 'error']) {
          final valor = decoded[clave];

          if (valor is String && valor.trim().isNotEmpty) {
            return valor;
          }
        }

        // Errores de validación del backend: {"campo": "mensaje", ...}.
        final valoresTexto = decoded.values.whereType<String>().where(
          (valor) => valor.trim().isNotEmpty,
        );

        if (valoresTexto.isNotEmpty) {
          return valoresTexto.join('\n');
        }
      }
    } catch (_) {
      // El backend puede devolver directamente texto plano.
    }

    return body.trim().isEmpty ? null : body.trim();
  }
}
