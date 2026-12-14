import 'package:material_ui/material_ui.dart';

import '../../../core/widget/club_app_bar_title.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../ficha_partido/pages/ficha_partido_page.dart';
import '../../ficha_partido/services/ficha_partido_service.dart';
import '../models/estadisticas_model.dart';
import '../services/estadisticas_service.dart';
import '../widgets/estadisticas_widgets.dart';
import 'jugador_estadisticas_page.dart';

/// Estadísticas públicas de la temporada de un equipo: resumen, racha, líderes y plantilla.
class EstadisticasTemporadaPage extends StatefulWidget {
  final int equipoId;
  final String nombreEquipo;

  /// Solo para tests: sustituyen a los servicios reales.
  final EstadisticasService? service;
  final FichaPartidoService? fichaService;

  const EstadisticasTemporadaPage({
    super.key,
    required this.equipoId,
    required this.nombreEquipo,
    this.service,
    this.fichaService,
  });

  @override
  State<EstadisticasTemporadaPage> createState() =>
      _EstadisticasTemporadaPageState();
}

class _EstadisticasTemporadaPageState extends State<EstadisticasTemporadaPage> {
  late final EstadisticasService _service =
      widget.service ?? EstadisticasService.compartido;

  late Future<EstadisticasEquipo> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = _service.estadisticasEquipo(widget.equipoId);
  }

  Future<void> _recargar() async {
    final nueva = _service.estadisticasEquipo(widget.equipoId, forzar: true);

    setState(() {
      _futuro = nueva;
    });

    // Si falla, el error ya se muestra en la propia pantalla.
    await nueva.then<void>((_) {}, onError: (Object _) {});
  }

  void _abrirPartido(int partidoId) {
    FichaPartidoPage.abrir(context, partidoId, service: widget.fichaService);
  }

  void _abrirJugador(JugadorFila jugador) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => JugadorEstadisticasPage(
          jugadorId: jugador.jugadorId,
          service: widget.service,
          fichaService: widget.fichaService,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: ClubAppBarTitle(titulo: widget.nombreEquipo)),
      body: RefreshIndicator(
        onRefresh: _recargar,
        child: FutureBuilder<EstadisticasEquipo>(
          future: _futuro,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 120),
                  Center(
                    key: ValueKey('estadisticas-cargando'),
                    child: CircularProgressIndicator(),
                  ),
                ],
              );
            }

            if (snapshot.hasError) {
              return _Aviso(
                icono: Icons.error_outline,
                texto: t.statsLoadError,
                alReintentar: _recargar,
              );
            }

            final datos = snapshot.data!;

            if (datos.vacia) {
              return _Aviso(
                icono: Icons.insights_outlined,
                texto: t.statsEmpty,
                clave: 'estadisticas-vacio',
              );
            }

            return _contenido(context, t, datos);
          },
        ),
      ),
    );
  }

  Widget _contenido(
    BuildContext context,
    AppLocalizations t,
    EstadisticasEquipo datos,
  ) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        ResumenFichas(resumen: datos.resumen),

        if (datos.racha.isNotEmpty) ...[
          TituloSeccion(t.statsForm),
          FilaRacha(
            racha: datos.racha,
            alTocar: (p) => _abrirPartido(p.partidoId),
          ),
        ],

        if (datos.lideresGoles.isNotEmpty ||
            (datos.minutosCompletos && datos.lideresMinutos.isNotEmpty) ||
            datos.lideresTarjetas.isNotEmpty) ...[
          TituloSeccion(t.statsLeaders),
          if (datos.lideresGoles.isNotEmpty)
            BloqueLideres(
              titulo: t.statsGoals,
              jugadores: datos.lideresGoles,
              valor: (j) => '${j.goles}',
              alTocar: _abrirJugador,
            ),
          // Sin minutos fiables no hay líder de minutos.
          if (datos.minutosCompletos && datos.lideresMinutos.isNotEmpty)
            BloqueLideres(
              titulo: t.statsMinutes,
              jugadores: datos.lideresMinutos,
              valor: (j) => "${j.minutos}'",
              alTocar: _abrirJugador,
            ),
          if (datos.lideresTarjetas.isNotEmpty)
            BloqueLideres(
              titulo: t.statsCards,
              jugadores: datos.lideresTarjetas,
              valor: (j) =>
                  '${j.amarillas} ${t.statsYellowShort} · '
                  '${j.rojas} ${t.statsRedShort}',
              alTocar: _abrirJugador,
            ),
        ],

        if (datos.jugadores.isNotEmpty) ...[
          TituloSeccion(t.statsSquad),
          ListaPlantilla(
            jugadores: datos.jugadores,
            minutosCompletos: datos.minutosCompletos,
            alTocar: _abrirJugador,
          ),
        ],
      ],
    );
  }
}

/// Un aviso a pantalla (error o vacío), con scroll para que funcione el pull to refresh.
class _Aviso extends StatelessWidget {
  final IconData icono;
  final String texto;
  final Future<void> Function()? alReintentar;
  final String? clave;

  const _Aviso({
    required this.icono,
    required this.texto,
    this.alReintentar,
    this.clave,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(32),
      children: [
        const SizedBox(height: 80),
        Icon(icono, size: 48, color: colors.primary),
        const SizedBox(height: 14),
        Text(
          texto,
          key: clave == null ? null : ValueKey(clave),
          textAlign: TextAlign.center,
          style: TextStyle(color: colors.onSurfaceVariant, fontSize: 16),
        ),
        if (alReintentar != null) ...[
          const SizedBox(height: 16),
          Center(
            child: ElevatedButton(
              key: const ValueKey('estadisticas-reintentar'),
              onPressed: alReintentar,
              child: Text(t.retry),
            ),
          ),
        ],
      ],
    );
  }
}
