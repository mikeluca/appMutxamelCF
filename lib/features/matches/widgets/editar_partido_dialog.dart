import 'package:material_ui/material_ui.dart';

import '../../../core/utils/fecha_visualizacion.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../models/match_model.dart';
import '../services/match_service.dart';

/// Abre el diálogo de edición de [partido] (el mismo de Mis partidos: rival, tipo, fecha, hora y campo). Devuelve true
/// si se ha guardado o borrado (quien llama recarga su lista) y enseña el mensaje de lo que ha pasado. [partido] tiene
/// que venir completo (campo, tipo y hora): el diálogo guarda lo que ve.
Future<bool> abrirEdicionPartido(
  BuildContext context, {
  required MatchModel partido,
  required int equipoId,
  MatchService? servicio,
}) async {
  final resultado = await showDialog<String>(
    context: context,
    builder: (_) => EditarPartidoDialog(
      matchService: servicio ?? MatchService(),
      equipoId: equipoId,
      partidoExistente: partido,
    ),
  );

  if (resultado == null || !context.mounted) return false;

  final t = AppLocalizations.of(context);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        resultado == 'eliminado'
            ? t.matchDeletedSuccess
            : t.matchUpdatedSuccess,
      ),
    ),
  );

  return true;
}

/// Diálogo de alta y edición de un partido (devuelve "guardado", "eliminado" o null si se cancela).
class EditarPartidoDialog extends StatefulWidget {
  final MatchService matchService;
  final int equipoId;
  final MatchModel? partidoExistente;

  const EditarPartidoDialog({
    super.key,
    required this.matchService,
    required this.equipoId,
    this.partidoExistente,
  });

  @override
  State<EditarPartidoDialog> createState() => EditarPartidoDialogState();
}

class EditarPartidoDialogState extends State<EditarPartidoDialog> {
  static const _tiposPartido = ['LIGA', 'AMISTOSO', 'COPA', 'TORNEO'];

  AppLocalizations get _t => AppLocalizations.of(context);

  String _etiquetaTipoPartido(String tipo) {
    switch (tipo) {
      case 'LIGA':
        return _t.matchTypeLiga;
      case 'AMISTOSO':
        return _t.matchTypeAmistoso;
      case 'COPA':
        return _t.matchTypeCopa;
      case 'TORNEO':
        return _t.matchTypeTorneo;
      default:
        return tipo;
    }
  }

  late final TextEditingController _rivalController;
  late final TextEditingController _horaController;
  late final TextEditingController _campoController;

  DateTime? _dia;
  late String _tipo;
  bool _guardando = false;
  String? _error;

  bool get _esEdicion => widget.partidoExistente != null;

  @override
  void initState() {
    super.initState();

    final partido = widget.partidoExistente;

    _rivalController = TextEditingController(text: partido?.rival ?? '');
    _horaController = TextEditingController(text: partido?.hora ?? '');
    _campoController = TextEditingController(text: partido?.campo ?? '');
    _dia = partido?.dia;

    // 'LIGA' por defecto tanto al crear un partido nuevo como si el
    // partido existente no trae un tipo reconocido.
    final tipoExistente = partido?.tipo?.trim().toUpperCase();
    _tipo = _tiposPartido.contains(tipoExistente) ? tipoExistente! : 'LIGA';
  }

  @override
  void dispose() {
    _rivalController.dispose();
    _horaController.dispose();
    _campoController.dispose();
    super.dispose();
  }

  Future<void> _seleccionarFecha() async {
    final ahora = DateTime.now();

    final fecha = await showDatePicker(
      context: context,
      initialDate: _dia ?? ahora,
      firstDate: DateTime(ahora.year - 3),
      lastDate: DateTime(ahora.year + 3),
    );

    if (fecha == null) return;

    setState(() {
      _dia = fecha;
    });
  }

  /// El día elegido no es el que tenía el partido (solo importa el día: la hora no cuenta).
  bool _cambiaElDia(MatchModel existente) {
    final antes = existente.dia;
    final ahora = _dia;

    if (antes == null || ahora == null) return antes != ahora;

    return antes.year != ahora.year ||
        antes.month != ahora.month ||
        antes.day != ahora.day;
  }

