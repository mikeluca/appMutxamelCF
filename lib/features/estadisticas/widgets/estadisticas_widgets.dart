import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../models/estadisticas_model.dart';

/// Colores de la racha (verde, gris, rojo) y de las barras; valen en tema claro y oscuro.
class ColoresEstadisticas {
  ColoresEstadisticas._();

  static const Color ganado = Color(0xFF2E9E4F);
  static const Color empatado = Color(0xFF8A949A);
  static const Color perdido = Color(0xFFD62828);

  static Color letra(String letra) => switch (letra) {
    'G' => ganado,
    'P' => perdido,
    _ => empatado,
  };
}

/// La letra de la racha en el idioma de la app (G/E/P; en inglés W/D/L).
String letraRacha(AppLocalizations t, String letra) => switch (letra) {
  'G' => t.statsWonShort,
  'P' => t.statsLostShort,
  _ => t.statsDrawnShort,
};

/// Avatar de un jugador: su foto si viene; si no, las iniciales (o el dorsal si no hay nombre).
class AvatarEstadistica extends StatelessWidget {
  final String? fotoBase64;
  final String iniciales;
  final double radio;

  const AvatarEstadistica({
    super.key,
    this.fotoBase64,
    required this.iniciales,
    this.radio = 20,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foto = fotoBase64;

    if (foto != null && foto.isNotEmpty) {
      try {
        final bytes = base64Decode(foto);

        return CircleAvatar(
          key: const ValueKey('avatar-foto'),
          radius: radio,
          backgroundColor: colors.primaryContainer,
          child: ClipOval(
            child: Image.memory(
              bytes,
              width: radio * 2,
              height: radio * 2,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _iniciales(colors),
            ),
          ),
        );
      } catch (_) {}
    }

    return _iniciales(colors);
  }

  Widget _iniciales(ColorScheme colors) => CircleAvatar(
    key: const ValueKey('avatar-iniciales'),
    radius: radio,
    backgroundColor: colors.primaryContainer,
    child: Text(
      iniciales,
      style: TextStyle(
        color: colors.onPrimaryContainer,
        fontWeight: FontWeight.bold,
        fontSize: radio * 0.75,
      ),
    ),
  );
}

/// Una ficha pequeña con una cifra y su etiqueta.
class FichaCifra extends StatelessWidget {
  final String etiqueta;
  final String valor;

