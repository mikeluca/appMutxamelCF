import '../../../core/utils/nombre_equipo.dart';
import '../../../core/utils/marcador.dart' as marcador;
import '../../ficha_partido/models/reloj_directo.dart';

class MatchModel {
  final int? id;
  final int? equipoId;
  final String categoria;
  final String equipo;
  final String rival;
  final String? resultado;
  final DateTime? dia;
  final String? diaFormateado;
  final String? hora;
  final String? campo;
  final String? tipo;
  final bool cancelado;
  final int? golesFavor;
  final int? golesContra;

  /// Solo viene relleno cuando el calendario se consultó indicando un
  /// jugador concreto: true/false si el partido ya tiene convocatoria
  /// creada y el jugador está o no en ella, null si el partido todavía
  /// no tiene convocatoria (no aplica, no es lo mismo que "no
  /// convocado").
  final bool? convocado;

  /// El backend marca `descansa: true` cuando el equipo tiene un descanso
  /// registrado este fin de semana y ningún partido. Ausente en backends
  /// antiguos: se asume false y se mantiene el comportamiento anterior.
  final bool descansa;

  /// true si el Mutxamel juega de local (se pinta a la izquierda). Ausente
  /// en backends antiguos: se asume local, como se mostraba hasta ahora.
  final bool local;

  /// true si es local y se juega en Els Oms (lo dice el backend); null si no lo manda (se calcula con el campo).
  final bool? enCasaElsOms;

  /// El último partido ya se jugó y aún no tiene resultado. Ausente en backends
  /// antiguos: se asume false.
  final bool pendienteResultado;

  /// Solo en partidos-sin-convocatoria: si el partido ya tiene convocatoria (puede
  /// ocurrir con el pedido con incluirPartidoId). null en el resto de listados.
  final bool? tieneConvocatoria;

  /// Solo en el calendario de un jugador (JUGADOR/FAMILIAR): si ha justificado
  /// su ausencia a este partido y por qué, si todavía puede justificarla o
  /// retirarla (puedeJustificar) y hasta cuándo (limiteJustificacion).
  final bool ausenciaJustificada;
  final String? motivoAusencia;
  final bool puedeJustificar;
  final DateTime? limiteJustificacion;

  /// Solo en el calendario de un jugador: el partido es de otro equipo y el jugador
  /// juega en él como invitado autorizado ("Invitado con equipo").
  final bool invitado;

  /// Solo en la portada del Primer Equipo: el partido se está retransmitiendo (desde el inicio hasta
  /// el final). Ausente en backends antiguos: false.
  final bool enJuego;

  /// PRIMERA_PARTE, DESCANSO, SEGUNDA_PARTE o FINALIZADO; null si el partido no se ha retransmitido
  /// (o el backend es antiguo). Con el partido en juego `resultado` sigue vacío y el marcador va en
  /// golesFavor y golesContra.
  final String? fase;

  /// Goles del Mutxamel con el nombre de retransmisión y agrupados ("Pepe (2)"), como los manda el
  /// backend; solo con el partido retransmitido y FINALIZADO, vacía en otro caso.
  final List<String> goleadores;

  /// Reloj en directo (portada del Primer Equipo); null fuera de la primera parte, el descanso y la segunda
  /// parte, o en un backend antiguo.
  final RelojDirecto? reloj;

  /// Escudo del club rival (ruta relativa a la URL base del servidor; null si no tiene o el backend es antiguo) y si
  /// el rival es un equipo de nuestro club (se pinta nuestro escudo).
  final String? escudoRivalUrl;
  final bool rivalEsPropio;

  /// El rival se ha retirado de la competición: el partido no se juega. Lo manda el servidor (una sola regla); la app pone
  /// "Rival retirado" en lugar de la cuenta atrás o del resultado y no ofrece convocar, poner resultado ni directo.
  final bool rivalRetirado;

  /// El partido está suspendido (no es lo mismo que cancelado): sigue en el calendario a la espera de nueva fecha. El
  /// servidor manda `suspendido` y `motivoSuspension`; ausentes en un backend antiguo: false y null.
  final bool suspendido;
  final String? motivoSuspension;

  /// El rival como se enseña: sin las siglas de la entidad ("C.D. Salesianos Alicante" → "Salesianos Alicante"). Los
  /// equipos de nuestro club (el filial) siguen como vienen. Solo para pintar: [rival] no cambia.
  String get rivalVisible => nombreRivalVisible(rival, esPropio: rivalEsPropio);