  Future<void> _guardar() async {
    final rival = _rivalController.text.trim();

    if (rival.isEmpty) {
      setState(() {
        _error = _t.rivalRequiredError;
      });
      return;
    }

    // Un partido suspendido que cambia de día deja de estar suspendido: se avisa antes de guardar
    final existente = widget.partidoExistente;

    if (existente != null && existente.suspendido && _cambiaElDia(existente)) {
      final seguir = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(_t.matchSuspendChangeDateWarning),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(_t.cancel),
            ),
            FilledButton(
              key: const ValueKey('confirmar-cambio-fecha'),
              onPressed: () => Navigator.pop(context, true),
              child: Text(_t.save),
            ),
          ],
        ),
      );

      if (seguir != true || !mounted) return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });

    try {
      final dia = _dia == null ? null : _formatearFechaApi(_dia!);
      final hora = _horaController.text.trim().isEmpty
          ? null
          : _horaController.text.trim();
      final campo = _campoController.text.trim().isEmpty
          ? null
          : _campoController.text.trim();
      // El resultado ya no se edita desde este dialogo (solo desde el
      // formulario dedicado tras jugarse el partido): se conserva el
      // valor que ya tuviera para no perderlo al editar otros campos.
      final resultado = widget.partidoExistente?.resultado;

      if (_esEdicion) {
        await widget.matchService.actualizarPartido(
          partidoId: widget.partidoExistente!.id!,
          equipoId: widget.equipoId,
          rival: rival,
          dia: dia,
          hora: hora,
          campo: campo,
          resultado: resultado,
          tipo: _tipo,
        );
      } else {
        await widget.matchService.crearPartido(
          equipoId: widget.equipoId,
          rival: rival,
          dia: dia,
          hora: hora,
          campo: campo,
          resultado: resultado,
          tipo: _tipo,
        );
      }

      if (!mounted) return;

      Navigator.pop(context, 'guardado');
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
        _guardando = false;
      });
    }
  }

  Future<void> _eliminar() async {
    final partido = widget.partidoExistente;

    if (partido == null || partido.id == null) return;

    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_t.deleteMatchTitle),
        content: Text(_t.deleteMatchConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(_t.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(context, true),
            child: Text(_t.delete),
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
      await widget.matchService.eliminarPartido(partido.id!);

      if (!mounted) return;

      Navigator.pop(context, 'eliminado');
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
        _guardando = false;
      });
    }
  }

  String _formatearFechaApi(DateTime fecha) {
    final year = fecha.year.toString().padLeft(4, '0');
    final month = fecha.month.toString().padLeft(2, '0');
    final day = fecha.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  String _formatearFechaVisible(DateTime fecha) =>
      formatearFechaConDiaSemana(fecha, _t);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_esEdicion ? _t.editMatchTitle : _t.newMatchTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _rivalController,
              enabled: !_guardando,
              decoration: InputDecoration(
                labelText: _t.rivalLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _tipo,
              decoration: InputDecoration(
                labelText: _t.matchTypeLabel,
                border: const OutlineInputBorder(),
              ),
              items: _tiposPartido
                  .map(
                    (tipo) => DropdownMenuItem(
                      value: tipo,
                      child: Text(_etiquetaTipoPartido(tipo)),
                    ),
                  )
                  .toList(),
              onChanged: _guardando
                  ? null
                  : (valor) {
                      if (valor == null) return;

                      setState(() {
                        _tipo = valor;
                      });
                    },
            ),
            const SizedBox(height: 14),
            InkWell(
              borderRadius: BorderRadius.circular(4),
              onTap: _guardando ? null : _seleccionarFecha,
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: _t.dateLabel,
                  border: const OutlineInputBorder(),
                  suffixIcon: const Icon(Icons.calendar_today_outlined),
                ),
                child: Text(
                  _dia == null
                      ? _t.noDateSelected
                      : _formatearFechaVisible(_dia!),
                ),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _horaController,
              enabled: !_guardando,
              decoration: InputDecoration(
                labelText: _t.hourLabelHint,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _campoController,
              enabled: !_guardando,
              decoration: InputDecoration(
                labelText: _t.fieldLabelCampo,
                border: const OutlineInputBorder(),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: Colors.redAccent)),
            ],
          ],
        ),
      ),
      actions: [
        if (_esEdicion)
          TextButton(
            onPressed: _guardando ? null : _eliminar,
            style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
            child: Text(_t.delete),
          ),
        TextButton(
          onPressed: _guardando ? null : () => Navigator.pop(context),
          child: Text(_t.cancel),
        ),
        FilledButton(
          onPressed: _guardando ? null : _guardar,
          child: _guardando
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(_t.save),
        ),
      ],
    );
  }
}

/// El partido completo (campo, tipo y hora) de [equipoId] con ese [partidoId], o null si no se puede cargar. Para las
/// pantallas que solo conocen un resumen del partido (Fin de semana): el diálogo de edición guarda lo que ve, así que
/// nunca se abre con datos que faltan (se guardarían vacíos).
Future<MatchModel?> cargarPartidoCompleto({
  required int equipoId,
  required int partidoId,
  MatchService? servicio,
}) async {
  try {
    final partidos = await (servicio ?? MatchService()).obtenerUltimosPorEquipoId(
      equipoId,
      limite: 100,
    );

    for (final p in partidos) {
      if (p.id == partidoId) return p;
    }
  } catch (_) {
    // Sin red o con error: no se abre la edición
  }

  return null;
}
