import '../../../core/network/api_client.dart';
import '../../../core/version/tema_arranque.dart';
import '../../calendario/model/festivo_model.dart';

String _fecha(DateTime f) =>
    '${f.year.toString().padLeft(4, '0')}-${f.month.toString().padLeft(2, '0')}-${f.day.toString().padLeft(2, '0')}';

/// Gestión de los periodos festivos (/api/app/periodos-festivos): solo coordinador y ADMIN_APP (el resto, 403). Crear,
/// editar y borrar devuelven el resumen de lo que se ha hecho con los entrenamientos.
class FestivosService {
  const FestivosService();

  /// Los de la temporada indicada (por defecto, la activa), también los periodos «solo tema»: la 1.0.19 los pide con
  /// `incluirSoloTema=true` (la 1.0.18 no conoce el parámetro y el servidor no se los manda).
  Future<List<PeriodoFestivoModel>> listar({int? temporadaId}) async {
    final data =
        await ApiClient.get(
              '/app/periodos-festivos'
              '?${temporadaId != null ? 'temporadaId=$temporadaId&' : ''}'
              'incluirSoloTema=true',
              autenticado: true,
            )
            as List<dynamic>;

    return data
        .map((p) => PeriodoFestivoModel.fromJson(p as Map<String, dynamic>))
        .toList();
  }

  /// Las categorías en el orden del club.
  Future<List<String>> categorias() async {
    final data =
        await ApiClient.get('/app/categorias-edad', autenticado: true)
            as List<dynamic>;

    return [for (final c in data) c as String];
  }

  Map<String, dynamic> _cuerpo({
    required String nombre,
    required DateTime inicio,
    required DateTime fin,
    required bool todoElClub,
    required List<String> categorias,
    required TemaArranque temaArranque,
    required bool soloTema,
  }) => {
    'nombre': nombre,
    'fechaInicio': _fecha(inicio),
    'fechaFin': _fecha(fin),
    'todoElClub': todoElClub,
    'categorias': todoElClub ? <String>[] : categorias,
    // La app siempre manda los dos: null es "Ninguno".
    'temaArranque': todoElClub && temaArranque != TemaArranque.ninguno
        ? temaArranque.valor
        : null,
    'soloTema': todoElClub && temaArranque != TemaArranque.ninguno && soloTema,
  };

  Future<ResumenFestivoModel> crear({
    required String nombre,
    required DateTime inicio,
    required DateTime fin,
    required bool todoElClub,
    required List<String> categorias,
    TemaArranque temaArranque = TemaArranque.ninguno,
    bool soloTema = false,
  }) async {
    final data = await ApiClient.post(
      '/app/periodos-festivos',
      autenticado: true,
      body: _cuerpo(
        nombre: nombre,
        inicio: inicio,
        fin: fin,
        todoElClub: todoElClub,
        categorias: categorias,
        temaArranque: temaArranque,
        soloTema: soloTema,
      ),
    );

    return _resumen(data);
  }

  Future<ResumenFestivoModel> actualizar({
    required int id,
    required String nombre,
    required DateTime inicio,
    required DateTime fin,
    required bool todoElClub,
    required List<String> categorias,
    TemaArranque temaArranque = TemaArranque.ninguno,
    bool soloTema = false,
  }) async {
    final data = await ApiClient.put(
      '/app/periodos-festivos/$id',
      autenticado: true,
      body: _cuerpo(
        nombre: nombre,
        inicio: inicio,
        fin: fin,
        todoElClub: todoElClub,
        categorias: categorias,
        temaArranque: temaArranque,
        soloTema: soloTema,
      ),
    );

    return _resumen(data);
  }

  Future<ResumenFestivoModel> eliminar(int id) async {
    final data = await ApiClient.delete(
      '/app/periodos-festivos/$id',
      autenticado: true,
    );

    return _resumen(data);
  }

  static ResumenFestivoModel _resumen(dynamic data) =>
      ResumenFestivoModel.fromJson(
        data is Map<String, dynamic>
            ? data['resumen'] as Map<String, dynamic>?
            : null,
      );
}