  const FichaCifra({super.key, required this.etiqueta, required this.valor});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      constraints: const BoxConstraints(minWidth: 62),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            valor,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),
          Text(
            etiqueta,
            style: TextStyle(fontSize: 11, color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// PJ · G · E · P · GF · GC y posición/puntos (si vienen), en fichas.
class ResumenFichas extends StatelessWidget {
  final ResumenEquipo resumen;

  const ResumenFichas({super.key, required this.resumen});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Wrap(
      key: const ValueKey('estadisticas-resumen'),
      spacing: 8,
      runSpacing: 8,
      children: [
        FichaCifra(etiqueta: t.statsPlayedShort, valor: '${resumen.jugados}'),
        FichaCifra(etiqueta: t.statsWonShort, valor: '${resumen.ganados}'),
        FichaCifra(etiqueta: t.statsDrawnShort, valor: '${resumen.empatados}'),
        FichaCifra(etiqueta: t.statsLostShort, valor: '${resumen.perdidos}'),
        FichaCifra(
          etiqueta: t.statsGoalsForShort,
          valor: '${resumen.golesFavor}',
        ),
        FichaCifra(
          etiqueta: t.statsGoalsAgainstShort,
          valor: '${resumen.golesContra}',
        ),
        if (resumen.posicion != null)
          FichaCifra(etiqueta: t.statsPosition, valor: '${resumen.posicion}º'),
        if (resumen.puntos != null)
          FichaCifra(etiqueta: t.statsPoints, valor: '${resumen.puntos}'),
      ],
    );
  }
}

/// El texto corto de la jornada de un partido de la racha: "J13", o "Copa" si no tiene jornada.
String jornadaRacha(AppLocalizations t, RachaPartido p) =>
    p.jornada == null ? t.statsCup : t.statsRound(p.jornada!);

/// La racha: un cuadrado por partido (G verde, E gris, P rojo) con la jornada debajo. El orden es el inverso al de la
/// API (que viene del más antiguo al más reciente): el último partido jugado, a la izquierda. Con scroll horizontal si
/// no caben.
class FilaRacha extends StatelessWidget {
  final List<RachaPartido> racha;
  final void Function(RachaPartido partido)? alTocar;

  const FilaRacha({super.key, required this.racha, this.alTocar});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      key: const ValueKey('estadisticas-racha'),
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final p in racha.reversed)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Semantics(
                button: true,
                label: '${jornadaRacha(t, p)}, ${p.resultado} ${p.rival}',
                excludeSemantics: true,
                child: Tooltip(
                  message:
                      '${jornadaRacha(t, p)} · ${p.resultado} · ${p.rival}',
                  child: InkWell(
                    key: ValueKey('racha-${p.partidoId}'),
                    borderRadius: BorderRadius.circular(6),
                    onTap: alTocar == null ? null : () => alTocar!(p),
                    child: SizedBox(
                      width: 44,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: ColoresEstadisticas.letra(p.letra),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              letraRacha(t, p.letra),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            jornadaRacha(t, p),
                            key: ValueKey('racha-jornada-${p.partidoId}'),
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Un bloque de líderes (Goles, Minutos o Tarjetas) con los 3 primeros; el primero, más destacado.
class BloqueLideres extends StatelessWidget {
  final String titulo;
  final List<JugadorFila> jugadores;
  final String Function(JugadorFila) valor;
  final void Function(JugadorFila)? alTocar;

  const BloqueLideres({
    super.key,
    required this.titulo,
    required this.jugadores,
    required this.valor,
    this.alTocar,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final primeros = jugadores.take(3).toList();

    return Card(
      key: ValueKey('lideres-$titulo'),
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo.toUpperCase(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < primeros.length; i++)
              _FilaLider(
                jugador: primeros[i],
                destacado: i == 0,
                valor: valor(primeros[i]),
                alTocar: alTocar == null || primeros[i].menor
                    ? null
                    : () => alTocar!(primeros[i]),
              ),
          ],
        ),
      ),
    );
  }
}

class _FilaLider extends StatelessWidget {
  final JugadorFila jugador;
  final bool destacado;
  final String valor;
  final VoidCallback? alTocar;

  const _FilaLider({
    required this.jugador,
    required this.destacado,
    required this.valor,
    this.alTocar,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      key: ValueKey('lider-${jugador.jugadorId}'),
      onTap: alTocar,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: destacado ? 6 : 4),
        child: Row(
          children: [
            AvatarEstadistica(
              fotoBase64: jugador.fotoBase64,
              iniciales: jugador.dorsal?.toString() ?? jugador.iniciales,
              radio: destacado ? 26 : 18,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                jugador.nombre,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: destacado ? 17 : 14,
                  fontWeight: destacado ? FontWeight.bold : FontWeight.normal,
                  color: colors.onSurface,
                ),
              ),
            ),
            Text(
              valor,
              style: TextStyle(
                fontSize: destacado ? 18 : 14,
                fontWeight: FontWeight.bold,
                color: colors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// El orden de la lista de la plantilla.
enum OrdenPlantilla { goles, minutos, partidos, tarjetas, dorsal }

List<JugadorFila> ordenarPlantilla(
  List<JugadorFila> jugadores,
  OrdenPlantilla orden,
) {
  int porNombre(JugadorFila a, JugadorFila b) =>
      a.nombre.toLowerCase().compareTo(b.nombre.toLowerCase());

  final lista = [...jugadores];

  lista.sort((a, b) {
    final c = switch (orden) {
      OrdenPlantilla.goles => b.goles.compareTo(a.goles),
      OrdenPlantilla.minutos => b.minutos.compareTo(a.minutos),
      OrdenPlantilla.partidos => b.jugados.compareTo(a.jugados),
      OrdenPlantilla.tarjetas =>
        b.rojas != a.rojas
            ? b.rojas.compareTo(a.rojas)
            : b.amarillas.compareTo(a.amarillas),
      OrdenPlantilla.dorsal => (a.dorsal ?? 999).compareTo(b.dorsal ?? 999),
    };

    if (c != 0) return c;

    // Desempates: goles y minutos, y por último el nombre.
    final g = b.goles.compareTo(a.goles);
    if (g != 0 && orden != OrdenPlantilla.dorsal) return g;

    return porNombre(a, b);
  });

  return lista;
}

/// La plantilla: desplegable de orden, una fila de cabecera y una fila por jugador con cada dato en su columna de ancho
/// fijo (PJ, Min., Goles, TA, TR). Un menor no se puede tocar.
class ListaPlantilla extends StatefulWidget {
  final List<JugadorFila> jugadores;
  final bool minutosCompletos;
  final void Function(JugadorFila)? alTocar;

  const ListaPlantilla({
    super.key,
    required this.jugadores,
    required this.minutosCompletos,
    this.alTocar,
  });

  @override
  State<ListaPlantilla> createState() => _ListaPlantillaState();
}

class _ListaPlantillaState extends State<ListaPlantilla> {
  OrdenPlantilla _orden = OrdenPlantilla.goles;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    final opciones = [
      for (final o in OrdenPlantilla.values)
        if (o != OrdenPlantilla.minutos || widget.minutosCompletos) o,
    ];
    final orden = opciones.contains(_orden) ? _orden : OrdenPlantilla.goles;

    String etiqueta(OrdenPlantilla o) => switch (o) {
      OrdenPlantilla.goles => t.statsGoals,
      OrdenPlantilla.minutos => t.statsMinutes,
      OrdenPlantilla.partidos => t.statsSortMatches,
      OrdenPlantilla.tarjetas => t.statsCards,
      OrdenPlantilla.dorsal => t.statsSortNumber,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Mismo estilo que los desplegables de filtro de la app (borde y relleno compactos).
        DropdownButtonFormField<OrdenPlantilla>(
          key: ValueKey('orden-plantilla-${opciones.length}'),
          initialValue: orden,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: t.statsSortBy,
            border: const OutlineInputBorder(),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
          ),
          items: [
            for (final o in opciones)
              DropdownMenuItem<OrdenPlantilla>(
                key: ValueKey('orden-${o.name}'),
                value: o,
                child: Text(etiqueta(o)),
              ),
          ],
          onChanged: (o) {
            if (o != null) setState(() => _orden = o);
          },
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, caja) {
            final columnas = _Columnas.para(context, caja.maxWidth);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CabeceraPlantilla(columnas: columnas),
                Divider(height: 1, color: colors.outlineVariant),
                for (final j in ordenarPlantilla(widget.jugadores, orden))
                  _FilaPlantilla(
                    jugador: j,
                    columnas: columnas,
                    minutosCompletos: widget.minutosCompletos,
                    alTocar: widget.alTocar == null || j.menor
                        ? null
                        : () => widget.alTocar!(j),
                  ),
              ],
            );
          },
        ),
        if (!widget.minutosCompletos)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              t.statsMinutesNote,
              key: const ValueKey('nota-minutos'),
              style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
            ),
          ),
      ],
    );
  }
}

