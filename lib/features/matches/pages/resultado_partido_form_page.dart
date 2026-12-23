import '../../../core/utils/nombre_equipo.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/utils/fecha_visualizacion.dart';
import '../../../core/widget/club_app_bar_title.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../convocatorias/services/convocatoria_service.dart';
import '../../teams/services/team_services.dart';
import '../models/match_model.dart';
import '../models/partido_estadisticas_model.dart';
import '../services/match_service.dart';
import '../widgets/editar_partido_dialog.dart';

/// Formulario para introducir (o editar) el resultado y las estadísticas
/// por jugador (goles, asistencias, tarjetas) de un partido ya jugado.
///
/// La plantilla de jugadores a rellenar se determina así: si existe una
/// convocatoria para este partido, se usan sus jugadores; si no, se usa
/// la plantilla completa del equipo. Cualquier estadística ya guardada
/// se precarga casando por jugadorId (no por posición en la lista), ya
/// que la plantilla puede haber cambiado desde la última vez que se
/// guardó el resultado.
class ResultadoPartidoFormPage extends StatefulWidget {
  final MatchModel partido;

  final TeamService? teamService;
  final ConvocatoriaService? convocatoriaService;
  final MatchService? matchService;

  const ResultadoPartidoFormPage({
    super.key,
    required this.partido,
    this.teamService,
    this.convocatoriaService,
    this.matchService,
  });

  @override
  State<ResultadoPartidoFormPage> createState() =>
      _ResultadoPartidoFormPageState();
}

class _DatosResultadoPartido {
  final List<RosterJugadorModel> roster;
  final PartidoEstadisticasModel guardadas;

  /// false en fútbol 8/5: solo se registra el marcador, sin lista de jugadores.
  bool get admiteEstadisticas => guardadas.admiteEstadisticas;

  _DatosResultadoPartido(this.roster, this.guardadas);
}

/// Fila editable de un jugador de la plantilla: mantiene sus propios
/// controladores para no perder lo que el usuario está escribiendo en
/// cada reconstrucción del widget.
class _FilaEstadistica {
  final int jugadorId;
  final String nombre;
  final TextEditingController golesController;
  final TextEditingController asistenciasController;
  final TextEditingController amarillasController;
  bool roja;

  /// El texto de goles con el que se abrió el formulario (para saber si hay goles sin guardar).
  final String golesIniciales;

  _FilaEstadistica({
    required this.golesIniciales,
    required this.jugadorId,
    required this.nombre,
    required this.golesController,
    required this.asistenciasController,
    required this.amarillasController,
    required this.roja,
  });

  void dispose() {
    golesController.dispose();
    asistenciasController.dispose();
    amarillasController.dispose();
  }
}

class _ResultadoPartidoFormPageState extends State<ResultadoPartidoFormPage> {
  late final TeamService _teamService = widget.teamService ?? TeamService();
  late final ConvocatoriaService _convocatoriaService =
      widget.convocatoriaService ?? ConvocatoriaService();
  late final MatchService _matchService = widget.matchService ?? MatchService();

  late final Future<_DatosResultadoPartido> _futureDatos;

  final TextEditingController _golesFavorController = TextEditingController();
  final TextEditingController _golesContraController = TextEditingController();

  final List<_FilaEstadistica> _filas = [];
  bool _filasInicializadas = false;

  bool _guardando = false;

  /// «Jugado» (lo de siempre) o «Suspendido». Si el partido ya está suspendido, se abre en «Suspendido».
  late bool _modoSuspendido = widget.partido.suspendido;
  late final TextEditingController _motivoController = TextEditingController(
    text: widget.partido.motivoSuspension ?? '',
  );
  bool _avisar = false;
  String _golesFavorInicial = '0';
  String _golesContraInicial = '0';

