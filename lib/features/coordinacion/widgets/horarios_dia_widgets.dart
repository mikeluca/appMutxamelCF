import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../../calendario/model/horario_club_model.dart';
import '../../calendario/model/lugares_entrenamiento_model.dart';
import '../utils/codigo_equipo.dart';
import '../utils/tramos_bloques.dart';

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

    // Bloques por tramos: en cada momento un horario ocupa el ancho libre de su sub-columna y el ancho cambia a lo largo
    // del bloque. Un horario son uno o varios rectángulos que se ven como una sola pieza (mismo color, sin separación,
    // el texto en el más grande). Campo entero cuenta en Mitad 1 y Mitad 2 y cubre las dos.
    List<Widget> construirBloques(int? resaltado, void Function(int?) cambiar) {
      final widgets = <Widget>[];

      int minutosFin(HorarioClubModel h) {
        final a = _min(h.hora);

        return h.horaFin != null ? _min(h.horaFin!) : a + 90;
      }

      int ordenFijo(HorarioClubModel a, HorarioClubModel b) {
        final p = _min(a.hora).compareTo(_min(b.hora));

        return p != 0 ? p : a.ordenEquipo.compareTo(b.ordenEquipo);
      }

      void dibujar(
        HorarioClubModel h,
        List<RectanguloTramo> rectangulos,
        double izquierdaZona,
        double anchoZona,
      ) {
        final mayor = indiceRectanguloMayor(rectangulos);
        final color = h.activo ? colorDe(h) : Colors.grey;

        for (var j = 0; j < rectangulos.length; j++) {
          final r = rectangulos[j];
          final primero = j == 0;
          final ultimo = j == rectangulos.length - 1;
          final conTexto = j == mayor;
          final ancho = r.ancho * anchoZona;
          final alto = (r.fin - r.inicio) * _pxPorMinuto;
          final previo = j > 0 ? rectangulos[j - 1] : null;
          final siguiente = j < rectangulos.length - 1
              ? rectangulos[j + 1]
              : null;
          // Separación entre horarios distintos: 1 px por cada lado en los bordes que no tocan otro trozo del mismo horario
          // (2 px entre dos horarios); los trozos del mismo horario quedan pegados
          final arriba = previo == null ? 1.0 : 0.0;
          final abajo = siguiente == null ? 1.0 : 0.0;
          // Sin umbral de ancho: el nombre completo sale siempre que quepa de verdad (medido con un TextPainter, una línea);
          // si no, el código corto. La franja: completa, solo la hora de inicio o nada según el sitio.
          final disponible = ancho - 2 - 8;
          final cabeNombre =
              conTexto &&
              anchoTexto(h.equipoNombre, _estiloNombreBloque) <= disponible;
          final segundaLinea = cabeNombre && alto >= 36
              ? franjaQueCabe(h.franja, h.hora, _estiloFranjaBloque, disponible)
              : '';

          widgets.add(
            Positioned(
              key: ValueKey(conTexto ? 'bloque-${h.id}' : 'rect-${h.id}-$j'),
              left: izquierdaZona + r.izquierda * anchoZona + 1,
              top: (r.inicio - ini) * _pxPorMinuto + arriba,
              width: ancho - 2,
              height: math.max(1, alto - arriba - abajo),
              child: MouseRegion(
                onEnter: (_) => cambiar(h.id),
                onExit: (_) => cambiar(null),
                child: GestureDetector(
                  onTap: () => onTap(h),
                  child: Container(
                    decoration: BoxDecoration(
                      color: resaltado == h.id
                          ? Color.alphaBlend(
                              Colors.white.withValues(alpha: 0.18),
                              color,
                            )
                          : color,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(primero ? 4 : 0),
                        bottom: Radius.circular(ultimo ? 4 : 0),
                      ),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (cabeNombre)
                          Padding(
                            padding: const EdgeInsets.all(4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  h.equipoNombre,
                                  maxLines: 1,
                                  softWrap: false,
                                  overflow: TextOverflow.clip,
                                  style: _estiloNombreBloque,
                                ),
                                if (segundaLinea.isNotEmpty)
                                  Text(
                                    segundaLinea,
                                    maxLines: 1,
                                    softWrap: false,
                                    overflow: TextOverflow.clip,
                                    style: _estiloFranjaBloque,
                                  ),
                              ],
                            ),
                          )
                        else if (conTexto)
                          _CodigoBloque(
                            codigo: codigoEquipo(h.equipoNombre),
                            hora: alto >= 36 && ancho >= 34 ? h.hora : null,
                          ),
                        ..._separadores(r, previo, true, ancho - 2),
                        ..._separadores(r, siguiente, false, ancho - 2),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }
      }

      final porGrupo = <GrupoHorario, List<HorarioClubModel>>{};

      for (final h in horarios) {
        (porGrupo[grupos[h]!] ??= []).add(h);
      }

      final enteros = porGrupo[GrupoHorario.campoEntero] ?? const [];

      for (var i = 0; i < columnas.length; i++) {
        final g = columnas[i];
        final lista = [
          ...?porGrupo[g],
          if (g == GrupoHorario.mitad1 || g == GrupoHorario.mitad2) ...enteros,
        ]..sort(ordenFijo);

        if (lista.isEmpty) continue;

        final res = tramosDeBloques([
          for (var k = 0; k < lista.length; k++)
            BloqueEntrada(
              id: k,
              inicio: _min(lista[k].hora),
              fin: minutosFin(lista[k]),
              todoAncho: grupos[lista[k]] == GrupoHorario.campoEntero,
            ),
        ]);

        for (var k = 0; k < lista.length; k++) {
          if (grupos[lista[k]] == GrupoHorario.campoEntero) continue;

          dibujar(
            lista[k],
            res[k]!,
            _anchoHoras + i * _anchoColumna,
            _anchoColumna,
          );
        }
      }

      // Campo entero: un rectángulo a todo el ancho sobre Mitad 1 y Mitad 2
      for (final h in enteros) {
        dibujar(
          h,
          [
            RectanguloTramo(
              inicio: _min(h.hora),
              fin: minutosFin(h),
              izquierda: 0,
              ancho: 1,
            ),
          ],
          _anchoHoras,
          2 * _anchoColumna,
        );
      }

      return widgets;
    }

    int? resaltado;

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
                  Positioned.fill(
                    child: StatefulBuilder(
                      builder: (context, setLocal) => Stack(
                        children: construirBloques(
                          resaltado,
                          (v) => setLocal(() => resaltado = v),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const _estiloNombreBloque = TextStyle(
  color: Colors.white,
  fontSize: 11,
  fontWeight: FontWeight.bold,
);
const _estiloFranjaBloque = TextStyle(color: Colors.white, fontSize: 11);

/// Ancho (px) de [texto] en una sola línea con [estilo].
double anchoTexto(String texto, TextStyle estilo) => (TextPainter(
  text: TextSpan(text: texto, style: estilo),
  maxLines: 1,
  textDirection: TextDirection.ltr,
)..layout()).width;

/// La franja completa si cabe en [disponible] px; si no, solo la hora de inicio si cabe; si no, nada.
String franjaQueCabe(
  String franja,
  String hora,
  TextStyle estilo,
  double disponible,
) {
  if (anchoTexto(franja, estilo) <= disponible) return franja;
  if (anchoTexto(hora, estilo) <= disponible) return hora;

  return '';
}

/// Franjas de 1 px del color de fondo en el borde superior (o inferior) de un trozo, solo en la parte que no cubre el
/// trozo contiguo del mismo horario (el «escalón»): ahí el borde da a otro horario o al vacío; donde se tocan no hay línea.
List<Widget> _separadores(
  RectanguloTramo r,
  RectanguloTramo? vecino,
  bool arriba,
  double anchoPx,
) {
  if (vecino == null) return const [];

  final a = r.izquierda;
  final b = r.izquierda + r.ancho;
  final va = vecino.izquierda;
  final vb = vecino.izquierda + vecino.ancho;
  final tramos = <(double, double)>[
    if (va > a) (a, math.min(va, b)),
    if (vb < b) (math.max(vb, a), b),
  ];

  return [
    for (final (desde, hasta) in tramos)
      if (hasta > desde)
        Positioned(
          left: (desde - a) / r.ancho * anchoPx,
          width: (hasta - desde) / r.ancho * anchoPx,
          top: arriba ? 0 : null,
          bottom: arriba ? null : 0,
          height: 1,
          child: const ColoredBox(color: Colors.white),
        ),
  ];
}

/// El código corto del equipo, centrado, y debajo la hora de inicio si cabe. Nunca se recorta con «…»: empieza en 0,8 rem
/// (12,8 px) y baja hasta 0,62 rem (9,9 px) si no cabe; «1er Equipo» puede partirse por el espacio; si ni así cabe, se ve
/// lo que quepa.
class _CodigoBloque extends StatelessWidget {
  const _CodigoBloque({required this.codigo, this.hora});

  final String codigo;
  final String? hora;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final disponible = c.maxWidth - 4;
        var tam = 12.8;

        double ancho(double t) => (TextPainter(
          text: TextSpan(
            text: codigo,
            style: TextStyle(fontSize: t, fontWeight: FontWeight.bold),
          ),
          textDirection: TextDirection.ltr,
        )..layout()).width;

        while (ancho(tam) > disponible && tam > 9.92) {
          tam = math.max(9.92, tam - 0.32);
        }

        final partir = ancho(tam) > disponible && codigo.contains(' ');
        final conHora = hora != null && !partir;

        return ClipRect(
          child: Center(
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    codigo,
                    textAlign: TextAlign.center,
                    softWrap: partir,
                    overflow: TextOverflow.clip,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: tam,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (conHora)
                    Text(
                      hora!,
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
