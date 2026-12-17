import '../utils/franja_horas.dart';

/// Horario semanal fijo de entrenamiento de un equipo (p.ej. "todos los
/// martes a las 18:00 en el campo municipal"). Cada alta/edición dispara,
/// en el backend, la generación inmediata de las sesiones concretas
/// correspondientes.
String? _horaOpcional(Object? valor) {
  final texto = valor?.toString().trim();

  return texto == null || texto.isEmpty ? null : texto;
}

class HorarioEntrenamientoModel {
  final int id;
  final int equipoId;
  final String equipo;

  /// 1 = lunes ... 7 = domingo.
  final int diaSemana;

  /// Formato "HH:mm".
  final String hora;

  /// Formato "HH:mm"; opcional (los horarios antiguos no la tienen).
  final String? horaFin;
  final String? lugar;

  /// Solo la manda el servidor al cuerpo técnico y a coordinación; para el resto es null.
  final String? observaciones;

  /// MITAD_1, MITAD_2 o CAMPO_ENTERO; solo con el lugar Els Oms Fútbol (si no, null).
  final String? zona;
  final bool activo;

  const HorarioEntrenamientoModel({
    required this.id,
    required this.equipoId,
    required this.equipo,
    required this.diaSemana,
    required this.hora,
    this.horaFin,
    this.lugar,
    this.observaciones,
    this.zona,
    required this.activo,
  });

  factory HorarioEntrenamientoModel.fromJson(Map<String, dynamic> json) {
    return HorarioEntrenamientoModel(
      id: json['id'] as int,
      equipoId: json['equipoId'] as int,
      equipo: json['equipo'] as String? ?? '',
      diaSemana: json['diaSemana'] as int,
      hora: json['hora'] as String? ?? '',
      horaFin: _horaOpcional(json['horaFin']),
      lugar: json['lugar'] as String?,
      observaciones: _horaOpcional(json['observaciones']),
      zona: _horaOpcional(json['zona']),
      activo: json['activo'] as bool? ?? true,
    );
  }

  /// "18:00–19:30", o solo "18:00" sin hora de fin.
  String get franja => franjaHoras(hora, horaFin);
}
