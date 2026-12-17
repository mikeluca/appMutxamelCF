import '../../../core/network/api_client.dart';
import '../model/calendario_model.dart';
import '../model/horario_club_model.dart';
import '../model/horario_entrenamiento_model.dart';
import '../model/justificacion_falta_model.dart';
import '../model/sesion_entrenamiento_model.dart';
import '../model/temporada_model.dart';

/// Los lugares de siempre, por si el servidor no contesta (el servidor manda la lista buena en
/// `GET /api/app/lugares-entrenamiento`).
const List<String> lugaresPredefinidosPorDefecto = [
  'Polideportivo Mutxamel "Els Oms" Fútbol',
  'Polideportivo Mutxamel "Els Oms" Fútbol Sala',
  'Hogar Provincial de Alicante',
];

class CalendarioService {
  /// Temporada activa configurada por el club, o null si no hay
  /// ninguna marcada como activa (la vista que la use debe aplicar su
  /// propio valor de respaldo en ese caso).
  Future<TemporadaModel?> obtenerTemporadaActiva() async {
    try {
      final data = await ApiClient.get(
        '/app/temporadas/activa',
        autenticado: true,
      );

      if (data == null) return null;

      return TemporadaModel.fromJson(data as Map<String, dynamic>);
    } on ApiException catch (e) {
      if (e.statusCode == 404) return null;
      rethrow;
    }
  }

