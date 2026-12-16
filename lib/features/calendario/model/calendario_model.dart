import '../../matches/models/match_model.dart';
import 'festivo_model.dart';
import 'sesion_entrenamiento_model.dart';

enum TipoItemCalendario { entrenamiento, partido }

/// Elemento genérico del calendario (una sesión de entrenamiento o un
/// partido) normalizado para poder pintarlos juntos en una misma lista,
/// ordenados cronológicamente.
class ItemCalendario {
  final TipoItemCalendario tipo;
  final DateTime fecha;
  final String? hora;

  /// La hora para pintar: la franja "18:00–19:30" de un entrenamiento con hora de fin, o la hora sola.
  final String? horaMostrada;
  final bool cancelado;
  final SesionEntrenamientoModel? sesion;
  final MatchModel? partido;

  const ItemCalendario._({
    required this.tipo,
    required this.fecha,
    this.hora,
    this.horaMostrada,
    required this.cancelado,
    this.sesion,
    this.partido,
  });

  factory ItemCalendario.deSesion(SesionEntrenamientoModel sesion) {
    return ItemCalendario._(
      tipo: TipoItemCalendario.entrenamiento,
      fecha: sesion.fecha,
      hora: sesion.hora,
      horaMostrada: sesion.franja,
      cancelado: sesion.cancelada,
      sesion: sesion,
    );
  }

  factory ItemCalendario.dePartido(MatchModel partido) {
    return ItemCalendario._(
      tipo: TipoItemCalendario.partido,
      fecha: partido.dia ?? DateTime.now(),
      hora: partido.hora,
      horaMostrada: partido.hora,
      cancelado: partido.cancelado,
      partido: partido,
    );
  }

  bool get esEntrenamiento => tipo == TipoItemCalendario.entrenamiento;

  /// true si la fecha (sin tener en cuenta la hora) es hoy o posterior.
  bool esFuturoRespectoA(DateTime hoy) {
    final soloFecha = DateTime(fecha.year, fecha.month, fecha.day);
    final soloHoy = DateTime(hoy.year, hoy.month, hoy.day);

    return !soloFecha.isBefore(soloHoy);
  }
}

/// Respuesta combinada del calendario de un equipo: sesiones de
/// entrenamiento y partidos dentro de un mismo rango de fechas.
class CalendarioModel {
  final List<SesionEntrenamientoModel> sesiones;
  final List<MatchModel> partidos;

  /// Los festivos del equipo que tocan el rango (para pintarlos).
  final List<FestivoModel> festivos;

  /// Si quien pregunta puede crear, editar y borrar el horario semanal (coordinador y ADMIN_APP). Un servidor que aún
  /// no lo manda se trata como que sí, que era lo de antes.
  final bool puedeGestionarHorario;

  const CalendarioModel({
    required this.sesiones,
    required this.partidos,
    this.festivos = const [],
    this.puedeGestionarHorario = true,
  });

  factory CalendarioModel.fromJson(Map<String, dynamic> json) {
    final sesionesJson = json['sesiones'] as List<dynamic>? ?? [];
    final partidosJson = json['partidos'] as List<dynamic>? ?? [];

    return CalendarioModel(
      sesiones: sesionesJson
          .map(
            (item) =>
                SesionEntrenamientoModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      partidos: partidosJson
          .map((item) => MatchModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      festivos: [
        for (final f in json['festivos'] as List<dynamic>? ?? [])
          FestivoModel.fromJson(f as Map<String, dynamic>),
      ],
      puedeGestionarHorario: json['puedeGestionarHorario'] as bool? ?? true,
    );
  }

  /// Todos los elementos (sesiones + partidos) combinados y ordenados
  /// cronológicamente (y, a igual fecha, por hora).
  List<ItemCalendario> get itemsOrdenados {
    final items = <ItemCalendario>[
      ...sesiones.map(ItemCalendario.deSesion),
      ...partidos.map(ItemCalendario.dePartido),
    ];

    items.sort((a, b) {
      final comparacionFecha = a.fecha.compareTo(b.fecha);

      if (comparacionFecha != 0) return comparacionFecha;

      return (a.hora ?? '').compareTo(b.hora ?? '');
    });

    return items;
  }
}
