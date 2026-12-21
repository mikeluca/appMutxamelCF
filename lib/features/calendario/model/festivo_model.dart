import '../../../core/utils/backend_date.dart';
import '../../../core/version/tema_arranque.dart';

/// "dd/MM" (22/12): como se enseñan las fechas de un festivo.
String formatearDiaMes(DateTime fecha) =>
    '${fecha.day.toString().padLeft(2, '0')}/${fecha.month.toString().padLeft(2, '0')}';

/// Un festivo del equipo que cae en el rango del calendario (nombre y fechas, ambas incluidas): el periodo entero, aunque
/// empiece antes o acabe después del rango consultado.
class FestivoModel {
  const FestivoModel({
    required this.nombre,
    required this.fechaInicio,
    required this.fechaFin,
  });

  final String nombre;
  final DateTime fechaInicio;
  final DateTime fechaFin;

  factory FestivoModel.fromJson(Map<String, dynamic> json) => FestivoModel(
    nombre: json['nombre'] as String? ?? '',
    fechaInicio: parseFechaBackend(json['fechaInicio'])!,
    fechaFin: parseFechaBackend(json['fechaFin'])!,
  );

  /// true si el día (sin hora) cae entre el inicio y el fin, ambos incluidos.
  bool contiene(DateTime dia) {
    final d = DateTime(dia.year, dia.month, dia.day);
    final i = DateTime(fechaInicio.year, fechaInicio.month, fechaInicio.day);
    final f = DateTime(fechaFin.year, fechaFin.month, fechaFin.day);

    return !d.isBefore(i) && !d.isAfter(f);
  }

  /// "22/12 – 06/01", o "08/12" si dura un solo día.
  String get rangoTexto {
    final mismoDia =
        fechaInicio.year == fechaFin.year &&
        fechaInicio.month == fechaFin.month &&
        fechaInicio.day == fechaFin.day;

    return mismoDia
        ? formatearDiaMes(fechaInicio)
        : '${formatearDiaMes(fechaInicio)} – ${formatearDiaMes(fechaFin)}';
  }

  @override
  bool operator ==(Object other) =>
      other is FestivoModel &&
      other.nombre == nombre &&
      other.fechaInicio == fechaInicio &&
      other.fechaFin == fechaFin;

  @override
  int get hashCode => Object.hash(nombre, fechaInicio, fechaFin);
}

/// Un periodo festivo de la gestión (coordinador y ADMIN_APP).
class PeriodoFestivoModel {
  const PeriodoFestivoModel({
    this.id,
    required this.nombre,
    required this.fechaInicio,
    required this.fechaFin,
    required this.dias,
    required this.todoElClub,
    this.categorias = const [],
    this.temaArranque = TemaArranque.ninguno,
    this.soloTema = false,
  });

  final int? id;
  final String nombre;
  final DateTime fechaInicio;
  final DateTime fechaFin;

  /// Los días que dura, con los dos extremos.
  final int dias;
  final bool todoElClub;
  final List<String> categorias;

  /// El tema de la pantalla de arranque mientras dura el periodo (solo de todo el club).
  final TemaArranque temaArranque;

  /// Solo sirve para el tema: no quita entrenamientos ni avisa.
  final bool soloTema;

  factory PeriodoFestivoModel.fromJson(Map<String, dynamic> json) {
    final inicio = parseFechaBackend(json['fechaInicio'])!;
    final fin = parseFechaBackend(json['fechaFin'])!;

    return PeriodoFestivoModel(
      id: json['id'] as int?,
      nombre: json['nombre'] as String? ?? '',
      fechaInicio: inicio,
      fechaFin: fin,
      dias:
          (json['dias'] as num?)?.toInt() ??
          DateTime.utc(fin.year, fin.month, fin.day)
                  .difference(
                    DateTime.utc(inicio.year, inicio.month, inicio.day),
                  )
                  .inDays +
              1,
      todoElClub: json['todoElClub'] as bool? ?? true,
      categorias: [
        for (final c in json['categorias'] as List<dynamic>? ?? []) c as String,
      ],
      temaArranque: TemaArranque.desdeServidor(json['temaArranque']),
      soloTema: json['soloTema'] as bool? ?? false,
    );
  }
}

/// Lo que ha hecho crear, editar o borrar un festivo con los entrenamientos.
class ResumenFestivoModel {
  const ResumenFestivoModel({
    this.sesionesBorradas = 0,
    this.sesionesCanceladas = 0,
    this.equiposAvisados = 0,
    this.sesionesRegeneradas = 0,
    this.soloTema = false,
  });

  final int sesionesBorradas;
  final int sesionesCanceladas;
  final int equiposAvisados;
  final int sesionesRegeneradas;

  /// El periodo guardado era "solo tema": el resumen no habla de entrenamientos.
  final bool soloTema;

  factory ResumenFestivoModel.fromJson(Map<String, dynamic>? json) =>
      ResumenFestivoModel(
        sesionesBorradas: (json?['sesionesBorradas'] as num?)?.toInt() ?? 0,
        sesionesCanceladas: (json?['sesionesCanceladas'] as num?)?.toInt() ?? 0,
        equiposAvisados: (json?['equiposAvisados'] as num?)?.toInt() ?? 0,
        sesionesRegeneradas:
            (json?['sesionesRegeneradas'] as num?)?.toInt() ?? 0,
      );

  ResumenFestivoModel conSoloTema(bool soloTema) => ResumenFestivoModel(
    sesionesBorradas: sesionesBorradas,
    sesionesCanceladas: sesionesCanceladas,
    equiposAvisados: equiposAvisados,
    sesionesRegeneradas: sesionesRegeneradas,
    soloTema: soloTema,
  );

  /// Los entrenamientos que se han quitado (borrados + cancelados).
  int get quitados => sesionesBorradas + sesionesCanceladas;

  bool get sinCambios =>
      quitados == 0 && sesionesRegeneradas == 0 && equiposAvisados == 0;
}
