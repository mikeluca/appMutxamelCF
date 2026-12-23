import '../../../core/network/api_client.dart';
import '../models/match_model.dart';
import '../models/partido_estadisticas_model.dart';

class MatchService {
  Future<MatchModel?> obtenerResultadoPrimerEquipo() async {
    try {
      final data = await ApiClient.get('/public/resultados/primer-equipo');

      return MatchModel.fromJson(data as Map<String, dynamic>);
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        return null;
      }

      rethrow;
    }
  }

  Future<List<MatchModel>> obtenerResultados() async {
    final data = await ApiClient.get('/public/resultados') as List<dynamic>;

    return data
        .map((json) => MatchModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<MatchModel>> obtenerUltimosPorEquipoId(
    int equipoId, {
    int limite = 5,
  }) async {
    final data =
        await ApiClient.get(
              '/public/partidos?equipoId=$equipoId&limite=$limite',
            )
            as List<dynamic>;

    return data
        .map((json) => MatchModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<MatchModel>> obtenerUltimosPorEquipoNombre(
    String equipoNombre, {
    int limite = 5,
  }) async {
    final equipoCodificado = Uri.encodeQueryComponent(equipoNombre);

    final data =
        await ApiClient.get(
              '/public/partidos?equipo=$equipoCodificado&limite=$limite',
            )
            as List<dynamic>;

    return data
        .map((json) => MatchModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Partidos de un equipo que todavía no tienen convocatoria asociada,
  /// para el selector de "crear convocatoria a partir de un partido
  /// existente".
  ///
  /// Si se indica [incluirPartidoId] (al editar una convocatoria ya
  /// existente), ese partido se incluye en el listado aunque ya tenga
  /// convocatoria, para que siga siendo seleccionable.
  Future<List<MatchModel>> obtenerPartidosSinConvocatoria(
    int equipoId, {
    int? incluirPartidoId,
  }) async {
    final query = StringBuffer(
      '/app/partidos/sin-convocatoria?equipoId=$equipoId',
    );

    if (incluirPartidoId != null) {
      query.write('&incluirPartidoId=$incluirPartidoId');
    }

    final data =
        await ApiClient.get(query.toString(), autenticado: true)
            as List<dynamic>;

    return data
        .map((json) => MatchModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<MatchModel> crearPartido({
    required int equipoId,
    required String rival,
    String? dia,
    String? hora,
    String? campo,
    String? resultado,
    String? tipo,
  }) async {
    final data = await ApiClient.post(
      '/app/partidos',
      autenticado: true,
      body: {
        'equipoId': equipoId,
        'rival': rival,
        'dia': dia,
        'hora': hora,
        'campo': campo,
        'resultado': resultado,
        'tipo': tipo,
      },
    );

    return MatchModel.fromJson(data as Map<String, dynamic>);
  }

  Future<MatchModel> actualizarPartido({
    required int partidoId,
    required int equipoId,
    required String rival,
    String? dia,
    String? hora,
    String? campo,
    String? resultado,
    String? tipo,
  }) async {
    final data = await ApiClient.put(
      '/app/partidos/$partidoId',
      autenticado: true,
      body: {
        'equipoId': equipoId,
        'rival': rival,
        'dia': dia,
        'hora': hora,
        'campo': campo,
        'resultado': resultado,
        'tipo': tipo,
      },
    );

    return MatchModel.fromJson(data as Map<String, dynamic>);
  }

  /// Marca el partido como suspendido (POST /app/partidos/{id}/suspender). [motivo] opcional (máx. 200); con [avisar]
  /// el servidor notifica al equipo. Un 400 o 403 trae su mensaje en la [ApiException].
  Future<MatchModel> suspenderPartido({
    required int partidoId,
    String? motivo,
    bool avisar = false,
  }) async {
    final limpio = motivo?.trim();

    final data = await ApiClient.post(
      '/app/partidos/$partidoId/suspender',
      autenticado: true,
      body: {
        'motivo': limpio == null || limpio.isEmpty ? null : limpio,
        'avisar': avisar,
      },
    );

    return MatchModel.fromJson(data as Map<String, dynamic>);
  }

  /// Quita la suspensión (DELETE /app/partidos/{id}/suspender).
  Future<MatchModel> quitarSuspension(int partidoId) async {
    final data = await ApiClient.delete(
      '/app/partidos/$partidoId/suspender',
      autenticado: true,
    );

    return MatchModel.fromJson(data as Map<String, dynamic>);
  }

  Future<void> eliminarPartido(int partidoId) async {
    await ApiClient.delete('/app/partidos/$partidoId', autenticado: true);
  }

  /// Estadísticas actualmente guardadas de un partido (resultado y
  /// estadísticas por jugador). Si todavía no se ha introducido el
  /// resultado, se devuelve con golesFavor/golesContra a null y la lista
  /// de jugadores vacía.
  Future<PartidoEstadisticasModel> obtenerEstadisticas(int partidoId) async {
    final data = await ApiClient.get(
      '/app/partidos/$partidoId/estadisticas',
      autenticado: true,
    );

    return PartidoEstadisticasModel.fromJson(data as Map<String, dynamic>);
  }

  /// Introduce (o reemplaza por completo, si ya existían) el resultado
  /// numérico y las estadísticas por jugador de un partido ya jugado.
  /// [jugadores] debe cubrir exactamente la convocatoria del partido si
  /// existe, o la plantilla completa del equipo en caso contrario: el
  /// backend rechaza con un error cualquier jugador que falte, sobre o
  /// esté duplicado.
  Future<PartidoEstadisticasModel> guardarEstadisticas({
    required int partidoId,
    required int golesFavor,
    required int golesContra,
    required List<EstadisticaJugadorModel> jugadores,
  }) async {
    final data = await ApiClient.put(
      '/app/partidos/$partidoId/estadisticas',
      autenticado: true,
      body: {
        'golesFavor': golesFavor,
        'golesContra': golesContra,
        'jugadores': jugadores.map((jugador) => jugador.toJson()).toList(),
      },
    );

    return PartidoEstadisticasModel.fromJson(data as Map<String, dynamic>);
  }
}