/// Los anchos de la fila de la plantilla: iguales en la cabecera y en todas las filas, así que cada dato cae en su
/// columna sea cual sea el jugador. Las cifras no crecen más de 1,3 veces con el texto del sistema (el nombre sí, y
/// pierde sitio con puntos suspensivos); si aun así el nombre se queda sin sitio, TA y TR se juntan en una columna.
class _Columnas {
  static const double dorsal = 24;
  static const double avatar = 32;
  static const double hueco = 8;
  static const double alto = 48;

  final TextScaler escala;
  final double factor;
  final bool tarjetasUnidas;

  const _Columnas({
    required this.escala,
    required this.factor,
    required this.tarjetasUnidas,
  });

  double get anchoDorsal => dorsal * factor;
  double get pj => 26 * factor;
  double get min => 38 * factor;
  double get goles => 38 * factor;
  double get ta => 24 * factor;
  double get tr => 24 * factor;
  double get tarjetas => 32 * factor;

  double get anchoCifras =>
      pj + min + goles + (tarjetasUnidas ? tarjetas : ta + tr);

  factory _Columnas.para(BuildContext context, double ancho) {
    final real = MediaQuery.textScalerOf(context).scale(10) / 10;
    final factor = real.clamp(0.8, 1.3).toDouble();
    final izquierda =
        dorsal * factor + hueco * 2 + avatar + 0.0; // dorsal, avatar y huecos
    final separadas = 26 * factor + 38 * factor + 38 * factor + 48 * factor;

    return _Columnas(
      escala: TextScaler.linear(factor),
      factor: factor,
      tarjetasUnidas: ancho - izquierda - separadas < 100,
    );
  }
}

