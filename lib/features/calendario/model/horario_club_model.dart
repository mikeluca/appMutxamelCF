/// Un horario semanal de cualquier equipo del club (`GET /api/app/horarios-entrenamiento/club`).
class HorarioClubModel {
  final int id;
  final int equipoId;
  final String equipoNombre;
  final String categoria;

  /// Posición del equipo en el orden del club (1, 2, 3...).
  final int ordenEquipo;

  /// 1 = lunes ... 7 = domingo.
  final int diaSemana;

  /// "HH:mm".
  final String hora;
  final String? horaFin;
  final String? lugar;
  final String? observaciones;
  final String? zona;
  final bool activo;

  const HorarioClubModel({
    required this.id,
    required this.equipoId,
    required this.equipoNombre,
    required this.categoria,
    required this.ordenEquipo,
    required this.diaSemana,
    required this.hora,
    this.horaFin,
    this.lugar,
    this.observaciones,
    this.zona,
    required this.activo,
  });

  factory HorarioClubModel.fromJson(Map<String, dynamic> json) {
    String? opcional(Object? v) {
      final t = v?.toString().trim();

      return t == null || t.isEmpty ? null : t;
    }

    return HorarioClubModel(
      id: (json['id'] as num).toInt(),
      equipoId: (json['equipoId'] as num).toInt(),
      equipoNombre: json['equipoNombre']?.toString() ?? '',
      categoria: json['categoria']?.toString() ?? '',
      ordenEquipo: (json['ordenEquipo'] as num?)?.toInt() ?? 0,
      diaSemana: (json['diaSemana'] as num).toInt(),
      hora: json['hora']?.toString() ?? '',
      horaFin: opcional(json['horaFin']),
      lugar: opcional(json['lugar']),
      observaciones: opcional(json['observaciones']),
      zona: opcional(json['zona']),
      activo: json['activo'] as bool? ?? true,
    );
  }

  /// "18:00–19:30" o "18:00".
  String get franja {
    final fin = horaFin;

    return fin == null ? hora : '$hora–$fin';
  }
}

/// Un equipo activo de la temporada sin ningún horario activo.
class EquipoSinHorarioModel {
  final int id;
  final String nombre;
  final String categoria;

  const EquipoSinHorarioModel({
    required this.id,
    required this.nombre,
    required this.categoria,
  });

  factory EquipoSinHorarioModel.fromJson(Map<String, dynamic> json) {
    return EquipoSinHorarioModel(
      id: (json['id'] as num).toInt(),
      nombre: json['nombre']?.toString() ?? '',
      categoria: json['categoria']?.toString() ?? '',
    );
  }
}

/// Un equipo para elegirlo al añadir un horario.
class EquipoOpcion {
  final int id;
  final String nombre;

  const EquipoOpcion(this.id, this.nombre);
}

/// La respuesta de `/club`: todos los horarios de la temporada, los equipos sin horario y los lugares usados.
class CuadranteClubModel {
  final List<HorarioClubModel> horarios;
  final List<EquipoSinHorarioModel> equiposSinHorario;
  final List<String> lugares;

  const CuadranteClubModel({
    this.horarios = const [],
    this.equiposSinHorario = const [],
    this.lugares = const [],
  });

  factory CuadranteClubModel.fromJson(Map<String, dynamic> json) {
    return CuadranteClubModel(
      horarios: [
        for (final h in json['horarios'] as List<dynamic>? ?? [])
          HorarioClubModel.fromJson(h as Map<String, dynamic>),
      ],
      equiposSinHorario: [
        for (final e in json['equiposSinHorario'] as List<dynamic>? ?? [])
          EquipoSinHorarioModel.fromJson(e as Map<String, dynamic>),
      ],
      lugares: [
        for (final l in json['lugares'] as List<dynamic>? ?? []) l.toString(),
      ],
    );
  }

  /// Las categorías en el orden del club: primero las de los horarios (por el orden de su equipo), después las que solo
  /// tienen equipos sin horario.
  List<String> get categorias {
    final resultado = <String>[];
    final ordenados = [...horarios]
      ..sort((a, b) => a.ordenEquipo.compareTo(b.ordenEquipo));

    for (final c in [
      ...ordenados.map((h) => h.categoria),
      ...equiposSinHorario.map((e) => e.categoria),
    ]) {
      if (c.isNotEmpty && !resultado.contains(c)) resultado.add(c);
    }

    return resultado;
  }

  /// Todos los equipos en el orden del club. Los de los horarios llevan su posición; los que no tienen horario ocupan
  /// los huecos libres, en el orden en que los manda el servidor.
  List<EquipoOpcion> get equipos {
    final conHorario = <int, HorarioClubModel>{};

    for (final h in horarios) {
      conHorario.putIfAbsent(h.equipoId, () => h);
    }

    final extra = [
      for (final e in equiposSinHorario)
        if (!conHorario.containsKey(e.id)) e,
    ];
    final usados = {for (final h in conHorario.values) h.ordenEquipo};
    final entradas = <({int orden, EquipoOpcion equipo})>[
      for (final h in conHorario.values)
        (
          orden: h.ordenEquipo,
          equipo: EquipoOpcion(h.equipoId, h.equipoNombre),
        ),
    ];

    var siguiente = 1;

    for (final e in extra) {
      while (usados.contains(siguiente)) {
        siguiente++;
      }

      usados.add(siguiente);
      entradas.add((orden: siguiente, equipo: EquipoOpcion(e.id, e.nombre)));
    }

    entradas.sort((a, b) => a.orden.compareTo(b.orden));

    return [for (final e in entradas) e.equipo];
  }
}
