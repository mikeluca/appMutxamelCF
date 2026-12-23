import '../../../core/utils/nombre_equipo.dart';
import 'reloj_directo.dart';

/// Estado del partido en la cabecera de la ficha pública.
enum EstadoFicha {
  proximo,
  enJuego,
  descanso,
  finalizado,
  cancelado;

  static EstadoFicha desdeTexto(String? texto) {
    return switch (texto) {
      'EN_JUEGO' => EstadoFicha.enJuego,
      'DESCANSO' => EstadoFicha.descanso,
      'FINALIZADO' => EstadoFicha.finalizado,
      'CANCELADO' => EstadoFicha.cancelado,
      _ => EstadoFicha.proximo,
    };
  }

  /// Mientras el partido se está jugando la ficha se recarga sola.
  bool get seEstaJugando =>
      this == EstadoFicha.enJuego || this == EstadoFicha.descanso;
}

/// Ficha pública de un partido del Primer Equipo
/// (GET /public/partidos/{id}/ficha). Ver docs/api-app-retransmision.md del backend.
class FichaPartido {
  final CabeceraFicha cabecera;

  /// Lo último primero.
  final List<EventoFicha> eventos;
  final AlineacionFicha alineacion;

  /// Los últimos partidos con resultado, del más reciente al más antiguo.
  final List<FormaFicha> forma;

  const FichaPartido({
    required this.cabecera,
    this.eventos = const [],
    this.alineacion = const AlineacionFicha(),
    this.forma = const [],
  });

  factory FichaPartido.fromJson(Map<String, dynamic> json) {
    return FichaPartido(
      cabecera: CabeceraFicha.fromJson(
        json['cabecera'] as Map<String, dynamic>? ?? const {},
      ),
      eventos: _lista(json['eventos'], EventoFicha.fromJson),
      alineacion: AlineacionFicha.fromJson(
        json['alineacion'] as Map<String, dynamic>? ?? const {},
      ),
      forma: _lista(json['forma'], FormaFicha.fromJson),
    );
  }
}

List<T> _lista<T>(dynamic valor, T Function(Map<String, dynamic>) desde) {
  return (valor as List<dynamic>? ?? const [])
      .map((e) => desde(e as Map<String, dynamic>))
      .toList();
}

class CabeceraFicha {
  final int partidoId;
  final String equipoLocal;
  final String equipoVisitante;

  /// "2026-11-08".
  final DateTime? dia;
  final String? hora;
  final int? golesFavor;
  final int? golesContra;
  final EstadoFicha estado;

  /// Ya redactada por el backend en el idioma pedido.
  final String competicion;

  /// Reloj en directo; null fuera de la primera parte, el descanso y la segunda parte (o backend antiguo).
  final RelojDirecto? reloj;

  /// Duración de una parte según la modalidad del equipo (cabecera.minutosParte): la barra de momentos va de 0 a
  /// el doble. Un backend antiguo no lo manda: 45.
  final int minutosParte;

  /// Escudo del club rival (ruta relativa a la URL base del servidor; null si no tiene o el backend es antiguo) y
  /// si el rival es un equipo de nuestro club (entonces se pinta nuestro escudo).
  final String? escudoRivalUrl;
  final bool rivalEsPropio;

  /// El rival se ha retirado: el partido no se juega ("Rival retirado" en lugar del estado y la cuenta atrás).
  final bool rivalRetirado;

  /// El partido está suspendido (ver MatchModel.suspendido). La ficha no trae un estado nuevo: sale como próximo.
  final bool suspendido;
  final String? motivoSuspension;

  /// Cómo se llama el club en todo lo que se ve (el backend antiguo manda "Mutxamel CF"; el nuevo, quizá, con puntos).
  static const String nombreClub = 'Mutxamel C.F.';

  /// true si [nombre] es el nombre de nuestro club, con o sin puntos y sin importar las mayúsculas.
  static bool esNombreClub(String nombre) =>
      nombre
          .replaceAll('.', '')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim()
          .toLowerCase() ==
      'mutxamel cf';

  /// Lado del Mutxamel según el backend nuevo (cabecera.mutxamelLocal); null si no lo manda (backend antiguo).
  final bool? mutxamelLocal;

  /// true si es local y se juega en Els Oms (cabecera.enCasaElsOms); null si el backend no lo manda.
  final bool? enCasaElsOms;