  const MatchModel({
    this.id,
    this.equipoId,
    required this.categoria,
    required this.equipo,
    required this.rival,
    this.resultado,
    this.dia,
    this.diaFormateado,
    this.hora,
    this.campo,
    this.tipo,
    this.cancelado = false,
    this.golesFavor,
    this.golesContra,
    this.convocado,
    this.descansa = false,
    this.local = true,
    this.enCasaElsOms,
    this.pendienteResultado = false,
    this.tieneConvocatoria,
    this.ausenciaJustificada = false,
    this.motivoAusencia,
    this.puedeJustificar = false,
    this.limiteJustificacion,
    this.invitado = false,
    this.enJuego = false,
    this.fase,
    this.goleadores = const [],
    this.reloj,
    this.escudoRivalUrl,
    this.rivalEsPropio = false,
    this.rivalRetirado = false,
    this.suspendido = false,
    this.motivoSuspension,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'] as int?,
      equipoId: json['equipoId'] as int?,
      categoria: json['categoria'] ?? '',
      equipo: json['equipo'] ?? '',
      rival: json['rival'] ?? '',
      resultado: json['resultado'],
      dia: _parseFecha(json['dia']),
      diaFormateado: json['diaFormateado'],
      hora: json['hora'],
      campo: json['campo'],
      tipo: json['tipo'],
      // Ausente en respuestas antiguas/otros endpoints: por compatibilidad
      // se asume no cancelado si no viene informado.
      cancelado: json['cancelado'] as bool? ?? false,
      golesFavor: json['golesFavor'] as int?,
      golesContra: json['golesContra'] as int?,
      convocado: json['convocado'] as bool?,
      descansa: json['descansa'] as bool? ?? false,
      local: json['local'] as bool? ?? true,
      enCasaElsOms: json['enCasaElsOms'] as bool?,
      pendienteResultado: json['pendienteResultado'] as bool? ?? false,
      tieneConvocatoria: json['tieneConvocatoria'] as bool?,
      ausenciaJustificada: json['ausenciaJustificada'] as bool? ?? false,
      motivoAusencia: json['motivoAusencia'] as String?,
      puedeJustificar: json['puedeJustificar'] as bool? ?? false,
      limiteJustificacion: DateTime.tryParse(
        json['limiteJustificacion']?.toString() ?? '',
      ),
      invitado: json['invitado'] as bool? ?? false,
      enJuego: json['enJuego'] as bool? ?? false,
      fase: json['fase'] as String?,
      goleadores: (json['goleadores'] as List<dynamic>? ?? const [])
          .map((g) => g.toString())
          .toList(),
      reloj: RelojDirecto.desdeJson(json['reloj']),
      escudoRivalUrl: json['escudoRivalUrl'] as String?,
      rivalEsPropio: json['rivalEsPropio'] as bool? ?? false,
      rivalRetirado: json['rivalRetirado'] as bool? ?? false,
      suspendido: json['suspendido'] as bool? ?? false,
      motivoSuspension: json['motivoSuspension'] as String?,
    );
  }

  static DateTime? _parseFecha(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }

    return DateTime.tryParse(value.toString());
  }

  bool get esProximoPartido {
    return resultado == null && rival.trim().toUpperCase() != 'DESCANSA';
  }

  /// Resultado para mostrarlo con los equipos en orden local | visitante
  /// (el guardado es siempre "goles Mutxamel-goles rival").
  String? get marcadorLocalVisitante =>
      marcador.marcadorLocalVisitante(resultado, local: local);

  /// El marcador en directo para pintarlo local | visitante ("2 - 1"); null si el backend no manda los goles.
  String? get marcadorEnDirecto {
    final favor = golesFavor;
    final contra = golesContra;

    if (favor == null || contra == null) {
      return null;
    }

    return local ? '$favor - $contra' : '$contra - $favor';
  }

  bool get enDescanso => enJuego && fase == 'DESCANSO';

  /// El partido es del Primer Equipo (por el nombre del equipo, como lo decide el backend).
  bool get esPrimerEquipo => equipo.trim().toLowerCase() == 'primer equipo';

  /// Tiene ficha pública: es del Primer Equipo, es un partido de verdad (no un descanso) y el backend manda su id.
  bool get tieneFicha => esPrimerEquipo && id != null && !estaDescansando;

  /// Los goleadores solo se enseñan con el partido FINALIZADO.
  bool get tieneGoleadores => fase == 'FINALIZADO' && goleadores.isNotEmpty;

  bool get estaJugado {
    return resultado != null && resultado!.trim().isNotEmpty;
  }

  bool get estaDescansando {
    final rivalNormalizado = rival.trim().toUpperCase();

    return descansa ||
        rivalNormalizado.isEmpty ||
        rivalNormalizado == 'DESCANSA';
  }

  /// Indica si la fecha y hora del partido ya han pasado, con el mismo
  /// criterio que aplica el backend para aceptar la introducción de
  /// estadísticas (PUT /api/app/partidos/{id}/estadisticas lo rechaza si
  /// el partido todavía no se ha jugado). Si no se conoce la fecha, se
  /// asume que NO ha pasado (no se puede afirmar lo contrario).
  bool get esPartidoPasado {
    final fecha = dia;

    if (fecha == null) {
      return false;
    }

    final horaPartido = hora;
    DateTime limite;

    if (horaPartido != null && horaPartido.trim().isNotEmpty) {
      final partes = horaPartido.split(':');
      final horas = int.tryParse(partes.isNotEmpty ? partes[0] : '') ?? 0;
      final minutos = int.tryParse(partes.length > 1 ? partes[1] : '') ?? 0;

      limite = DateTime(fecha.year, fecha.month, fecha.day, horas, minutos);
    } else {
      // Sin hora conocida: se considera pasado a partir del día
      // siguiente, para no bloquear la introducción de resultado el
      // mismo día del partido por no conocer la hora exacta.
      limite = DateTime(fecha.year, fecha.month, fecha.day + 1);
    }

    return limite.isBefore(DateTime.now());
  }
}
