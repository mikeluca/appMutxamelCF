import 'package:material_ui/material_ui.dart';

import '../../../core/network/api_client.dart';
import '../../../core/widget/club_app_bar_title.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../ficha_partido/pages/ficha_partido_page.dart';
import '../../ficha_partido/services/ficha_partido_service.dart';
import '../models/estadisticas_model.dart';
import '../services/estadisticas_service.dart';
import '../widgets/estadisticas_widgets.dart';
import '../widgets/grafico_jornadas.dart';

/// Estadísticas públicas de la temporada de un jugador: cifras, gráfico jornada a jornada y lista de partidos.
/// Un 404 (sin estadísticas públicas o menor de edad) se muestra como "Estadísticas no disponibles".
class JugadorEstadisticasPage extends StatefulWidget {
  final int jugadorId;

  /// Solo para tests: sustituyen a los servicios reales.
  final EstadisticasService? service;
  final FichaPartidoService? fichaService;

  const JugadorEstadisticasPage({
    super.key,
    required this.jugadorId,
    this.service,
    this.fichaService,
  });

  @override
  State<JugadorEstadisticasPage> createState() =>
      _JugadorEstadisticasPageState();
}

class _JugadorEstadisticasPageState extends State<JugadorEstadisticasPage> {
  late final EstadisticasService _service =
      widget.service ?? EstadisticasService.compartido;

  late Future<EstadisticasJugador> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = _service.estadisticasJugador(widget.jugadorId);
  }

  Future<void> _recargar() async {
    final nueva = _service.estadisticasJugador(widget.jugadorId);

    setState(() {
      _futuro = nueva;
    });
    await nueva.then<void>((_) {}, onError: (Object _) {});
  }

  void _abrirPartido(int partidoId) {
    FichaPartidoPage.abrir(context, partidoId, service: widget.fichaService);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: ClubAppBarTitle(titulo: t.statsButton)),
      body: RefreshIndicator(
        onRefresh: _recargar,
        child: FutureBuilder<EstadisticasJugador>(
          future: _futuro,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 120),
                  Center(
                    key: ValueKey('jugador-cargando'),
                    child: CircularProgressIndicator(),
                  ),
                ],
              );
            }

            final error = snapshot.error;

            if (error != null) {
              final noDisponible =
                  error is ApiException && error.statusCode == 404;

              return _Aviso(
                clave: noDisponible ? 'jugador-no-disponible' : 'jugador-error',
                texto: noDisponible
                    ? t.statsPlayerUnavailable
                    : t.statsLoadError,
                accion: noDisponible
                    ? OutlinedButton(
                        key: const ValueKey('jugador-volver'),
                        onPressed: () => Navigator.of(context).maybePop(),
                        child: Text(t.close),
                      )
                    : ElevatedButton(
                        key: const ValueKey('jugador-reintentar'),
                        onPressed: _recargar,
                        child: Text(t.retry),
                      ),
              );
            }

            return _contenido(context, t, snapshot.data!);
          },
        ),
      ),
    );
  }

  Widget _contenido(
    BuildContext context,
    AppLocalizations t,
    EstadisticasJugador datos,
  ) {
    final colors = Theme.of(context).colorScheme;
    final j = datos.jugador;
    final tot = datos.totales;
    final partidos = datos.porPartido.reversed.toList();
    final subtitulo = [
      if (j.dorsal != null) '#${j.dorsal}',
      if (j.posicion != null && j.posicion!.isNotEmpty) j.posicion!,
      if (j.equipo.isNotEmpty) j.equipo,
    ].join(' · ');

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Row(
          children: [
            AvatarEstadistica(
              fotoBase64: j.fotoBase64,
              iniciales: CabeceraIniciales.de(j.nombreParaCabecera),
              radio: 36,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    j.nombreParaCabecera,
                    key: const ValueKey('jugador-nombre'),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),
                  if (subtitulo.isNotEmpty)
                    Text(
                      subtitulo,
                      key: const ValueKey('jugador-subtitulo'),
                      style: TextStyle(color: colors.onSurfaceVariant),
                    ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _CifraGrande(
              clave: 'cifra-goles',
              valor: '${tot.goles}',
              etiqueta: t.statsGoals,
            ),
            _CifraGrande(
              clave: 'cifra-partidos',
              valor: '${tot.jugados}',
              etiqueta: t.statsMatchesPlayed,
            ),
            _CifraGrande(
              clave: 'cifra-minutos',
              valor: tot.minutosCompletos ? '${tot.minutos}' : '—',
              etiqueta: t.statsMinutes,
            ),
          ],
        ),

        const SizedBox(height: 14),

        Text(
          '${t.statsStarts} ${tot.titular} · ${t.statsSubs} ${tot.suplente} · '
          '${t.statsCalledUp} ${tot.convocatorias}',
          key: const ValueKey('jugador-convocatorias'),
          textAlign: TextAlign.center,
          style: TextStyle(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 4),
        Text(
          '${t.statsYellows} ${tot.amarillas} · ${t.statsReds} ${tot.rojas}',
          key: const ValueKey('jugador-tarjetas'),
          textAlign: TextAlign.center,
          style: TextStyle(color: colors.onSurfaceVariant),
        ),
        if (!tot.minutosCompletos)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              t.statsMinutesNote,
              key: const ValueKey('jugador-nota-minutos'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
            ),
          ),

        if (datos.porPartido.isNotEmpty) ...[
          TituloSeccion(t.statsRoundByRound),
          // La API los da del más antiguo al más reciente; aquí, el último partido primero.
          GraficoJornadas(
            partidos: partidos,
            alTocar: (p) => _abrirPartido(p.partidoId),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < partidos.length; i++)
            _FilaPartido(
              partido: partidos[i],
              etiqueta: t.statsRound(
                partidos[i].jornada ?? partidos.length - i,
              ),
              alTocar: () => _abrirPartido(partidos[i].partidoId),
            ),
        ],
      ],
    );
  }
}

