import 'dart:convert';
import 'dart:typed_data';

import '../../../core/network/api_client.dart';
import '../../../core/utils/imagenes_comunicacion.dart';
import '../models/comunicacion_model.dart';
import '../models/notificacion_model.dart';
import '../models/destinatario_comunicacion_model.dart';
import '../models/mensaje_conversacion_model.dart';

class ComunicacionService {
  ComunicacionService._();

  static Future<List<ComunicacionModel>> obtenerComunicaciones() async {
    final data =
        await ApiClient.get('/app/comunicaciones', autenticado: true)
            as List<dynamic>;

    return data
        .map((json) => ComunicacionModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  static Future<List<ComunicacionModel>> obtenerConversacionesPrivadas() async {
    final data =
        await ApiClient.get(
              '/app/comunicaciones/conversaciones',
              autenticado: true,
            )
            as List<dynamic>;

    return data
        .map((json) => ComunicacionModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  static Future<List<ComunicacionModel>> obtenerComunicacionesEnviadas() async {
    final data =
        await ApiClient.get('/app/comunicaciones/enviadas', autenticado: true)
            as List<dynamic>;

    return data
        .map((json) => ComunicacionModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  static Future<ComunicacionModel> obtenerComunicacionPorId(int id) async {
    try {
      final data = await ApiClient.get(
        '/app/comunicaciones/$id',
        autenticado: true,
      );

      return ComunicacionModel.fromJson(data as Map<String, dynamic>);
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        throw Exception('La comunicación no existe.');
      }

      rethrow;
    }
  }

  static Future<void> crearComunicacion({
    String? titulo,
    required String contenido,
    required List<int> equipoIds,
    required List<String> categorias,
    required List<int> destinatariosIds,
    List<ImagenAdjunta> imagenes = const [],
  }) async {
    final datos = {
      'titulo': titulo?.trim(),
      'contenido': contenido.trim(),
      'equipoIds': equipoIds,
      'categorias': categorias,
      'destinatariosIds': destinatariosIds,
    };

    try {
      if (imagenes.isEmpty) {
        // Sin imágenes, el JSON de siempre
        await ApiClient.post(
          '/app/comunicaciones',
          autenticado: true,
          body: datos,
        );
      } else {
        // Con imágenes: multipart, la parte "datos" con ese mismo JSON y una parte "imagenes" por imagen, en orden
        await ApiClient.postMultipart(
          '/app/comunicaciones',
          autenticado: true,
          campos: {'datos': jsonEncode(datos)},
          campoArchivos: 'imagenes',
          archivos: [
            for (final imagen in imagenes)
              (bytes: imagen.bytes, nombre: imagen.nombre),
          ],
        );
      }
    } on ApiException catch (e) {
      if (e.statusCode == 403) {
        throw Exception('No tienes permiso para crear esta comunicación.');
      }

      if (e.statusCode == 400) {
        throw Exception(e.message);
      }

      rethrow;
    }
  }

  /// Los bytes de una imagen de la comunicación, con la sesión. Solo en memoria: no se guarda en el móvil. Con [ancho],
  /// el servidor manda una miniatura de ese ancho.
  static Future<Uint8List> obtenerImagen(
    int comunicacionId,
    int imagenId, {
    int? ancho,
  }) {
    return ApiClient.getBytes(
      '/app/comunicaciones/$comunicacionId/imagenes/$imagenId'
      '${ancho == null ? '' : '?ancho=$ancho'}',
      autenticado: true,
    );
  }

  static Future<List<DestinatarioComunicacionModel>>
  obtenerDestinatariosDirectos() async {
    final data =
        await ApiClient.get(
              '/app/comunicaciones/destinatarios',
              autenticado: true,
            )
            as List<dynamic>;

    return data
        .map(
          (json) => DestinatarioComunicacionModel.fromJson(
            json as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  static Future<int> contarComunicacionesNoLeidas() async {
    final data = await ApiClient.get(
      '/app/notificaciones/comunicaciones/no-leidas/count',
      autenticado: true,
    );

    return data is int ? data : int.parse(data.toString());
  }

  static Future<List<NotificacionModel>> obtenerNotificaciones() async {
    final data =
        await ApiClient.get('/app/notificaciones', autenticado: true)
            as List<dynamic>;

    return data
        .map((json) => NotificacionModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  static Future<void> marcarNotificacionComoLeida(int notificacionId) async {
    await ApiClient.put(
      '/app/notificaciones/$notificacionId/leida',
      autenticado: true,
    );
  }

  /// Trae una página de la conversación con [otroUsuarioId], ordenada
  /// de más antiguo a más reciente dentro de esa página.
  ///
  /// Sin [antesId]: los últimos [limite] mensajes (los más recientes).
  /// Con [antesId]: los [limite] mensajes inmediatamente anteriores a
  /// ese id (para "cargar mensajes anteriores" al hacer scroll hacia
  /// arriba en el chat).
  static Future<List<MensajeConversacionModel>> obtenerConversacion(
    int otroUsuarioId, {
    int? antesId,
    int limite = 20,
  }) async {
    final params = <String>['limite=$limite'];

    if (antesId != null) {
      params.add('antesId=$antesId');
    }

    final data =
        await ApiClient.get(
              '/app/comunicaciones/conversacion/$otroUsuarioId'
              '?${params.join('&')}',
              autenticado: true,
            )
            as List<dynamic>;

    return data
        .map(
          (json) =>
              MensajeConversacionModel.fromJson(json as Map<String, dynamic>),
        )
        .toList();
  }

  /// Denuncia un mensaje o comunicación: el backend avisa al club por email.
  static Future<void> reportarComunicacion(
    int comunicacionId, {
    String? motivo,
  }) async {
    final motivoLimpio = motivo?.trim();

    await ApiClient.post(
      '/app/comunicaciones/$comunicacionId/reportar',
      autenticado: true,
      body: {
        if (motivoLimpio != null && motivoLimpio.isNotEmpty)
          'motivo': motivoLimpio,
      },
    );
  }

  static Future<void> marcarConversacionLeida(int otroUsuarioId) async {
    await ApiClient.put(
      '/app/comunicaciones/conversacion/$otroUsuarioId/leida',
      autenticado: true,
    );
  }
}