class _CabeceraPlantilla extends StatelessWidget {
  final _Columnas columnas;

  const _CabeceraPlantilla({required this.columnas});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final estilo = TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.bold,
      color: colors.onSurfaceVariant,
    );

    return Padding(
      key: const ValueKey('plantilla-cabecera'),
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          SizedBox(
            width:
                columnas.anchoDorsal + _Columnas.hueco * 2 + _Columnas.avatar,
          ),
          Expanded(
            child: Text(
              t.statsPlayerColumn,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: estilo,
            ),
          ),
          _Celda(
            ancho: columnas.pj,
            escala: columnas.escala,
            texto: t.statsPlayedShort,
            estilo: estilo,
          ),
          _Celda(
            ancho: columnas.min,
            escala: columnas.escala,
            texto: t.statsMinShort,
            estilo: estilo,
          ),
          _Celda(
            ancho: columnas.goles,
            escala: columnas.escala,
            texto: t.statsGoals,
            estilo: estilo,
          ),
          if (columnas.tarjetasUnidas)
            SizedBox(
              width: columnas.tarjetas,
              child: Semantics(
                label: '${t.statsYellowShort} / ${t.statsRedShort}',
                excludeSemantics: true,
                child: const Align(
                  alignment: Alignment.centerRight,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _Carton(color: Color(0xFFF2C200)),
                      SizedBox(height: 2),
                      _Carton(color: ColoresEstadisticas.perdido),
                    ],
                  ),
                ),
              ),
            )
          else ...[
            _Celda(
              ancho: columnas.ta,
              escala: columnas.escala,
              texto: t.statsYellowShort,
              estilo: estilo,
            ),
            _Celda(
              ancho: columnas.tr,
              escala: columnas.escala,
              texto: t.statsRedShort,
              estilo: estilo,
            ),
          ],
        ],
      ),
    );
  }
}

/// Una celda de ancho fijo con el texto a la derecha; si no cabe se reduce, nunca desborda.
class _Celda extends StatelessWidget {
  final double ancho;
  final TextScaler escala;
  final String texto;
  final TextStyle estilo;
  final Key? clave;

  const _Celda({
    required this.ancho,
    required this.escala,
    required this.texto,
    required this.estilo,
    this.clave,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      key: clave,
      width: ancho,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerRight,
        child: Text(texto, maxLines: 1, textScaler: escala, style: estilo),
      ),
    );
  }
}

/// Un cartón pequeño (amarillo o rojo), con su cifra a la izquierda si la hay.
class _Carton extends StatelessWidget {
  final Color color;
  final String? cifra;
  final TextScaler? escala;
  final TextStyle? estilo;

