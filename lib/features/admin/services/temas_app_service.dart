import '../../../core/network/api_client.dart';
import '../../../core/version/tema_arranque.dart';
import '../models/tema_app_model.dart';

String _fecha(DateTime f) =>
    '${f.year.toString().padLeft(4, '0')}-${f.month.toString().padLeft(2, '0')}-${f.day.toString().padLeft(2, '0')}';

/// Los temas de la app por fecha (/api/app/admin/temas): solo ADMIN_APP (el resto, 403).
class TemasAppService {
  const TemasAppService();

  Future<TemasAppModel> listar() async {
    final data =
        await ApiClient.get('/app/admin/temas', autenticado: true)
            as Map<String, dynamic>;

    return TemasAppModel.fromJson(data);
  }

  Map<String, dynamic> _cuerpo({
    required String nombre,
    required TemaArranque tema,
    required DateTime inicio,
    required DateTime fin,
  }) => {
    'nombre': nombre.trim(),
    'tema': tema.valor,
    'fechaInicio': _fecha(inicio),
    'fechaFin': _fecha(fin),
  };

  Future<void> crear({
    required String nombre,
    required TemaArranque tema,
    required DateTime inicio,
    required DateTime fin,
  }) async {
    await ApiClient.post(
      '/app/admin/temas',
      autenticado: true,
      body: _cuerpo(nombre: nombre, tema: tema, inicio: inicio, fin: fin),
    );
  }

  Future<void> actualizar({
    required int id,
    required String nombre,
    required TemaArranque tema,
    required DateTime inicio,
    required DateTime fin,
  }) async {
    await ApiClient.put(
      '/app/admin/temas/$id',
      autenticado: true,
      body: _cuerpo(nombre: nombre, tema: tema, inicio: inicio, fin: fin),
    );
  }

  Future<void> eliminar(int id) async {
    await ApiClient.delete('/app/admin/temas/$id', autenticado: true);
  }
}
