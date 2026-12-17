import 'package:material_ui/material_ui.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../../calendario/model/horario_club_model.dart';
import '../../calendario/model/lugares_entrenamiento_model.dart';

/// Dónde entrena un horario, para agrupar el día: las dos mitades del campo de Els Oms, el campo entero, Els Oms sin zona,
/// Fútbol Sala, Hogar Provincial y otros (otro lugar o sin lugar).
enum GrupoHorario {
  mitad1,
  mitad2,
  campoEntero,
  sinZona,
  futSala,
  hogar,
  otros,
}

/// El orden de los grupos en la lista del día.
const List<GrupoHorario> ordenGruposLista = [
  GrupoHorario.mitad1,
  GrupoHorario.mitad2,
  GrupoHorario.campoEntero,
  GrupoHorario.sinZona,
  GrupoHorario.futSala,
  GrupoHorario.hogar,
  GrupoHorario.otros,
];

GrupoHorario grupoDe(HorarioClubModel h) {
  final lugares = LugaresEntrenamientoModel.porDefecto.predefinidos;

  if (h.lugar == lugares[0]) {
    return switch (h.zona) {
      zonaMitad1 => GrupoHorario.mitad1,
      zonaMitad2 => GrupoHorario.mitad2,
      zonaCampoEntero => GrupoHorario.campoEntero,
      _ => GrupoHorario.sinZona,
    };
  }

  if (h.lugar == lugares[1]) return GrupoHorario.futSala;
  if (h.lugar == lugares[2]) return GrupoHorario.hogar;

  return GrupoHorario.otros;
}

String tituloGrupo(AppLocalizations t, GrupoHorario g) => switch (g) {
  GrupoHorario.mitad1 => t.trainingZoneHalf1,
  GrupoHorario.mitad2 => t.trainingZoneHalf2,
  GrupoHorario.campoEntero => t.trainingZoneWhole,
  GrupoHorario.sinZona => t.scheduleGroupNoZone,
  GrupoHorario.futSala => t.scheduleGroupFutsal,
  GrupoHorario.hogar => t.scheduleGroupHogar,
  GrupoHorario.otros => t.scheduleGroupOthers,
};

int _min(String hora) {
  final p = hora.split(':');

  return (int.tryParse(p[0]) ?? 0) * 60 +
      (p.length > 1 ? int.tryParse(p[1]) ?? 0 : 0);
}

/// «1 h», «1 h 30», «45 min»; sin hora de fin, «sin hora de fin». Vacío si la fin no es posterior al inicio.
String duracionTexto(AppLocalizations t, String hora, String? horaFin) {
  if (horaFin == null || horaFin.isEmpty) return t.scheduleDurationNoEnd;

  final m = _min(horaFin) - _min(hora);

  if (m <= 0) return '';

  final h = m ~/ 60;
  final r = m % 60;

  if (h == 0) return t.scheduleDurationMinutes(r);
  if (r == 0) return t.scheduleDurationHours(h);

  return t.scheduleDurationHoursMinutes(h, r);
}

/// El día como cuadrante: una columna por mitad del campo (Campo entero ocupa las dos), Els Oms sin zona, Fútbol Sala,
/// Hogar Provincial y Otros, con las horas a la izquierda y una línea cada hora y cada media hora. Se desplaza en
/// horizontal. Solo salen las columnas con horarios.
class CuadranteDia extends StatelessWidget {
  const CuadranteDia({
    super.key,
    required this.horarios,
    required this.colorDe,
    required this.onTap,
  });

  final List<HorarioClubModel> horarios;
  final Color Function(HorarioClubModel) colorDe;
  final void Function(HorarioClubModel) onTap;

  static const double _anchoHoras = 52;
  static const double _anchoColumna = 132;
  static const double _altoCabecera = 28;
  static const double _pxPorMinuto = 1;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    final grupos = {for (final h in horarios) h: grupoDe(h)};
    final presentes = grupos.values.toSet();
    final conElsOms =
        presentes.contains(GrupoHorario.mitad1) ||
        presentes.contains(GrupoHorario.mitad2) ||
        presentes.contains(GrupoHorario.campoEntero);

    // Las columnas: las dos mitades si hay algo en Els Oms Fútbol con zona; el resto, solo las que tienen horarios
    final columnas = <GrupoHorario>[
      if (conElsOms) ...[GrupoHorario.mitad1, GrupoHorario.mitad2],
      for (final g in [
        GrupoHorario.sinZona,
        GrupoHorario.futSala,
        GrupoHorario.hogar,
        GrupoHorario.otros,
      ])
        if (presentes.contains(g)) g,
    ];

    var ini = 15 * 60;
    var fin = 23 * 60;