  const _Carton({required this.color, this.cifra, this.escala, this.estilo});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (cifra != null) ...[
          Text(cifra!, maxLines: 1, textScaler: escala, style: estilo),
          const SizedBox(width: 3),
        ],
        Container(
          width: 8,
          height: 11,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(1.5),
          ),
        ),
      ],
    );
  }
}

class _FilaPlantilla extends StatelessWidget {
  final JugadorFila jugador;
  final _Columnas columnas;
  final bool minutosCompletos;
  final VoidCallback? alTocar;

  const _FilaPlantilla({
    required this.jugador,
    required this.columnas,
    required this.minutosCompletos,
    this.alTocar,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final j = jugador;
    final c = columnas;
    // Un cero ocupa su sitio: "0" en partidos, "—" en el resto.
    String cifra(int v) => v == 0 ? '—' : '$v';
    final minutos = minutosCompletos ? '${j.minutos}' : '—';
    final estilo = TextStyle(fontSize: 14, color: colors.onSurface);
    final estiloTenue = TextStyle(fontSize: 14, color: colors.onSurfaceVariant);

    Widget celda(String clave, double ancho, String texto, [TextStyle? e]) =>
        _Celda(
          ancho: ancho,
          escala: c.escala,
          texto: texto,
          estilo: e ?? estilo,
          clave: ValueKey('plantilla-$clave-${j.jugadorId}'),
        );

    final detalle =
        '${t.statsPlayedShort} ${j.jugados} · ${t.statsMinShort} $minutos · '
        '${t.statsGoals} ${j.goles} · ${t.statsYellowShort} ${j.amarillas} · '
        '${t.statsRedShort} ${j.rojas}';

    return Semantics(
      label: '${j.nombre}, $detalle',
      button: alTocar != null,
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('plantilla-${j.jugadorId}'),
        onTap: alTocar,
        // Alto fijo (crece con el texto): todas las filas miden lo mismo, tengan los datos que tengan.
        child: SizedBox(
          height: _Columnas.alto * c.factor,
          child: Row(
            children: [
              SizedBox(
                width: c.anchoDorsal,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    j.dorsal?.toString() ?? '',
                    key: ValueKey('plantilla-dorsal-${j.jugadorId}'),
                    textScaler: c.escala,
                    style: estiloTenue.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: _Columnas.hueco),
              AvatarEstadistica(
                fotoBase64: j.fotoBase64,
                iniciales: j.iniciales.isEmpty
                    ? (j.dorsal?.toString() ?? "")
                    : j.iniciales,
                radio: _Columnas.avatar / 2,
              ),
              const SizedBox(width: _Columnas.hueco),
              Expanded(
                child: Text(
                  j.nombre,
                  key: ValueKey('plantilla-nombre-${j.jugadorId}'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),
              ),
              celda('pj', c.pj, '${j.jugados}'),
              celda('min', c.min, minutos),
              celda('goles', c.goles, cifra(j.goles)),
              if (c.tarjetasUnidas)
                SizedBox(
                  key: ValueKey('plantilla-tarjetas-${j.jugadorId}'),
                  width: c.tarjetas,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _Carton(
                          color: const Color(0xFFF2C200),
                          cifra: cifra(j.amarillas),
                          escala: c.escala,
                          estilo: estilo,
                        ),
                        _Carton(
                          color: ColoresEstadisticas.perdido,
                          cifra: cifra(j.rojas),
                          escala: c.escala,
                          estilo: estilo,
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                celda('ta', c.ta, cifra(j.amarillas)),
                celda('tr', c.tr, cifra(j.rojas)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// El título de una sección de la pantalla de estadísticas.
class TituloSeccion extends StatelessWidget {
  final String texto;

  const TituloSeccion(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 10),
      child: Text(
        texto,
        style: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}

/// Azul del club para las barras (se aclara en tema oscuro).
Color azulBarras(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? AppColors.azul
    : AppColors.azulOscuro;
