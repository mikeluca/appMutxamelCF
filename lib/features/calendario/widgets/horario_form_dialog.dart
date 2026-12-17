import 'package:material_ui/material_ui.dart';

import '../../../core/utils/mensaje_error.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../model/horario_club_model.dart';
import '../model/horario_entrenamiento_model.dart';
import '../model/lugares_entrenamiento_model.dart';
import '../services/calendario_service.dart';
import 'selector_horas.dart';
import 'selector_lugar_entrenamiento.dart';

/// Qué ha pasado al cerrar el formulario de horario.
enum ResultadoHorarioForm { guardado, borrado }

/// El formulario del horario semanal de un equipo: día, hora y hora de fin, lugar y (al editar) activo. Lo usan Gestión
/// del calendario (un equipo fijo) y Coordinación → Horarios (con el equipo a elegir o en solo lectura y con Borrar).
class HorarioFormDialog extends StatefulWidget {
  const HorarioFormDialog({
    super.key,
    required this.calendarioService,
    this.equipoId,
    this.horarioExistente,
    this.equipos,
    this.mostrarEquipo = false,
    this.diaInicial = 1,
    this.lugares = const [],
    this.permitirBorrar = false,
  });

  final CalendarioService calendarioService;

  /// El equipo del alta (o el preseleccionado cuando hay [equipos]).
  final int? equipoId;
  final HorarioEntrenamientoModel? horarioExistente;

  /// Los equipos a elegir en un alta (en el orden del club); sin ellos, el equipo es [equipoId].
  final List<EquipoOpcion>? equipos;

  /// Al editar, enseñar el equipo en solo lectura.
  final bool mostrarEquipo;
  final int diaInicial;

  /// Sugerencias para el lugar.
  final List<String> lugares;
  final bool permitirBorrar;

  @override
  State<HorarioFormDialog> createState() => _HorarioFormDialogState();
}

class _HorarioFormDialogState extends State<HorarioFormDialog> {
  late final TextEditingController _observacionesController;
  String? _lugar;
  String? _zona;
  LugaresEntrenamientoModel _lugaresConfig = LugaresEntrenamientoModel.porDefecto;

  late int _diaSemana;
  late TimeOfDay _hora;
  TimeOfDay? _horaFin;
  bool _activo = true;
  int? _equipoId;

  bool _guardando = false;
  String? _error;

  bool get _esEdicion => widget.horarioExistente != null;

  AppLocalizations get _t => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();

    final horario = widget.horarioExistente;

