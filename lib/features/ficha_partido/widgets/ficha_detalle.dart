import 'package:material_ui/material_ui.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../models/ficha_partido_model.dart';
import 'ficha_comunes.dart';
import '../../directo/widgets/barra_momentos.dart';

/// Pestaña Detalle: los eventos con lo último arriba. Cada uno va pegado al lateral de su equipo (local a la izquierda,
/// visitante a la derecha, como en la cabecera): `minuto · icono · texto` en el local y su espejo en el visitante. Los
/// del Mutxamel van a su lado y los del rival (su gol, tarjetas...) al otro. El descanso y el final son separadores a
/// lo ancho con su marcador.
class FichaDetalle extends StatelessWidget {
  final FichaPartido ficha;

  /// Si el equipo tiene estadísticas públicas, tocar a un jugador del Mutxamel abre su ficha de estadísticas. La ficha
  /// no trae ids: el nombre es el de directo.
  final void Function(String nombre, int? dorsal)? alTocarJugador;

  const FichaDetalle({super.key, required this.ficha, this.alTocarJugador});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    // Siempre desplazable, para que el "tirar para refrescar" funcione también con la lista vacía.
    if (ficha.eventos.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(32),
        children: [
          const SizedBox(height: 40),
          Icon(Icons.sports_soccer_outlined, size: 48, color: colors.outline),
          const SizedBox(height: 12),
          Text(
            t.fichaNotBroadcast,
            key: const ValueKey('ficha-sin-eventos'),
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.onSurfaceVariant, fontSize: 16),
          ),
        ],
      );
    }

    final local = ficha.cabecera.mutxamelEsLocal;

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: ficha.eventos.length + 1,
      itemBuilder: (context, posicion) {
        // Arriba del todo, la barra de momentos (no se pinta sin hechos con minuto).
        if (posicion == 0) return BarraMomentos(ficha: ficha);

        final indice = posicion - 1;
        final evento = ficha.eventos[indice];

        return evento.esSeparador
            ? _Separador(clave: 'evento-$indice', evento: evento, local: local)
            : _FilaEvento(
                clave: 'evento-$indice',
                evento: evento,
                mutxamelEsLocal: local,
                alTocarJugador: alTocarJugador,
              );
      },
    );
  }
}

/// El marcador de un evento en el orden en que se pinta (local - visitante).
String _marcadorDe(EventoFicha evento, bool mutxamelEsLocal) {
  final favor = evento.golesFavor;
  final contra = evento.golesContra;

  return mutxamelEsLocal
      ? marcadorTexto(favor, contra)
      : marcadorTexto(contra, favor);
}

class _Separador extends StatelessWidget {
  final String clave;
  final EventoFicha evento;
  final bool local;