  ColorScheme get _colors => Theme.of(context).colorScheme;
  AppLocalizations get _t => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    _futureDatos = _cargarDatos();
  }

  Future<_DatosResultadoPartido> _cargarDatos() async {
    final partidoId = widget.partido.id!;
    final equipoId = widget.partido.equipoId!;

    final guardadas = await _matchService.obtenerEstadisticas(partidoId);

    // Sin estadísticas de jugador (fútbol 8/5) no se carga ni la convocatoria ni la plantilla.
    final roster = guardadas.admiteEstadisticas
        ? await _obtenerRoster(equipoId, partidoId)
        : <RosterJugadorModel>[];

    return _DatosResultadoPartido(roster, guardadas);
  }

  /// Si existe una convocatoria vinculada a este partido, sus jugadores
  /// son la plantilla del formulario; si no, se usa la plantilla
  /// completa del equipo.
  Future<List<RosterJugadorModel>> _obtenerRoster(
    int equipoId,
    int partidoId,
  ) async {
    final convocatorias = await _convocatoriaService.obtenerPorEquipo(equipoId);

    for (final convocatoria in convocatorias) {
      if (convocatoria.partidoId == partidoId) {
        return convocatoria.jugadores
            .map(
              (jugador) => RosterJugadorModel(
                jugadorId: jugador.jugadorId,
                jugador: jugador.jugador,
              ),
            )
            .toList();
      }
    }

    final jugadores = await _teamService.obtenerJugadores(equipoId);

    return jugadores
        .map(
          (jugador) => RosterJugadorModel(
            jugadorId: jugador.id,
            jugador: jugador.nombreCompleto,
          ),
        )
        .toList();
  }

  void _inicializarFilas(_DatosResultadoPartido datos) {
    if (_filasInicializadas) return;
    _filasInicializadas = true;

    _golesFavorController.text = (datos.guardadas.golesFavor ?? 0).toString();
    _golesContraController.text = (datos.guardadas.golesContra ?? 0).toString();
    _golesFavorInicial = _golesFavorController.text;
    _golesContraInicial = _golesContraController.text;

    if (!datos.admiteEstadisticas) return;

    final combinadas = fusionarRosterConEstadisticas(
      roster: datos.roster,
      guardadas: datos.guardadas.jugadores,
    );

    for (final estadistica in combinadas) {
      _filas.add(
        _FilaEstadistica(
          golesIniciales: estadistica.goles.toString(),
          jugadorId: estadistica.jugadorId,
          nombre: estadistica.jugador,
          golesController: TextEditingController(
            text: estadistica.goles.toString(),
          ),
          asistenciasController: TextEditingController(
            text: estadistica.asistencias.toString(),
          ),
          amarillasController: TextEditingController(
            text: estadistica.tarjetasAmarillas.toString(),
          ),
          roja: estadistica.tarjetaRoja,
        ),
      );
    }
  }

  @override
  void dispose() {
    _golesFavorController.dispose();
    _golesContraController.dispose();
    _motivoController.dispose();

    for (final fila in _filas) {
      fila.dispose();
    }

    super.dispose();
  }

  int _parseNoNegativo(String texto) {
    final valor = int.tryParse(texto.trim()) ?? 0;

    return valor < 0 ? 0 : valor;
  }

  /// Hay goles escritos (marcador o de algún jugador) que no coinciden con lo guardado.
  bool _hayGolesSinGuardar() {
    if (_golesFavorController.text.trim() != _golesFavorInicial.trim() ||
        _golesContraController.text.trim() != _golesContraInicial.trim()) {
      return true;
    }

    return _filas.any(
      (f) => f.golesController.text.trim() != f.golesIniciales.trim(),
    );
  }

  Future<void> _cambiarModo(bool suspendido) async {
    if (suspendido == _modoSuspendido || _guardando) return;

    if (suspendido && _hayGolesSinGuardar()) {
      final descartar = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(_t.matchSuspendDiscardTitle),
          content: Text(_t.matchSuspendDiscardMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(_t.cancel),
            ),
            FilledButton(
              key: const ValueKey('descartar-goles'),
              onPressed: () => Navigator.pop(context, true),
              child: Text(_t.matchSuspendDiscardConfirm),
            ),
          ],
        ),
      );

      if (descartar != true || !mounted) return;

      // Los goles escritos se pierden: vuelve lo guardado
      _golesFavorController.text = _golesFavorInicial;
      _golesContraController.text = _golesContraInicial;

      for (final fila in _filas) {
        fila.golesController.text = fila.golesIniciales;
      }
    }

    setState(() {
      _modoSuspendido = suspendido;
    });
  }

  /// Abre la edición del partido (la misma de Mis partidos) para poner su nueva fecha. Si el partido llegó resumido (sin
  /// tipo, como desde Fin de semana) se carga entero antes: el diálogo guarda lo que ve y no debe guardar vacío lo que no
  /// se ha cargado.
  Future<void> _ponerNuevaFecha() async {
    var partido = widget.partido;

    if (partido.id == null || partido.equipoId == null) return;

    if (partido.tipo == null) {
      final completo = await cargarPartidoCompleto(
        equipoId: partido.equipoId!,
        partidoId: partido.id!,
        servicio: _matchService,
      );

      if (!mounted) return;

      if (completo == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_t.connectionError)));

        return;
      }

      partido = completo;
    }

    final guardado = await abrirEdicionPartido(
      context,
      partido: partido,
      equipoId: partido.equipoId!,
      servicio: _matchService,
    );

    if (guardado && mounted) Navigator.pop(context, true);
  }

  /// Marca el partido como suspendido (con el motivo y el aviso) o, con [quitar], le quita la suspensión. Si el servidor
  /// responde 400 o 403 se enseña su mensaje tal cual.
  Future<void> _guardarSuspension({bool quitar = false}) async {
    if (_guardando) return;

    setState(() {
      _guardando = true;
    });

    try {
      if (quitar) {
        await _matchService.quitarSuspension(widget.partido.id!);
      } else {
        await _matchService.suspenderPartido(
          partidoId: widget.partido.id!,
          motivo: _motivoController.text,
          avisar: _avisar,
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            quitar ? _t.matchSuspendRemoved : _t.matchSuspendedSaved,
          ),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  Future<void> _guardar() async {
    if (_guardando) return;

    setState(() {
      _guardando = true;
    });

    try {
      final golesFavor = _parseNoNegativo(_golesFavorController.text);
      final golesContra = _parseNoNegativo(_golesContraController.text);

      final jugadores = _filas
          .map(
            (fila) => EstadisticaJugadorModel(
              jugadorId: fila.jugadorId,
              jugador: fila.nombre,
              goles: _parseNoNegativo(fila.golesController.text),
              asistencias: _parseNoNegativo(fila.asistenciasController.text),
              tarjetasAmarillas: _parseNoNegativo(
                fila.amarillasController.text,
              ),
              tarjetaRoja: fila.roja,
            ),
          )
          .toList();

      await _matchService.guardarEstadisticas(
        partidoId: widget.partido.id!,
        golesFavor: golesFavor,
        golesContra: golesContra,
        jugadores: jugadores,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_t.matchResultSavedSuccess)));

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_t.matchResultSaveError(e.toString()))),
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: ClubAppBarTitle(titulo: _t.matchResultFormTitle)),
      body: FutureBuilder<_DatosResultadoPartido>(
        future: _futureDatos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _construirError(snapshot.error);
          }

          final datos = snapshot.data!;
          _inicializarFilas(datos);

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                  children: [
                    _construirSelectorModo(),
                    const SizedBox(height: 16),
                    if (_modoSuspendido)
                      ..._construirFormularioSuspension()
                    else ...[
                      _construirCabecera(datos.admiteEstadisticas),
                      if (datos.admiteEstadisticas) ...[
                        const SizedBox(height: 24),
                        _construirTituloJugadores(),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 18,
                              color: _colors.onSurfaceVariant,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _t.matchResultCardsHelp,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: _colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (_filas.isEmpty)
                          _construirSinJugadores()
                        else
                          ..._filas.map(_construirFilaJugador),
                      ],
                    ],
                  ],
                ),
              ),
              if (!_modoSuspendido) _construirBotonGuardar(),
            ],
          );
        },
      ),
    );
  }

  Widget _construirSelectorModo() {
    return SegmentedButton<bool>(
      key: const ValueKey('selector-modo'),
      segments: [
        ButtonSegment<bool>(
          value: false,
          label: Text(_t.matchModePlayed),
          icon: const Icon(Icons.sports_soccer),
        ),
        ButtonSegment<bool>(
          value: true,
          label: Text(_t.matchModeSuspended),
          icon: const Icon(Icons.pause_circle_outline),
        ),
      ],
      selected: {_modoSuspendido},
      onSelectionChanged: _guardando ? null : (s) => _cambiarModo(s.first),
    );
  }

  /// Con «Suspendido»: el partido, el motivo (opcional, máx. 200), el aviso al equipo (apagado) y los botones.
  List<Widget> _construirFormularioSuspension() {
    final partido = widget.partido;

    return [
      Text(
        '${partido.equipo} - ${nombreRivalVisible(partido.rival)}',
        style: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
          color: _colors.onSurface,
        ),
      ),
      if (partido.dia != null) ...[
        const SizedBox(height: 4),
        Text(
          formatearFechaConDiaSemana(partido.dia!, _t),
          style: TextStyle(fontSize: 13, color: _colors.onSurfaceVariant),
        ),
      ],
      const SizedBox(height: 16),
      TextField(
        key: const ValueKey('suspension-motivo'),
        controller: _motivoController,
        enabled: !_guardando,
        maxLength: 200,
        maxLines: 3,
        minLines: 1,
        decoration: InputDecoration(
          labelText: _t.matchSuspendReasonLabel,
          helperText: _t.matchSuspendReasonHelp,
          helperMaxLines: 3,
          border: const OutlineInputBorder(),
        ),
      ),
      SwitchListTile(
        key: const ValueKey('suspension-avisar'),
        contentPadding: EdgeInsets.zero,
        value: _avisar,
        title: Text(_t.matchSuspendNotifyLabel),
        subtitle: Text(_t.matchSuspendNotifyHelp),
        onChanged: _guardando ? null : (v) => setState(() => _avisar = v),
      ),
      const SizedBox(height: 12),
      SizedBox(
        height: 52,
        child: ElevatedButton.icon(
          key: const ValueKey('boton-suspender'),
          onPressed: _guardando ? null : () => _guardarSuspension(),
          icon: const Icon(Icons.pause_circle_outline),
          label: Text(_t.matchSuspendButton),
        ),
      ),
      if (partido.suspendido) ...[
        const SizedBox(height: 10),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            key: const ValueKey('boton-nueva-fecha'),
            onPressed: _guardando ? null : _ponerNuevaFecha,
            icon: const Icon(Icons.edit_calendar_outlined),
            label: Text(_t.matchSetNewDate),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            key: const ValueKey('boton-quitar-suspension'),
            onPressed: _guardando
                ? null
                : () => _guardarSuspension(quitar: true),
            icon: const Icon(Icons.event_available),
            label: Text(_t.matchSuspendRemoveButton),
          ),
        ),
      ],
    ];
  }

  Widget _construirCabecera(bool admiteEstadisticas) {
    final partido = widget.partido;

    return Card(
      margin: EdgeInsets.zero,
      color: _colors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${partido.equipo} - ${nombreRivalVisible(partido.rival)}',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: _colors.onSurface,
              ),
            ),
            if (partido.dia != null ||
                partido.diaFormateado?.isNotEmpty == true) ...[
              const SizedBox(height: 4),
              Text(
                partido.dia != null
                    ? formatearFechaConDiaSemana(partido.dia!, _t)
                    : partido.diaFormateado!,
                style: TextStyle(fontSize: 13, color: _colors.onSurfaceVariant),
              ),
            ],
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _construirCampoEntero(
                    controller: _golesFavorController,
                    etiqueta: _t.matchResultGoalsForLabel,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _construirCampoEntero(
                    controller: _golesContraController,
                    etiqueta: _t.matchResultGoalsAgainstLabel,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              _t.matchResultGoalsHelp,
              style: TextStyle(fontSize: 12, color: _colors.onSurfaceVariant),
            ),
            if (!admiteEstadisticas) ...[
              const SizedBox(height: 6),
              Text(
                _t.matchResultOnlyScoreNote,
                key: const ValueKey('nota-solo-resultado'),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _colors.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _construirCampoEntero({
    required TextEditingController controller,
    required String etiqueta,
  }) {
    return TextField(
      controller: controller,
      enabled: !_guardando,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        labelText: etiqueta,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _construirTituloJugadores() {
    return Text(
      _t.matchResultPlayersTitle,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: _colors.onSurface,
      ),
    );
  }

  Widget _construirFilaJugador(_FilaEstadistica fila) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: _colors.surface,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: _colors.primaryContainer,
                  child: Text(
                    fila.nombre.isNotEmpty ? fila.nombre[0].toUpperCase() : '?',
                    style: TextStyle(
                      color: _colors.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    fila.nombre,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _construirCampoEnteroCompacto(
                    controller: fila.golesController,
                    etiqueta: _t.matchResultGoalsShort,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _construirCampoEnteroCompacto(
                    controller: fila.asistenciasController,
                    etiqueta: _t.matchResultAssistsShort,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _construirCampoEnteroCompacto(
                    controller: fila.amarillasController,
                    etiqueta: _t.matchResultYellowCardsShort,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: _construirTarjetaRoja(fila)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirCampoEnteroCompacto({
    required TextEditingController controller,
    required String etiqueta,
  }) {
    return TextField(
      controller: controller,
      enabled: !_guardando,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        labelText: etiqueta,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _construirTarjetaRoja(_FilaEstadistica fila) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: _guardando
          ? null
          : () {
              setState(() {
                fila.roja = !fila.roja;
              });
            },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: _colors.outline),
          borderRadius: BorderRadius.circular(8),
          color: fila.roja
              ? Colors.redAccent.withValues(alpha: 0.18)
              : Colors.transparent,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.crop_portrait,
              size: 18,
              color: fila.roja ? Colors.redAccent : _colors.onSurfaceVariant,
            ),
            const SizedBox(height: 2),
            Text(
              _t.matchResultRedCardShort,
              style: TextStyle(
                fontSize: 11,
                color: fila.roja ? Colors.redAccent : _colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirBotonGuardar() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: _guardando ? null : _guardar,
            icon: _guardando
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.save_outlined),
            label: Text(_t.matchResultSaveButton),
          ),
        ),
      ),
    );
  }

  Widget _construirSinJugadores() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          _t.noPlayersAvailableForTeam,
          textAlign: TextAlign.center,
          style: TextStyle(color: _colors.onSurfaceVariant),
        ),
      ),
    );
  }

  Widget _construirError(Object? error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 56, color: Colors.redAccent),
            const SizedBox(height: 16),
            Text(
              _t.matchResultLoadError,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: _colors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text('$error', textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
