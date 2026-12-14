// Estadísticas públicas de la temporada (docs/estadisticas-publicas.md del repo web). Solo en memoria.

List<T> _lista<T>(dynamic json, T Function(Map<String, dynamic>) desde) =>
    (json as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(desde)
        .toList();

int _entero(dynamic v) => (v as num?)?.toInt() ?? 0;

/// Un equipo con estadísticas públicas (GET /public/estadisticas/equipos).
class EquipoEstadisticas {
  final int equipoId;
  final String nombre;

  const EquipoEstadisticas({required this.equipoId, required this.nombre});

  factory EquipoEstadisticas.fromJson(Map<String, dynamic> json) =>
      EquipoEstadisticas(
        equipoId: _entero(json['equipoId']),
        nombre: json['nombre'] as String? ?? '',
      );
}

class ResumenEquipo {
  final int jugados, ganados, empatados, perdidos, golesFavor, golesContra;
  final int? posicion;
  final int? puntos;

  const ResumenEquipo({
    this.jugados = 0,
    this.ganados = 0,
    this.empatados = 0,
    this.perdidos = 0,
    this.golesFavor = 0,
    this.golesContra = 0,
    this.posicion,
    this.puntos,
  });

  factory ResumenEquipo.fromJson(Map<String, dynamic> json) => ResumenEquipo(
    jugados: _entero(json['jugados']),
    ganados: _entero(json['ganados']),
    empatados: _entero(json['empatados']),
    perdidos: _entero(json['perdidos']),
    golesFavor: _entero(json['golesFavor']),
    golesContra: _entero(json['golesContra']),
    posicion: (json['posicion'] as num?)?.toInt(),
    puntos: (json['puntos'] as num?)?.toInt(),
  );
}

/// Un partido de la racha: letra G, E o P.
class RachaPartido {
  final int partidoId;
  final int? jornada;
  final String rival;
  final String resultado;
  final int golesFavor, golesContra;
  final bool esLocal;
  final String letra;
  final String tipo;

  const RachaPartido({
    required this.partidoId,
    this.jornada,
    this.rival = '',
    this.resultado = '',
    this.golesFavor = 0,
    this.golesContra = 0,
    this.esLocal = true,
    required this.letra,
    this.tipo = 'LIGA',
  });

  factory RachaPartido.fromJson(Map<String, dynamic> json) => RachaPartido(
    partidoId: _entero(json['partidoId']),
    jornada: (json['jornada'] as num?)?.toInt(),
    rival: json['rival'] as String? ?? '',
    resultado: json['resultado'] as String? ?? '',
    golesFavor: _entero(json['golesFavor']),
    golesContra: _entero(json['golesContra']),
    esLocal: json['esLocal'] as bool? ?? true,
    letra: json['letra'] as String? ?? 'E',
    tipo: json['tipo'] as String? ?? 'LIGA',
  );
}

/// Una fila de la plantilla (y de los líderes).
class JugadorFila {
  final int jugadorId;
  final String nombre;
  final int? dorsal;
  final String? posicion;
  final String? fotoBase64;

  /// Menor de edad: sin foto y sin ficha individual.
  final bool menor;
  final bool invitado;
  final int convocatorias, titular, suplente, jugados, minutos;
  final int goles, amarillas, rojas;

  const JugadorFila({
    required this.jugadorId,
    required this.nombre,
    this.dorsal,
    this.posicion,
    this.fotoBase64,
    this.menor = false,
    this.invitado = false,
    this.convocatorias = 0,
    this.titular = 0,
    this.suplente = 0,
    this.jugados = 0,
    this.minutos = 0,
    this.goles = 0,
    this.amarillas = 0,
    this.rojas = 0,
  });

  factory JugadorFila.fromJson(Map<String, dynamic> json) => JugadorFila(
    jugadorId: _entero(json['jugadorId']),
    nombre: json['nombre'] as String? ?? '',
    dorsal: (json['dorsal'] as num?)?.toInt(),
    posicion: json['posicion'] as String?,
    fotoBase64: json['fotoBase64'] as String?,
    menor: json['menor'] as bool? ?? false,
    invitado: json['invitado'] as bool? ?? false,
    convocatorias: _entero(json['convocatorias']),
    titular: _entero(json['titular']),
    suplente: _entero(json['suplente']),
    jugados: _entero(json['jugados']),
    minutos: _entero(json['minutos']),
    goles: _entero(json['goles']),
    amarillas: _entero(json['amarillas']),
    rojas: _entero(json['rojas']),
  );

  /// Las iniciales para el avatar sin foto (hasta dos).
  String get iniciales {
    final palabras = nombre.trim().split(RegExp(r'\s+'))
      ..removeWhere((p) => p.isEmpty);

    return palabras.take(2).map((p) => p.substring(0, 1).toUpperCase()).join();
  }
}

class EstadisticasEquipo {
  final ResumenEquipo resumen;
  final List<RachaPartido> racha;
  final List<JugadorFila> lideresGoles, lideresMinutos, lideresTarjetas;
  final List<JugadorFila> jugadores;

  /// false: algún partido sin minutos fiables; no hay líder ni orden por minutos.
  final bool minutosCompletos;

  const EstadisticasEquipo({
    this.resumen = const ResumenEquipo(),
    this.racha = const [],
    this.lideresGoles = const [],
    this.lideresMinutos = const [],
    this.lideresTarjetas = const [],
    this.jugadores = const [],
    this.minutosCompletos = true,
  });

  /// Sin partidos que cuenten.
  bool get vacia => resumen.jugados == 0 && racha.isEmpty && jugadores.isEmpty;

  factory EstadisticasEquipo.fromJson(Map<String, dynamic> json) {
    final lideres = json['lideres'] as Map<String, dynamic>? ?? const {};

    return EstadisticasEquipo(
      resumen: ResumenEquipo.fromJson(
        json['resumen'] as Map<String, dynamic>? ?? const {},
      ),
      racha: _lista(json['racha'], RachaPartido.fromJson),
      lideresGoles: _lista(lideres['goles'], JugadorFila.fromJson),
      lideresMinutos: _lista(lideres['minutos'], JugadorFila.fromJson),
      lideresTarjetas: _lista(lideres['tarjetas'], JugadorFila.fromJson),
      jugadores: _lista(json['jugadores'], JugadorFila.fromJson),
      minutosCompletos: json['minutosCompletos'] as bool? ?? true,
    );
  }
}

class CabeceraJugador {
  final int jugadorId;
  final String nombre;

  /// Nombre y apellidos (el de retransmisión solo va en `nombre`); null con un backend antiguo.
  final String? nombreCompleto;
  final int? dorsal;
  final String? posicion;
  final int? equipoId;
  final String equipo;
  final String? fotoBase64;
  final bool invitado;

  const CabeceraJugador({
    required this.jugadorId,
    required this.nombre,
    this.nombreCompleto,
    this.dorsal,
    this.posicion,
    this.equipoId,
    this.equipo = '',
    this.fotoBase64,
    this.invitado = false,
  });

  factory CabeceraJugador.fromJson(Map<String, dynamic> json) =>
      CabeceraJugador(
        jugadorId: _entero(json['jugadorId']),
        nombre: json['nombre'] as String? ?? '',
        nombreCompleto: json['nombreCompleto'] as String?,
        dorsal: (json['dorsal'] as num?)?.toInt(),
        posicion: json['posicion'] as String?,
        equipoId: (json['equipoId'] as num?)?.toInt(),
        equipo: json['equipo'] as String? ?? '',
        fotoBase64: json['fotoBase64'] as String?,
        invitado: json['invitado'] as bool? ?? false,
      );

  /// Lo que lleva la cabecera de la ficha: el nombre completo y, si no viene, el nombre.
  String get nombreParaCabecera {
    final completo = nombreCompleto?.trim() ?? '';

    return completo.isEmpty ? nombre : completo;
  }
}

class TotalesJugador {
  final int convocatorias, titular, suplente, jugados, minutos;
  final int goles, amarillas, rojas;
  final bool minutosCompletos;

  const TotalesJugador({
    this.convocatorias = 0,
    this.titular = 0,
    this.suplente = 0,
    this.jugados = 0,
    this.minutos = 0,
    this.goles = 0,
    this.amarillas = 0,
    this.rojas = 0,
    this.minutosCompletos = true,
  });

  factory TotalesJugador.fromJson(Map<String, dynamic> json) => TotalesJugador(
    convocatorias: _entero(json['convocatorias']),
    titular: _entero(json['titular']),
    suplente: _entero(json['suplente']),
    jugados: _entero(json['jugados']),
    minutos: _entero(json['minutos']),
    goles: _entero(json['goles']),
    amarillas: _entero(json['amarillas']),
    rojas: _entero(json['rojas']),
    minutosCompletos: json['minutosCompletos'] as bool? ?? true,
  );
}

/// Un partido que cuenta, visto desde un jugador.
class PartidoDeJugador {
  final int partidoId;
  final int? jornada;
  final String? fecha;
  final String rival;
  final bool esLocal;
  final String resultado;
  final bool convocado, titular;

  /// null si no se sabe (minutosConocidos = false).
  final bool? jugo;
  final bool minutosConocidos;
  final int? minutoEntrada, minutoSalida, minutos;
  final int goles, amarillas;
  final bool roja;

  const PartidoDeJugador({
    required this.partidoId,
    this.jornada,
    this.fecha,
    this.rival = '',
    this.esLocal = true,
    this.resultado = '',
    this.convocado = false,
    this.titular = false,
    this.jugo,
    this.minutosConocidos = true,
    this.minutoEntrada,
    this.minutoSalida,
    this.minutos,
    this.goles = 0,
    this.amarillas = 0,
    this.roja = false,
  });

  factory PartidoDeJugador.fromJson(Map<String, dynamic> json) =>
      PartidoDeJugador(
        partidoId: _entero(json['partidoId']),
        jornada: (json['jornada'] as num?)?.toInt(),
        fecha: json['fecha'] as String?,
        rival: json['rival'] as String? ?? '',
        esLocal: json['esLocal'] as bool? ?? true,
        resultado: json['resultado'] as String? ?? '',
        convocado: json['convocado'] as bool? ?? false,
        titular: json['titular'] as bool? ?? false,
        jugo: json['jugo'] as bool?,
        minutosConocidos: json['minutosConocidos'] as bool? ?? true,
        minutoEntrada: (json['minutoEntrada'] as num?)?.toInt(),
        minutoSalida: (json['minutoSalida'] as num?)?.toInt(),
        minutos: (json['minutos'] as num?)?.toInt(),
        goles: _entero(json['goles']),
        amarillas: _entero(json['amarillas']),
        roja: json['roja'] as bool? ?? false,
      );

  /// Cómo estuvo en el partido, para el color de la barra.
  EstadoEnPartido get estado {
    if (!convocado) return EstadoEnPartido.noConvocado;
    if (!minutosConocidos) return EstadoEnPartido.sinDatos;
    if (titular) return EstadoEnPartido.titular;
    if (jugo == true) return EstadoEnPartido.entraDeSuplente;

    return EstadoEnPartido.convocadoSinJugar;
  }
}

enum EstadoEnPartido {
  titular,
  entraDeSuplente,
  convocadoSinJugar,
  noConvocado,
  sinDatos,
}

class EstadisticasJugador {
  final CabeceraJugador jugador;
  final TotalesJugador totales;
  final List<PartidoDeJugador> porPartido;

  const EstadisticasJugador({
    required this.jugador,
    this.totales = const TotalesJugador(),
    this.porPartido = const [],
  });

  factory EstadisticasJugador.fromJson(Map<String, dynamic> json) =>
      EstadisticasJugador(
        jugador: CabeceraJugador.fromJson(
          json['jugador'] as Map<String, dynamic>? ?? const {},
        ),
        totales: TotalesJugador.fromJson(
          json['totales'] as Map<String, dynamic>? ?? const {},
        ),
        porPartido: _lista(json['porPartido'], PartidoDeJugador.fromJson),
      );
}