/// Las iniciales de un nombre (hasta dos letras).
class CabeceraIniciales {
  CabeceraIniciales._();

  static String de(String nombre) =>
      JugadorFila(jugadorId: 0, nombre: nombre).iniciales;
}

class _CifraGrande extends StatelessWidget {
  final String clave;
  final String valor;
  final String etiqueta;

  const _CifraGrande({
    required this.clave,
    required this.valor,
    required this.etiqueta,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Expanded(
      child: Column(
        key: ValueKey(clave),
        children: [
          Text(
            valor,
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          Text(
            etiqueta,
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _FilaPartido extends StatelessWidget {
  final PartidoDeJugador partido;
  final String etiqueta;
  final VoidCallback alTocar;

  const _FilaPartido({
    required this.partido,
    required this.etiqueta,
    required this.alTocar,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final p = partido;

    final minutos = !p.convocado
        ? t.statsLegendNotCalled
        : !p.minutosConocidos
        ? '—'
        : "${p.minutos ?? 0}'";

    final tarjetas = [
      if (p.amarillas > 0) '${p.amarillas} ${t.statsYellowShort}',
      if (p.roja) t.statsRedShort,
    ].join(' · ');

    return InkWell(
      key: ValueKey('partido-${p.partidoId}'),
      onTap: alTocar,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 34,
              child: Text(
                etiqueta,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.rival,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: colors.onSurface,
                    ),
                  ),
                  Text(
                    p.resultado,
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  minutos,
                  key: ValueKey('minutos-${p.partidoId}'),
                  style: TextStyle(color: colors.onSurface),
                ),
                if (p.goles > 0 || tarjetas.isNotEmpty)
                  Text(
                    [
                      if (p.goles > 0) '⚽ ${p.goles}',
                      if (tarjetas.isNotEmpty) tarjetas,
                    ].join(' · '),
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

class _Aviso extends StatelessWidget {
  final String clave;
  final String texto;
  final Widget accion;

  const _Aviso({
    required this.clave,
    required this.texto,
    required this.accion,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(32),
      children: [
        const SizedBox(height: 80),
        Icon(Icons.insights_outlined, size: 48, color: colors.primary),
        const SizedBox(height: 14),
        Text(
          texto,
          key: ValueKey(clave),
          textAlign: TextAlign.center,
          style: TextStyle(color: colors.onSurfaceVariant, fontSize: 16),
        ),
        const SizedBox(height: 16),
        Center(child: accion),
      ],
    );
  }
}
