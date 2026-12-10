import '../../../core/config/app_config.dart';

/// La canción del club (GET /api/public/fanzone/cancion). Solo se lee: no se guarda nada en el móvil.
class CancionClub {
  const CancionClub({
    required this.titulo,
    required this.audioUrl,
    this.autor,
    this.duracionSegundos,
    this.spotifyUrl,
    this.youtubeUrl,
    this.letra,
  });

  final String titulo;
  final String? autor;

  /// Como la manda el servidor: relativa (/media/cancion-club.mp3?v=…) o ya absoluta.
  final String audioUrl;
  final int? duracionSegundos;
  final String? spotifyUrl;
  final String? youtubeUrl;
  final String? letra;

  factory CancionClub.fromJson(Map<String, dynamic> json) => CancionClub(
    titulo: (json['titulo'] as String?)?.trim() ?? '',
    autor: _texto(json['autor']),
    audioUrl: (json['audioUrl'] as String?)?.trim() ?? '',
    duracionSegundos: (json['duracionSegundos'] as num?)?.toInt(),
    spotifyUrl: _texto(json['spotifyUrl']),
    youtubeUrl: _texto(json['youtubeUrl']),
    letra: _texto(json['letra']),
  );

  /// Un texto opcional: vacío o en blanco es "no viene".
  static String? _texto(Object? valor) {
    final texto = (valor as String?)?.trim();

    return texto == null || texto.isEmpty ? null : texto;
  }

  bool get tieneLetra => letra != null;

  /// La dirección del audio, absoluta (HTTPS): la relativa se completa con el servidor de la app.
  Uri get audioUri {
    final uri = Uri.parse(audioUrl);

    return uri.hasScheme
        ? uri
        : Uri.parse(AppConfig.mediaBaseUrl).resolveUri(uri);
  }

  /// Sin título o sin audio no hay nada que enseñar.
  bool get esValida => titulo.isNotEmpty && audioUrl.isNotEmpty;
}