    for (final h in horarios) {
      final a = _min(h.hora);
      final b = h.horaFin != null ? _min(h.horaFin!) : a + 90;

      if (a < ini) ini = (a ~/ 60) * 60;
      if (b > fin) fin = ((b + 59) ~/ 60) * 60;
    }

    final alto = (fin - ini) * _pxPorMinuto;
    final ancho = _anchoHoras + columnas.length * _anchoColumna;

    final bloques = <Widget>[];

    // Los carriles de cada columna: los que se solapan van uno al lado del otro (Campo entero, sobre sus dos mitades)
    void colocar(
      List<HorarioClubModel> lista,
      double izquierda,
      double anchoZona,
    ) {
      final ordenados = [...lista]
        ..sort((a, b) {
          final p = a.hora.compareTo(b.hora);

          return p != 0 ? p : a.ordenEquipo.compareTo(b.ordenEquipo);
        });
      final finCarril = <int>[];
      final carril = <HorarioClubModel, int>{};

      for (final h in ordenados) {
        final a = _min(h.hora);
        var k = finCarril.indexWhere((f) => f <= a);

        if (k < 0) {
          k = finCarril.length;
          finCarril.add(0);
        }

        finCarril[k] = h.horaFin != null ? _min(h.horaFin!) : a + 90;
        carril[h] = k;
      }

      final n = finCarril.isEmpty ? 1 : finCarril.length;

      for (final h in ordenados) {
        final a = _min(h.hora);
        final b = h.horaFin != null ? _min(h.horaFin!) : a + 90;
        final w = anchoZona / n;

        bloques.add(
          Positioned(
            left: izquierda + carril[h]! * w + 1,
            top: (a - ini) * _pxPorMinuto,
            width: w - 2,
            height: ((b - a) * _pxPorMinuto).clamp(18, double.infinity),
            child: Material(
              key: ValueKey('bloque-${h.id}'),
              color: h.activo ? colorDe(h) : Colors.grey,
              borderRadius: BorderRadius.circular(4),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onTap(h),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Text(
                    '${h.equipoNombre}\n${h.franja}'
                    '${duracionTexto(t, h.hora, h.horaFin).isEmpty ? '' : ' · ${duracionTexto(t, h.hora, h.horaFin)}'}',
                    overflow: TextOverflow.fade,
                    style: const TextStyle(color: Colors.white, fontSize: 11),
                  ),
                ),
              ),
            ),
          ),
        );
      }
    }

    for (var i = 0; i < columnas.length; i++) {
      final g = columnas[i];

      if (g == GrupoHorario.campoEntero) continue;

      colocar(
        [
          for (final h in horarios)
            if (grupos[h] == g) h,
        ],
        _anchoHoras + i * _anchoColumna,
        _anchoColumna,
      );
    }

    // Campo entero: un bloque ancho sobre Mitad 1 y Mitad 2
    final enteros = [
      for (final h in horarios)
        if (grupos[h] == GrupoHorario.campoEntero) h,
    ];

    if (enteros.isNotEmpty) {
      colocar(enteros, _anchoHoras, 2 * _anchoColumna);
    }

    final lineas = <Widget>[];

    for (var m = ini; m <= fin; m += 30) {
      final y = (m - ini) * _pxPorMinuto;
      final hora = m % 60 == 0;

      lineas.add(
        Positioned(
          left: 0,
          right: 0,
          top: y,
          child: Divider(
            height: 1,
            thickness: hora ? 1 : 0.5,
            color: hora ? colors.outline : colors.outlineVariant,
          ),
        ),
      );
      lineas.add(
        Positioned(
          left: 0,
          width: _anchoHoras - 4,
          top: y + 1,
          child: Text(
            hora ? '${(m ~/ 60).toString().padLeft(2, '0')}:00' : ':30',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: hora ? 11 : 9,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      key: const ValueKey('cuadrante-dia'),
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: ancho,
        height: _altoCabecera + alto + 8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: _altoCabecera,
              child: Row(
                children: [
                  const SizedBox(width: _anchoHoras),
                  for (final g in columnas)
                    SizedBox(
                      width: _anchoColumna,
                      child: Center(
                        child: Text(
                          tituloGrupo(t, g),
                          key: ValueKey('columna-${g.name}'),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              width: ancho,
              height: alto + 8,
              child: Stack(
                children: [
                  ...lineas,
                  // Las líneas verticales entre columnas
                  for (var i = 0; i <= columnas.length; i++)
                    Positioned(
                      left: _anchoHoras + i * _anchoColumna,
                      top: 0,
                      bottom: 0,
                      child: VerticalDivider(
                        width: 1,
                        color: colors.outlineVariant,
                      ),
                    ),
                  ...bloques,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
