import '../../../core/version/tema_arranque.dart';

/// Si el tema se está viendo hoy, está por llegar o ya pasó.
enum EstadoTemaApp {
  activo,
  proximo,
  pasado;

  static EstadoTemaApp desdeServidor(Object? valor) =>
      switch (valor is String ? valor.trim().toUpperCase() : '') {
        'ACTIVO' => EstadoTemaApp.activo,
        'PASADO' => EstadoTemaApp.pasado,
        _ => EstadoTemaApp.proximo,
      };
}

DateTime _fecha(Object? valor) {
  final texto = (valor as String?) ?? '';
  final partes = texto.length >= 10 ? texto.substring(0, 10).split('-') : [];

  if (partes.length != 3) return DateTime(1970);

  return DateTime(
    int.parse(partes[0]),
    int.parse(partes[1]),
    int.parse(partes[2]),
  );
}

/// Un tema de la app (GET /api/app/admin/temas): los adornos de la pantalla de arranque entre dos fechas.
class TemaAppModel {
  final int? id;
  final String nombre;
  final TemaArranque tema;
  final String etiqueta;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final int dias;
  final EstadoTemaApp estado;

  /// Todos sus días los cubre otro tema que gana: no se vería nunca.
  final bool oculto;

  /// Es el tema que sale hoy.
  final bool ganaHoy;

  const TemaAppModel({
    this.id,
    required this.nombre,
    required this.tema,
    this.etiqueta = '',
    required this.fechaInicio,
    required this.fechaFin,
    this.dias = 0,
    this.estado = EstadoTemaApp.proximo,
    this.oculto = false,
    this.ganaHoy = false,
  });

  factory TemaAppModel.fromJson(Map<String, dynamic> json) => TemaAppModel(
    id: (json['id'] as num?)?.toInt(),
    nombre: (json['nombre'] as String?) ?? '',
    tema: TemaArranque.desdeServidor(json['tema']),
    etiqueta: (json['etiqueta'] as String?) ?? '',
    fechaInicio: _fecha(json['fechaInicio']),
    fechaFin: _fecha(json['fechaFin']),
    dias: (json['dias'] as num?)?.toInt() ?? 0,
    estado: EstadoTemaApp.desdeServidor(json['estado']),
    oculto: json['oculto'] == true,
    ganaHoy: json['ganaHoy'] == true,
  );
}

/// La lista de temas por fecha y el que sale hoy (null si ninguno).
class TemasAppModel {
  final List<TemaAppModel> temas;
  final TemaAppModel? activoHoy;

  const TemasAppModel({this.temas = const [], this.activoHoy});

  factory TemasAppModel.fromJson(Map<String, dynamic> json) => TemasAppModel(
    temas: [
      for (final t in (json['temas'] as List<dynamic>? ?? const []))
        TemaAppModel.fromJson(t as Map<String, dynamic>),
    ],
    activoHoy: json['activoHoy'] is Map<String, dynamic>
        ? TemaAppModel.fromJson(json['activoHoy'] as Map<String, dynamic>)
        : null,
  );
}
