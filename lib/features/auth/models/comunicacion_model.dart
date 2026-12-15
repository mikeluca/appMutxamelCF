/// Una imagen de una comunicación a equipos o categorías: el servidor manda su id, su orden y su tamaño (para reservar
/// el sitio antes de que cargue); los bytes se piden aparte y no se guardan en el móvil.
class ImagenComunicacionModel {
  final int id;
  final int orden;
  final int ancho;
  final int alto;

  const ImagenComunicacionModel({
    required this.id,
    required this.orden,
    required this.ancho,
    required this.alto,
  });

  factory ImagenComunicacionModel.fromJson(Map<String, dynamic> json) {
    return ImagenComunicacionModel(
      id: (json['id'] as num).toInt(),
      orden: (json['orden'] as num?)?.toInt() ?? 0,
      ancho: (json['ancho'] as num?)?.toInt() ?? 0,
      alto: (json['alto'] as num?)?.toInt() ?? 0,
    );
  }

  /// Ancho / alto; 4:3 si el servidor no manda el tamaño.
  double get proporcion => ancho > 0 && alto > 0 ? ancho / alto : 4 / 3;
}

class ComunicacionModel {
  final int id;
  final String tipo;
  final String? titulo;
  final String contenido;
  final int usuarioAutorId;
  final DateTime? fechaCreacion;
  final DateTime? fechaPublicacion;
  final int activa;
  final String? autorNombre;
  final String? autorRol;
  final bool leida;
  final int? contraparteId;
  final String? contraparteNombre;
  final String? contraparteRol;
  final int noLeidos;

  /// Las imágenes (hasta 3) del aviso, por orden; vacía si no tiene.
  final List<ImagenComunicacionModel> imagenes;

  /// Un aviso firmado por el club (sin autor), como los de los periodos festivos: el servidor manda autorNombre
  /// "Mutxamel CF", autorRol "CLUB", usuarioAutorId 0 y delClub. Se muestra con el escudo del club, sin rol de persona, y no se
  /// puede reportar ni responder.
  final bool delClub;

  const ComunicacionModel({
    required this.id,
    required this.tipo,
    required this.titulo,
    required this.contenido,
    required this.usuarioAutorId,
    required this.fechaCreacion,
    required this.fechaPublicacion,
    required this.activa,
    this.autorNombre,
    this.autorRol,
    this.leida = false,
    this.contraparteId,
    this.contraparteNombre,
    this.contraparteRol,
    this.noLeidos = 0,
    this.delClub = false,
    this.imagenes = const [],
  });

  /// El nombre con el que el club firma sus avisos.
  static const String nombreClub = 'Mutxamel CF';

  /// El rol que manda el servidor para el autor "club".
  static const String rolClub = 'CLUB';

  bool get esPrivada => tipo.toUpperCase() == 'PRIVADA';

  factory ComunicacionModel.fromJson(Map<String, dynamic> json) {
    return ComunicacionModel(
      id: (json['id'] as num).toInt(),
      tipo: json['tipo'] as String? ?? 'GRUPAL',
      titulo: json['titulo'] as String?,
      contenido: json['contenido'] as String? ?? '',
      usuarioAutorId:
          (json['usuarioAutorId'] as num? ?? json['autorId'] as num? ?? 0)
              .toInt(),
      fechaCreacion: _parseFecha(json['fechaCreacion']),
      fechaPublicacion: _parseFecha(json['fechaPublicacion'] ?? json['fecha']),
      activa: (json['activa'] as num?)?.toInt() ?? 1,
      autorNombre: json['autorNombre'] as String?,
      autorRol: json['autorRol'] as String?,
      leida: json['leida'] as bool? ?? false,
      contraparteId: json['contraparteId'] != null
          ? (json['contraparteId'] as num).toInt()
          : null,
      contraparteNombre: json['contraparteNombre'] as String?,
      contraparteRol: json['contraparteRol'] as String?,
      noLeidos: (json['noLeidos'] as num?)?.toInt() ?? 0,
      delClub: _esDelClub(json),
      imagenes: _imagenes(json['imagenes']),
    );
  }

  static List<ImagenComunicacionModel> _imagenes(dynamic value) {
    if (value is! List) return const [];

    final lista =
        value
            .whereType<Map<String, dynamic>>()
            .map(ImagenComunicacionModel.fromJson)
            .toList()
          ..sort((a, b) => a.orden.compareTo(b.orden));

    return lista;
  }

  /// true si viene delClub, o si el autor (o la contraparte) tiene el rol CLUB, o si el id es 0 y el nombre es "Mutxamel CF".
  static bool _esDelClub(Map<String, dynamic> json) {
    if (json['delClub'] == true) return true;

    if (json['autorRol'] == rolClub || json['contraparteRol'] == rolClub) {
      return true;
    }

    final autorId = (json['usuarioAutorId'] as num? ?? json['autorId'] as num?)
        ?.toInt();

    return autorId == 0 && json['autorNombre'] == nombreClub;
  }

  static DateTime? _parseFecha(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is List && value.length >= 6) {
      final year = (value[0] as num).toInt();
      final month = (value[1] as num).toInt();
      final day = (value[2] as num).toInt();
      final hour = (value[3] as num).toInt();
      final minute = (value[4] as num).toInt();
      final second = (value[5] as num).toInt();

      final nanosegundos = value.length > 6 ? (value[6] as num).toInt() : 0;

      final microseconds = nanosegundos ~/ 1000;

      return DateTime(
        year,
        month,
        day,
        hour,
        minute,
        second,
        microseconds ~/ 1000,
        microseconds % 1000,
      );
    }

    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value);
    }

    return null;
  }
}