  const _Separador({
    required this.clave,
    required this.evento,
    required this.local,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    final titulo = evento.tipo == EventoFicha.descanso
        ? t.fichaHalftimeSeparator
        : t.fichaFinalSeparator;

    return Container(
      key: ValueKey(clave),
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: colors.surfaceContainerHighest,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.sports, size: 18, color: colors.onSurfaceVariant),
          const SizedBox(width: 8),
          Text(
            '$titulo ${_marcadorDe(evento, local)}',
            style: TextStyle(
              color: colors.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilaEvento extends StatelessWidget {
  final String clave;
  final EventoFicha evento;
  final bool mutxamelEsLocal;
  final void Function(String nombre, int? dorsal)? alTocarJugador;

  const _FilaEvento({
    required this.clave,
    required this.evento,
    required this.mutxamelEsLocal,
    this.alTocarJugador,
  });

  static const double _iconoTam = 16;

  /// El nombre de un jugador nuestro, pulsable si hay estadísticas públicas (nunca el rival).
  Widget _tocable(String? nombre, Widget hijo) {
    final alTocar = alTocarJugador;

    if (alTocar == null || evento.rival || nombre == null || nombre.isEmpty) {
      return hijo;
    }

    return InkWell(onTap: () => alTocar(nombre, null), child: hijo);
  }

  /// "Rival · 7" o, sin dorsal, "Rival".
  String _textoRival(AppLocalizations t) => evento.dorsalRival == null
      ? t.fichaRivalNombre
      : t.fichaRivalDorsal(evento.dorsalRival.toString());

  /// Los hechos del rival (su gol y sus tarjetas, cambios...) van al lado del rival; los nuestros, al del Mutxamel.
  bool get _delRival => !evento.esNuestro;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    // Local a la izquierda y visitante a la derecha, como en la cabecera.
    final enIzquierda = evento.esNuestro == mutxamelEsLocal;

    final minuto = SizedBox(
      width: 34,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: enIzquierda ? Alignment.centerLeft : Alignment.centerRight,
        child: Text(
          evento.minuto == null ? '' : "${evento.minuto}'",
          key: const ValueKey('minuto-evento'),
          style: TextStyle(
            color: colors.onSurfaceVariant,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, restricciones) {
        // Sin columna central: el texto puede ocupar algo más de la mitad.
        final maximo = restricciones.maxWidth * 0.62;

        // Se arma en el orden del lado izquierdo (minuto · icono · texto) y el derecho es su espejo.
        final piezas = <Widget>[
          minuto,
          const SizedBox(width: 8),
          _icono(context),
          const SizedBox(width: 8),
          Flexible(child: _contenido(context, enIzquierda)),
        ];

        return Semantics(
          container: true,
          label: _lectura(t),
          excludeSemantics: alTocarJugador == null,
          child: Padding(
            key: ValueKey(clave),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Align(
              alignment: enIzquierda
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maximo),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: enIzquierda ? piezas : piezas.reversed.toList(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// La lectura de accesibilidad empieza por el equipo: "Mutxamel, 73', cambio: entra Raúl, sale Ángel".
  String _lectura(AppLocalizations t) {
    final equipo = _delRival ? t.fichaRivalNombre : 'Mutxamel';
    final minuto = evento.minuto == null ? '' : "${evento.minuto}', ";

    final String que;

    switch (evento.tipo) {
      case EventoFicha.golFavor:
      case EventoFicha.golContra:
        final quien = evento.tipo == EventoFicha.golContra
            ? _textoRival(t)
            : (evento.jugador ?? '');

        que = [
          t.fichaGoal.toLowerCase(),
          if (quien.isNotEmpty) quien,
        ].join(': ');
      case EventoFicha.cambio:
        que = t.fichaSemSubstitution(
          evento.jugadorEntra ?? '',
          evento.jugador ?? '',
        );
      default:
        final tarjeta = evento.dobleAmarilla
            ? t.fichaSecondYellow
            : (evento.tipo == EventoFicha.tarjetaRoja
                  ? t.fichaRedCard
                  : t.fichaYellowCard);
        final quien = evento.rival
            ? (evento.dorsalRival == null ? '' : _textoRival(t))
            : (evento.jugador ?? '');

        que = [tarjeta.toLowerCase(), if (quien.isNotEmpty) quien].join(': ');
    }

    return '$equipo, $minuto$que';
  }

  Widget _icono(BuildContext context) {
    switch (evento.tipo) {
      case EventoFicha.golFavor:
      case EventoFicha.golContra:
        return const Icon(
          Icons.sports_soccer,
          key: ValueKey('icono-gol'),
          size: _iconoTam,
        );
      case EventoFicha.cambio:
        return const SizedBox(
          key: ValueKey('icono-cambio'),
          width: _iconoTam,
          height: _iconoTam,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: Icon(
                  Icons.arrow_upward,
                  size: 12,
                  color: Color(0xFF2E9E4F),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Icon(
                  Icons.arrow_downward,
                  size: 12,
                  color: Color(0xFFD62828),
                ),
              ),
            ],
          ),
        );
      case EventoFicha.tarjetaRoja:
        return evento.dobleAmarilla
            ? const TarjetasDobleAmarilla(alto: _iconoTam)
            : const TarjetaIcono(roja: true, alto: _iconoTam);
      default:
        return const TarjetaIcono(roja: false, alto: _iconoTam);
    }
  }

  Widget _contenido(BuildContext context, bool enIzquierda) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final texto = TextStyle(color: colors.onSurface, fontSize: 14);
    final alineado = enIzquierda ? TextAlign.left : TextAlign.right;
    final cruce = enIzquierda
        ? CrossAxisAlignment.start
        : CrossAxisAlignment.end;

    switch (evento.tipo) {
      case EventoFicha.golFavor:
      case EventoFicha.golContra:
        final marcador = Container(
          key: const ValueKey('marcador-gol'),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            _marcadorDe(evento, mutxamelEsLocal),
            style: TextStyle(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        );

        final esContra = evento.tipo == EventoFicha.golContra;
        final nombre = esContra
            ? _textoRival(t)
            : (evento.jugador ?? t.fichaGoal);

        final textoNombre = Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: nombre,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              if (evento.penalti) const TextSpan(text: ' (p)'),
            ],
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: alineado,
          style: texto,
        );

        // Del lado izquierdo: pastilla y nombre; del derecho, al revés (el icono queda al lado de la pastilla).
        final piezas = <Widget>[
          marcador,
          const SizedBox(width: 8),
          Flexible(
            child: _tocable(esContra ? null : evento.jugador, textoNombre),
          ),
        ];

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: enIzquierda ? piezas : piezas.reversed.toList(),
        );

      case EventoFicha.cambio:
        return LayoutBuilder(
          builder: (context, restricciones) {
            final entra = Semantics(
              label: t.fichaSubIn,
              child: _tocable(
                evento.jugadorEntra,
                Text(
                  evento.jugadorEntra ?? '',
                  key: const ValueKey('cambio-entra'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: texto.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            );

            final sale = Semantics(
              label: t.fichaSubOut,
              child: _tocable(
                evento.jugador,
                Text(
                  evento.jugador ?? '',
                  key: const ValueKey('cambio-sale'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: texto.copyWith(color: colors.outline),
                ),
              ),
            );

            // El que entra se ve entero (hasta el 70 %) y los puntos suspensivos son del que sale.
            final piezas = <Widget>[
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: restricciones.maxWidth * 0.7,
                ),
                child: entra,
              ),
              const SizedBox(width: 8),
              Flexible(child: sale),
            ];

            return Row(
              mainAxisSize: MainAxisSize.min,
              children: enIzquierda ? piezas : piezas.reversed.toList(),
            );
          },
        );

      default:
        // Tarjetas: del rival "Rival · 7" o "Rival"; las nuestras, el jugador.
        final nombre = evento.rival ? _textoRival(t) : (evento.jugador ?? '');

        return Column(
          crossAxisAlignment: cruce,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (nombre.isNotEmpty)
              _tocable(
                evento.jugador,
                Text(
                  nombre,
                  key: evento.rival ? const ValueKey('tarjeta-rival') : null,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: alineado,
                  style: texto,
                ),
              ),
            if (evento.dobleAmarilla)
              Text(
                t.fichaSecondYellow,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: colors.outline, fontSize: 12),
              ),
          ],
        );
    }
  }
}
