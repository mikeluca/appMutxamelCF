import '../../../core/network/api_client.dart';
import '../models/cancion_club.dart';

/// Las llamadas de la Fan Zone. Sin sesión.
class FanZoneService {
  const FanZoneService();

  /// GET /public/fanzone/cancion. Falla con [ApiException] (404 si el club aún no ha puesto canción); quien llama
  /// decide no enseñar nada.
  Future<CancionClub> cancion() async {
    final datos = await ApiClient.get('/public/fanzone/cancion');

    return CancionClub.fromJson(Map<String, dynamic>.from(datos as Map));
  }
}