  /// Nuestros goleadores, en el orden que da el backend; vacía sin datos o con un backend antiguo.
  final List<GoleadorFicha> goleadores;

  /// El campo del partido tal cual; null si no hay.
  final String? campo;

  /// Número de jornada; null si no la tiene.
  final int? jornada;

  const CabeceraFicha({
    required this.partidoId,
    this.equipoLocal = '',
    this.equipoVisitante = '',
    this.dia,
    this.hora,
    this.golesFavor,
    this.golesContra,
    this.estado = EstadoFicha.proximo,
    this.competicion = '',
    this.reloj,
    this.minutosParte = 45,
    this.escudoRivalUrl,
    this.rivalEsPropio = false,
    this.rivalRetirado = false,
    this.suspendido = false,
    this.motivoSuspension,
    this.mutxamelLocal,
    this.enCasaElsOms,
    this.goleadores = const [],
    this.campo,
    this.jornada,
  });

  factory CabeceraFicha.fromJson(Map<String, dynamic> json) {
    return CabeceraFicha(
      partidoId: (json['partidoId'] as num?)?.toInt() ?? 0,
      equipoLocal: json['equipoLocal'] as String? ?? '',
      equipoVisitante: json['equipoVisitante'] as String? ?? '',
      dia: DateTime.tryParse(json['dia']?.toString() ?? ''),
      hora: json['hora'] as String?,
      golesFavor: (json['golesFavor'] as num?)?.toInt(),
      golesContra: (json['golesContra'] as num?)?.toInt(),
      estado: EstadoFicha.desdeTexto(json['estado'] as String?),
      competicion: json['competicion'] as String? ?? '',
      reloj: RelojDirecto.desdeJson(json['reloj']),
      minutosParte: _minutosParte(json['minutosParte']),
      escudoRivalUrl: json['escudoRivalUrl'] as String?,
      rivalEsPropio: json['rivalEsPropio'] as bool? ?? false,
      rivalRetirado: json['rivalRetirado'] as bool? ?? false,
      suspendido: json['suspendido'] as bool? ?? false,
      motivoSuspension: _textoONull(json['motivoSuspension']),
      mutxamelLocal: json['mutxamelLocal'] as bool?,
      enCasaElsOms: json['enCasaElsOms'] as bool?,
      goleadores: _lista(json['goleadores'], GoleadorFicha.fromJson),
      campo: _textoONull(json['campo']),
      jornada: (json['jornada'] as num?)?.toInt(),
    );
  }

  static String? _textoONull(Object? valor) {
    final texto = (valor as String?)?.trim();

    return texto == null || texto.isEmpty ? null : texto;
  }

  static int _minutosParte(Object? valor) {
    final minutos = (valor as num?)?.toInt();

    return minutos != null && minutos > 0 ? minutos : 45;
  }

  /// true si el Mutxamel juega de local: lo dice el backend (mutxamelLocal) y, si es antiguo, el nombre del local
  /// ("Mutxamel CF" o "Mutxamel C.F.").
  bool get mutxamelEsLocal => mutxamelLocal ?? esNombreClub(equipoLocal);

  /// Los nombres tal como se pintan: nuestro lado siempre "Mutxamel C.F.", aunque el backend mande "Mutxamel CF".
  /// El rival sin las siglas de la entidad ("C.D. Altea" → "Altea"); los equipos de nuestro club (rivalEsPropio) siguen
  /// como vienen.
  String get nombreLocal => mutxamelEsLocal
      ? nombreClub
      : nombreRivalVisible(equipoLocal, esPropio: rivalEsPropio);
  String get nombreVisitante => mutxamelEsLocal
      ? nombreRivalVisible(equipoVisitante, esPropio: rivalEsPropio)
      : nombreClub;

  String get rival => mutxamelEsLocal ? equipoVisitante : equipoLocal;

  /// Goles del equipo local y del visitante, tal como se pintan; null si no hay marcador.
  int? get golesLocal => mutxamelEsLocal ? golesFavor : golesContra;
  int? get golesVisitante => mutxamelEsLocal ? golesContra : golesFavor;
}

/// Un goleador nuestro en la cabecera de la ficha.
class GoleadorFicha {
  final String nombre;
  final int goles;

