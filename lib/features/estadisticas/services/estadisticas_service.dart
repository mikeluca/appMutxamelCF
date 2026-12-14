import '../../../core/network/api_client.dart';
import '../models/estadisticas_model.dart';

/// Estadísticas públicas de la temporada (sin sesión). Todo se guarda solo en memoria mientras la app está abierta:
/// la lista de equipos con estadísticas, una vez por sesión (si falla, se vuelve a pedir la próxima vez), y las de cada
/// equipo unos minutos (el servidor ya las guarda 5).
class EstadisticasService {
  /// El servicio de toda la app (la lista de equipos se pide una sola vez por sesión).
  static final EstadisticasService compartido = EstadisticasService();

  static const Duration vigencia = Duration(minutes: 5);

  final DateTime Function() _ahora;

  EstadisticasService({DateTime Function()? ahora})
    : _ahora = ahora ?? DateTime.now;

  Future<List<EquipoEstadisticas>>? _equipos;
  final Map<int, ({DateTime hora, EstadisticasEquipo datos})> _porEquipo = {};

  /// Los equipos con estadísticas públicas. Una llamada por sesión; un fallo no se recuerda.
  Future<List<EquipoEstadisticas>> equipos() {
    final guardada = _equipos;

    if (guardada != null) return guardada;

    final nueva = _pedirEquipos();
    _equipos = nueva;
    nueva.catchError((Object _) {
      if (identical(_equipos, nueva)) _equipos = null;

      return const <EquipoEstadisticas>[];
    });

    return nueva;
  }

  Future<List<EquipoEstadisticas>> _pedirEquipos() async {
    final data = await ApiClient.get('/public/estadisticas/equipos');

    return (data as List<dynamic>)
        .whereType<Map<String, dynamic>>()
        .map(EquipoEstadisticas.fromJson)
        .toList();
  }

  /// Si falla o no hay, null (para los accesos, que no enseñan errores).
  Future<EquipoEstadisticas?> equipoPorId(int? equipoId) async {
    if (equipoId == null) return null;

    try {
      for (final e in await equipos()) {
        if (e.equipoId == equipoId) return e;
      }
    } catch (_) {}

    return null;
  }

  Future<EstadisticasEquipo> estadisticasEquipo(
    int equipoId, {
    bool forzar = false,
  }) async {
    final guardada = _porEquipo[equipoId];

    if (!forzar &&
        guardada != null &&
        _ahora().difference(guardada.hora) < vigencia) {
      return guardada.datos;
    }

    final data = await ApiClient.get(
      '/public/equipos/$equipoId/estadisticas-temporada',
    );
    final datos = EstadisticasEquipo.fromJson(data as Map<String, dynamic>);

    _porEquipo[equipoId] = (hora: _ahora(), datos: datos);

    return datos;
  }

  /// Un 404 llega como [ApiException] con statusCode 404 (sin estadísticas públicas o menor de edad).
  Future<EstadisticasJugador> estadisticasJugador(int jugadorId) async {
    final data = await ApiClient.get(
      '/public/jugadores/$jugadorId/estadisticas-temporada',
    );

    return EstadisticasJugador.fromJson(data as Map<String, dynamic>);
  }

  /// El jugador de la plantilla pública con ese nombre (el de retransmisión, como sale en la ficha del partido) y dorsal.
  /// La ficha del partido no trae ids: así se llega a la ficha del jugador. null si no hay o es ambiguo.
  Future<JugadorFila?> buscarJugador(String nombre, int? dorsal) async {
    try {
      for (final equipo in await equipos()) {
        final plantilla = (await estadisticasEquipo(equipo.equipoId)).jugadores;
        final coinciden = plantilla
            .where(
              (j) =>
                  j.nombre.trim().toLowerCase() ==
                      nombre.trim().toLowerCase() &&
                  (dorsal == null || j.dorsal == null || j.dorsal == dorsal),
            )
            .toList();

        if (coinciden.length == 1) return coinciden.first;
      }
    } catch (_) {}

    return null;
  }
}