    _observacionesController = TextEditingController(
      text: horario?.observaciones ?? '',
    );
    _lugar = horario?.lugar;
    _zona = horario?.zona;
    _diaSemana = horario?.diaSemana ?? widget.diaInicial;
    _activo = horario?.activo ?? true;
    _equipoId = widget.equipoId ?? widget.equipos?.firstOrNull?.id;
    _hora = horaDeTexto(horario?.hora) ?? const TimeOfDay(hour: 18, minute: 0);
    _horaFin = horaDeTexto(horario?.horaFin);
  }

  @override
  void dispose() {
    _observacionesController.dispose();
    super.dispose();
  }

  String _etiquetaDia(int dia) {
    switch (dia) {
      case 1:
        return _t.weekdayMonday;
      case 2:
        return _t.weekdayTuesday;
      case 3:
        return _t.weekdayWednesday;
      case 4:
        return _t.weekdayThursday;
      case 5:
        return _t.weekdayFriday;
      case 6:
        return _t.weekdaySaturday;
      default:
        return _t.weekdaySunday;
    }
  }

  /// Guardar se deshabilita mientras haya error en las horas (franja del horario semanal, fin posterior, máximo 3 h).
  bool get _hayErrorDeHoras =>
      errorFranjaHorario(_t, _hora, _horaFin) != null ||
      errorHoraFin(_t, _hora, _horaFin) != null;

  Future<void> _guardar() async {
    final errorFin =
        errorFranjaHorario(_t, _hora, _horaFin) ??
        errorHoraFin(_t, _hora, _horaFin);

    if (errorFin != null) {
      setState(() => _error = errorFin);
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });

    try {
      final lugar = _lugar;
      // La zona solo existe con un lugar que la tenga; si no, null (el servidor también la borra)
      final zona = _lugaresConfig.tieneZonas(lugar) ? _zona : null;
      final observaciones = observacionesParaEnviar(
        _observacionesController.text,
      );
      final fin = _horaFin == null ? null : horaATexto(_horaFin!);

      if (_esEdicion) {
        await widget.calendarioService.actualizarHorario(
          horarioId: widget.horarioExistente!.id,
          diaSemana: _diaSemana,
          hora: horaATexto(_hora),
          horaFin: fin,
          lugar: lugar,
          observaciones: observaciones,
          zona: zona,
          activo: _activo,
        );
      } else {
        await widget.calendarioService.crearHorario(
          equipoId: _equipoId!,
          diaSemana: _diaSemana,
          hora: horaATexto(_hora),
          horaFin: fin,
          lugar: lugar,
          observaciones: observaciones,
          zona: zona,
        );
      }

      if (!mounted) return;

      Navigator.pop(context, ResultadoHorarioForm.guardado);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = mensajeDeAdmin(_t, e);
        _guardando = false;
      });
    }
  }

  Future<void> _borrar() async {
    final t = _t;

    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.weeklyScheduleDeactivateConfirmTitle),
        content: Text(t.weeklyScheduleDeactivateConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(t.cancel),
          ),
          FilledButton(
            key: const ValueKey('confirmar-borrar-horario'),
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(context, true),
            child: Text(t.delete),
          ),
        ],
      ),
    );

    if (confirmado != true || !mounted) return;

    setState(() {
      _guardando = true;
      _error = null;
    });

    try {
      await widget.calendarioService.eliminarHorario(
        widget.horarioExistente!.id,
      );

      if (!mounted) return;

      Navigator.pop(context, ResultadoHorarioForm.borrado);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = mensajeDeAdmin(_t, e);
        _guardando = false;
      });
    }
  }

  Widget _campoEquipo() {
    final t = _t;
    final equipos = widget.equipos;

    if (!_esEdicion && equipos != null) {
      return DropdownButtonFormField<int>(
        key: const ValueKey('campo-equipo'),
        initialValue: equipos.any((e) => e.id == _equipoId) ? _equipoId : null,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: t.schedulesTeamLabel,
          border: const OutlineInputBorder(),
        ),
        items: [
          for (final e in equipos)
            DropdownMenuItem(value: e.id, child: Text(e.nombre)),
        ],
        onChanged: _guardando ? null : (v) => setState(() => _equipoId = v),
      );
    }

    return InputDecorator(
      key: const ValueKey('campo-equipo-solo-lectura'),
      decoration: InputDecoration(
        labelText: t.schedulesTeamLabel,
        border: const OutlineInputBorder(),
        enabled: false,
      ),
      child: Text(widget.horarioExistente?.equipo ?? ''),
    );
  }

  Widget _campoZona() {
    final t = _t;
    final zonas = [
      for (final z in _lugaresConfig.zonas)
        if (nombreZona(t, z) != null) z,
    ];

    return DropdownButtonFormField<String?>(
      key: const ValueKey('campo-zona'),
      initialValue: zonas.contains(_zona) ? _zona : null,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: t.trainingZoneLabel,
        border: const OutlineInputBorder(),
      ),
      items: [
        DropdownMenuItem<String?>(value: null, child: Text(t.trainingZoneNone)),
        for (final z in zonas)
          DropdownMenuItem<String?>(value: z, child: Text(nombreZona(t, z)!)),
      ],
      onChanged: _guardando ? null : (v) => setState(() => _zona = v),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = _t;

    return AlertDialog(
      title: Text(
        _esEdicion
            ? t.weeklyScheduleFormTitleEdit
            : t.weeklyScheduleFormTitleNew,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.equipos != null || widget.mostrarEquipo) ...[
              _campoEquipo(),
              const SizedBox(height: 14),
            ],
            DropdownButtonFormField<int>(
              key: const ValueKey('campo-dia'),
              initialValue: _diaSemana,
              decoration: InputDecoration(
                labelText: t.weeklyScheduleDayLabel,
                border: const OutlineInputBorder(),
              ),
              items: [
                for (var dia = 1; dia <= 7; dia++)
                  DropdownMenuItem(value: dia, child: Text(_etiquetaDia(dia))),
              ],
              onChanged: _guardando
                  ? null
                  : (valor) {
                      if (valor == null) return;

                      setState(() => _diaSemana = valor);
                    },
            ),
            const SizedBox(height: 14),
            SelectorHoras(
              horaInicial: _hora,
              horaFinInicial: _horaFin,
              etiquetaHora: t.weeklyScheduleTimeLabel,
              enabled: !_guardando,
              franjaSemanal: true,
              onChanged: (hora, fin) => setState(() {
                _hora = hora;
                _horaFin = fin;
                _error = null;
              }),
            ),
            const SizedBox(height: 14),
            SelectorLugarEntrenamiento(
              calendarioService: widget.calendarioService,
              lugarInicial: widget.horarioExistente?.lugar,
              sugerencias: widget.lugares,
              enabled: !_guardando,
              onChanged: (lugar) => setState(() => _lugar = lugar),
              onConfig: (c) => setState(() => _lugaresConfig = c),
            ),
            if (_lugaresConfig.tieneZonas(_lugar)) ...[
              const SizedBox(height: 14),
              _campoZona(),
            ],
            const SizedBox(height: 14),
            CampoObservacionesEntrenamiento(
              controller: _observacionesController,
              ayuda: t.trainingNotesHelpWeekly,
              enabled: !_guardando,
            ),
            if (_esEdicion) ...[
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(t.weeklyScheduleActiveLabel),
                value: _activo,
                onChanged: _guardando
                    ? null
                    : (valor) => setState(() => _activo = valor),
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                key: const ValueKey('error-formulario-horario'),
                style: const TextStyle(color: Colors.redAccent),
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (widget.permitirBorrar && _esEdicion)
          TextButton(
            key: const ValueKey('borrar-horario'),
            style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
            onPressed: _guardando ? null : _borrar,
            child: Text(t.delete),
          ),
        TextButton(
          onPressed: _guardando ? null : () => Navigator.pop(context),
          child: Text(t.cancel),
        ),
        FilledButton(
          key: const ValueKey('guardar-horario'),
          onPressed: _guardando || _hayErrorDeHoras ? null : _guardar,
          child: _guardando
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(t.save),
        ),
      ],
    );
  }
}