  /// Minutos de sus goles; vacía si el dato viene de las estadísticas guardadas.
  final List<int> minutos;

  const GoleadorFicha({
    required this.nombre,
    this.goles = 1,
    this.minutos = const [],
  });

  factory GoleadorFicha.fromJson(Map<String, dynamic> json) {
    return GoleadorFicha(
      nombre: json['nombre'] as String? ?? '',
      goles: (json['goles'] as num?)?.toInt() ?? 1,
      minutos: (json['minutos'] as List<dynamic>? ?? const [])
          .whereType<num>()
          .map((m) => m.toInt())
          .toList(),
    );
  }
}

/// Un hecho del partido o un separador (DESCANSO, FINAL).
class EventoFicha {
  static const String golFavor = 'GOL_FAVOR';
  static const String golContra = 'GOL_CONTRA';
  static const String cambio = 'CAMBIO';
  static const String tarjetaAmarilla = 'TARJETA_AMARILLA';
  static const String tarjetaRoja = 'TARJETA_ROJA';
  static const String descanso = 'DESCANSO';
  static const String finalPartido = 'FINAL';

  final String tipo;
  final int? minuto;

  /// Goleador, amonestado o el que sale en un cambio (nombre en directo).
  final String? jugador;
  final String? jugadorEntra;

  /// Marcador tras el gol, o al descanso / al final en los separadores.
  final int? golesFavor;
  final int? golesContra;

  /// El backend lo redacta en el idioma pedido; la app pinta sus propios textos en los separadores.
  final String? texto;
  final bool dobleAmarilla;

  /// true en una tarjeta a un jugador del rival (el backend antiguo no lo manda: false).
  final bool rival;

  /// Dorsal del rival en su tarjeta o en su gol, si se indicó.
  final int? dorsalRival;

  /// true en un gol de penalti (si el servidor lo indica; si no, false).
  final bool penalti;

  const EventoFicha({
    required this.tipo,
    this.minuto,
    this.jugador,
    this.jugadorEntra,
    this.golesFavor,
    this.golesContra,
    this.texto,
    this.dobleAmarilla = false,
    this.rival = false,
    this.dorsalRival,
    this.penalti = false,
  });

  factory EventoFicha.fromJson(Map<String, dynamic> json) {
    return EventoFicha(
      tipo: json['tipo'] as String? ?? '',
      minuto: (json['minuto'] as num?)?.toInt(),
      jugador: json['jugador'] as String?,
      jugadorEntra: json['jugadorEntra'] as String?,
      golesFavor: (json['golesFavor'] as num?)?.toInt(),
      golesContra: (json['golesContra'] as num?)?.toInt(),
      texto: json['texto'] as String?,
      dobleAmarilla: json['dobleAmarilla'] as bool? ?? false,
      rival: json['rival'] as bool? ?? false,
      dorsalRival: (json['dorsalRival'] as num?)?.toInt(),
      penalti: json['penalti'] as bool? ?? false,
    );
  }

  bool get esSeparador => tipo == descanso || tipo == finalPartido;

  /// Los hechos del Mutxamel: todos menos el gol del rival y las tarjetas del rival.
  bool get esNuestro => tipo != golContra && !rival;
}

class TarjetaFicha {
  final String color;
  final int? minuto;
  final bool dobleAmarilla;

  const TarjetaFicha({
    required this.color,
    this.minuto,
    this.dobleAmarilla = false,
  });

  factory TarjetaFicha.fromJson(Map<String, dynamic> json) {
    return TarjetaFicha(
      color: json['color'] as String? ?? 'AMARILLA',
      minuto: (json['minuto'] as num?)?.toInt(),
      dobleAmarilla: json['dobleAmarilla'] as bool? ?? false,
    );
  }

  bool get esRoja => color == 'ROJA';
}

class TitularFicha {
  final int? dorsal;
  final String nombre;

  /// 1 = portero, después las líneas de atrás adelante; null si la alineación no tiene formación.
  final int? fila;
  final int? columna;
  final bool sustituido;
  final int? minutoSustitucion;
  final List<TarjetaFicha> tarjetas;

  /// Miniatura JPEG en base64, solo de mayores de edad; null para un menor (se pinta el avatar).
  final String? fotoBase64;

