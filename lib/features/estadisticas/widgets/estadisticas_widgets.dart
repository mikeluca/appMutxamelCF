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

/// La racha: un cuadrado por partido (G verde, E gris, P rojo), con scroll horizontal si no caben.
class FilaRacha extends StatelessWidget {
  final List<RachaPartido> racha;
  final void Function(RachaPartido partido)? alTocar;

  const FilaRacha({super.key, required this.racha, this.alTocar});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return SingleChildScrollView(
      key: const ValueKey('estadisticas-racha'),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final p in racha)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Semantics(
                button: true,
                label: '${p.resultado} ${p.rival}',
                child: Tooltip(
                  message: '${p.resultado} · ${p.rival}',
                  child: InkWell(
                    key: ValueKey('racha-${p.partidoId}'),
                    borderRadius: BorderRadius.circular(6),
                    onTap: alTocar == null ? null : () => alTocar!(p),
                    child: Container(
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

/// La plantilla: selector de orden y una fila por jugador (PJ, Min., Goles, TA/TR). Un menor no se puede tocar.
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
        Text(
          t.statsSortBy,
          style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 6,
          children: [
            for (final o in opciones)
              ChoiceChip(
                key: ValueKey('orden-${o.name}'),
                label: Text(etiqueta(o)),
                selected: orden == o,
                onSelected: (_) => setState(() => _orden = o),
              ),
          ],
        ),
        const SizedBox(height: 6),
        for (final j in ordenarPlantilla(widget.jugadores, orden))
          _FilaPlantilla(
            jugador: j,
            minutosCompletos: widget.minutosCompletos,
            alTocar: widget.alTocar == null || j.menor
                ? null
                : () => widget.alTocar!(j),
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

class _FilaPlantilla extends StatelessWidget {
  final JugadorFila jugador;
  final bool minutosCompletos;
  final VoidCallback? alTocar;

  const _FilaPlantilla({
    required this.jugador,
    required this.minutosCompletos,
    this.alTocar,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final j = jugador;
    final minutos = minutosCompletos ? '${j.minutos}' : '—';
    final detalle =
        '${t.statsPlayedShort} ${j.jugados} · ${t.statsMinShort} $minutos · '
        '${t.statsGoals} ${j.goles} · ${t.statsYellowShort} ${j.amarillas} · '
        '${t.statsRedShort} ${j.rojas}';

    return InkWell(
      key: ValueKey('plantilla-${j.jugadorId}'),
      onTap: alTocar,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            AvatarEstadistica(
              fotoBase64: j.fotoBase64,
              iniciales: j.dorsal?.toString() ?? j.iniciales,
              radio: 18,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    j.invitado ? '${j.nombre} · ${t.statsGuest}' : j.nombre,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: colors.onSurface,
                    ),
                  ),
                  Text(
                    detalle,
                    key: ValueKey('plantilla-detalle-${j.jugadorId}'),
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (alTocar != null)
              Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
          ],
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