  String _formatearFecha(DateTime fecha) {
    final year = fecha.year.toString().padLeft(4, '0');
    final month = fecha.month.toString().padLeft(2, '0');
    final day = fecha.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  // ============================================================
  // CALENDARIO COMBINADO (sesiones + partidos)
  // ============================================================

  Future<CalendarioModel> obtenerCalendario({
    required int equipoId,
    required DateTime desde,
    required DateTime hasta,
    int? jugadorId,
  }) async {
    final data = await ApiClient.get(
      '/app/calendario?equipoId=$equipoId'
      '&desde=${_formatearFecha(desde)}'
      '&hasta=${_formatearFecha(hasta)}'
      '${jugadorId != null ? '&jugadorId=$jugadorId' : ''}',
      autenticado: true,
    );

    return CalendarioModel.fromJson(data as Map<String, dynamic>);
  }

  // ============================================================
  // HORARIOS SEMANALES DE ENTRENAMIENTO
  // ============================================================

  Future<List<HorarioEntrenamientoModel>> obtenerHorarios(int equipoId) async {
    final data =
        await ApiClient.get(
              '/app/horarios-entrenamiento?equipoId=$equipoId',
              autenticado: true,
            )
            as List<dynamic>;

    return data
        .map(
          (item) =>
              HorarioEntrenamientoModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  Future<HorarioEntrenamientoModel> crearHorario({
    required int equipoId,
    required int diaSemana,
    required String hora,
    String? horaFin,
    String? lugar,
    String? observaciones,
  }) async {
    final data = await ApiClient.post(
      '/app/horarios-entrenamiento',
      autenticado: true,
      body: {
        'equipoId': equipoId,
        'diaSemana': diaSemana,
        'hora': hora,
        'horaFin': horaFin,
        'lugar': lugar,
        'observaciones': observaciones,
      },
    );

    return HorarioEntrenamientoModel.fromJson(data as Map<String, dynamic>);
  }

  Future<HorarioEntrenamientoModel> actualizarHorario({
    required int horarioId,
    required int diaSemana,
    required String hora,
    String? horaFin,
    String? lugar,
    String? observaciones,
    required bool activo,
  }) async {
    final data = await ApiClient.put(
      '/app/horarios-entrenamiento/$horarioId',
      autenticado: true,
      body: {
        'diaSemana': diaSemana,
        'hora': hora,
        'horaFin': horaFin,
        'lugar': lugar,
        'observaciones': observaciones,
        'activo': activo,
      },
    );

    return HorarioEntrenamientoModel.fromJson(data as Map<String, dynamic>);
  }

  /// Los lugares predefinidos del desplegable (los manda el servidor; sin red, la app usa los tres de siempre).
  Future<List<String>> obtenerLugaresPredefinidos() async {
    try {
      final data = await ApiClient.get(
        '/app/lugares-entrenamiento',
        autenticado: true,
      );
      final lista = (data as Map<String, dynamic>)['predefinidos'] as List<dynamic>?;
      final lugares = [for (final l in lista ?? []) l.toString()];

      return lugares.isEmpty ? lugaresPredefinidosPorDefecto : lugares;
    } catch (_) {
      return lugaresPredefinidosPorDefecto;
    }
  }

  /// El horario de todo el club (coordinador y ADMIN_APP; el resto, 403). Sin temporada, la activa.
  Future<CuadranteClubModel> obtenerCuadranteClub({int? temporadaId}) async {
    final data = await ApiClient.get(
      '/app/horarios-entrenamiento/club'
      '${temporadaId != null ? '?temporadaId=$temporadaId' : ''}',
      autenticado: true,
    );

    return CuadranteClubModel.fromJson(data as Map<String, dynamic>);
  }

  Future<void> eliminarHorario(int horarioId) async {
    await ApiClient.delete(
      '/app/horarios-entrenamiento/$horarioId',
      autenticado: true,
    );
  }

  // ============================================================
  // SESIONES DE ENTRENAMIENTO
  // ============================================================

  Future<List<SesionEntrenamientoModel>> obtenerSesiones({
    required int equipoId,
    required DateTime desde,
    required DateTime hasta,
  }) async {
    final data =
        await ApiClient.get(
              '/app/sesiones-entrenamiento?equipoId=$equipoId'
              '&desde=${_formatearFecha(desde)}'
              '&hasta=${_formatearFecha(hasta)}',
              autenticado: true,
            )
            as List<dynamic>;

    return data
        .map(
          (item) =>
              SesionEntrenamientoModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  Future<SesionEntrenamientoModel> crearSesion({
    required int equipoId,
    required DateTime fecha,
    String? hora,
    String? horaFin,
    String? lugar,
    String? observaciones,
  }) async {
    final data = await ApiClient.post(
      '/app/sesiones-entrenamiento',
      autenticado: true,
      body: {
        'equipoId': equipoId,
        'fecha': _formatearFecha(fecha),
        'hora': hora,
        'horaFin': horaFin,
        'lugar': lugar,
        'observaciones': observaciones,
      },
    );

    return SesionEntrenamientoModel.fromJson(data as Map<String, dynamic>);
  }

  Future<SesionEntrenamientoModel> actualizarSesion({
    required int sesionId,
    String? hora,
    String? horaFin,
    String? lugar,
    String? observaciones,
  }) async {
    final data = await ApiClient.put(
      '/app/sesiones-entrenamiento/$sesionId',
      autenticado: true,
      body: {
        'hora': hora,
        'horaFin': horaFin,
        'lugar': lugar,
        'observaciones': observaciones,
      },
    );

    return SesionEntrenamientoModel.fromJson(data as Map<String, dynamic>);
  }

  Future<void> cancelarSesion(int sesionId, String motivo) async {
    await ApiClient.post(
      '/app/sesiones-entrenamiento/$sesionId/cancelar',
      autenticado: true,
      body: {'motivo': motivo},
    );
  }

  // ============================================================
  // JUSTIFICACIONES DE FALTA
  // ============================================================

  Future<JustificacionFaltaModel> justificarFalta({
    required int sesionId,
    required int jugadorId,
    String? motivo,
  }) async {
    final data = await ApiClient.post(
      '/app/sesiones-entrenamiento/$sesionId/justificaciones',
      autenticado: true,
      body: {'jugadorId': jugadorId, 'motivo': motivo},
    );

    return JustificacionFaltaModel.fromJson(data as Map<String, dynamic>);
  }

  /// Retira la justificación de falta del jugador (hasta la hora de inicio de
  /// la sesión; el backend lo comprueba).
  Future<void> retirarJustificacion({
    required int sesionId,
    required int jugadorId,
  }) async {
    await ApiClient.delete(
      '/app/sesiones-entrenamiento/$sesionId/justificaciones/$jugadorId',
      autenticado: true,
    );
  }

  /// Vista del entrenador: quién ha justificado su falta a una sesión.
  /// El backend devuelve 403 si quien llama no puede gestionar el equipo.
  Future<List<JustificacionFaltaModel>> obtenerJustificaciones(
    int sesionId,
  ) async {
    final data =
        await ApiClient.get(
              '/app/sesiones-entrenamiento/$sesionId/justificaciones',
              autenticado: true,
            )
            as List<dynamic>;

    return data
        .map(
          (item) =>
              JustificacionFaltaModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  // ============================================================
  // PARTIDOS (cancelación, compartida con la gestión de calendario)
  // ============================================================

  Future<void> cancelarPartido(int partidoId) async {
    await ApiClient.post(
      '/app/partidos/$partidoId/cancelar',
      autenticado: true,
    );
  }
}