  const TitularFicha({
    this.dorsal,
    required this.nombre,
    this.fila,
    this.columna,
    this.sustituido = false,
    this.minutoSustitucion,
    this.tarjetas = const [],
    this.fotoBase64,
  });

  factory TitularFicha.fromJson(Map<String, dynamic> json) {
    return TitularFicha(
      dorsal: (json['dorsal'] as num?)?.toInt(),
      nombre: json['nombre'] as String? ?? '',
      fila: (json['fila'] as num?)?.toInt(),
      columna: (json['columna'] as num?)?.toInt(),
      sustituido: json['sustituido'] as bool? ?? false,
      minutoSustitucion: (json['minutoSustitucion'] as num?)?.toInt(),
      tarjetas: _lista(json['tarjetas'], TarjetaFicha.fromJson),
      fotoBase64: json['fotoBase64'] as String?,
    );
  }
}

class SuplenteFicha {
  final int? dorsal;
  final String nombre;
  final bool entro;
  final int? minutoEntrada;
  final List<TarjetaFicha> tarjetas;
  final String? fotoBase64;

  const SuplenteFicha({
    this.dorsal,
    required this.nombre,
    this.entro = false,
    this.minutoEntrada,
    this.tarjetas = const [],
    this.fotoBase64,
  });

  factory SuplenteFicha.fromJson(Map<String, dynamic> json) {
    return SuplenteFicha(
      dorsal: (json['dorsal'] as num?)?.toInt(),
      nombre: json['nombre'] as String? ?? '',
      entro: json['entro'] as bool? ?? false,
      minutoEntrada: (json['minutoEntrada'] as num?)?.toInt(),
      tarjetas: _lista(json['tarjetas'], TarjetaFicha.fromJson),
      fotoBase64: json['fotoBase64'] as String?,
    );
  }
}

class AlineacionFicha {
  final String? formacion;
  final List<TitularFicha> titulares;
  final List<SuplenteFicha> suplentes;

  const AlineacionFicha({
    this.formacion,
    this.titulares = const [],
    this.suplentes = const [],
  });

  factory AlineacionFicha.fromJson(Map<String, dynamic> json) {
    return AlineacionFicha(
      formacion: json['formacion'] as String?,
      titulares: _lista(json['titulares'], TitularFicha.fromJson),
      suplentes: _lista(json['suplentes'], SuplenteFicha.fromJson),
    );
  }

  bool get vacia => titulares.isEmpty && suplentes.isEmpty;

  /// Los titulares se pueden dibujar en el campo solo si todos traen fila y columna.
  bool get tienePosiciones =>
      titulares.isNotEmpty &&
      titulares.every((t) => t.fila != null && t.columna != null);
}

/// Un partido de la forma del equipo.
class FormaFicha {
  final int partidoId;
  final DateTime? dia;

  /// true si el Mutxamel jugó en casa.
  final bool local;
  final String rival;
  final int golesFavor;
  final int golesContra;

  /// G, E o P.
  final String resultado;

  /// Escudo del club rival (ruta relativa del backend) y si el rival es un equipo de nuestro club.
  final String? escudoRivalUrl;
  final bool rivalEsPropio;

  const FormaFicha({
    required this.partidoId,
    this.dia,
    this.local = true,
    this.rival = '',
    this.golesFavor = 0,
    this.golesContra = 0,
    this.resultado = 'E',
    this.escudoRivalUrl,
    this.rivalEsPropio = false,
  });

  factory FormaFicha.fromJson(Map<String, dynamic> json) {
    return FormaFicha(
      partidoId: (json['partidoId'] as num).toInt(),
      dia: DateTime.tryParse(json['dia']?.toString() ?? ''),
      local: json['local'] as bool? ?? true,
      rival: json['rival'] as String? ?? '',
      golesFavor: (json['golesFavor'] as num?)?.toInt() ?? 0,
      golesContra: (json['golesContra'] as num?)?.toInt() ?? 0,
      resultado: json['resultado'] as String? ?? 'E',
      escudoRivalUrl: json['escudoRivalUrl'] as String?,
      rivalEsPropio: json['rivalEsPropio'] as bool? ?? false,
    );
  }

  /// Goles del local y del visitante de ese partido, en el orden en que se pintan.
  int get golesLocal => local ? golesFavor : golesContra;
  int get golesVisitante => local ? golesContra : golesFavor;
}
