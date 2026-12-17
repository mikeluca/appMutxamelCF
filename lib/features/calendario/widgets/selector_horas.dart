import 'package:material_ui/material_ui.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../utils/franja_horas.dart';

/// "HH:mm" de una hora.
String horaATexto(TimeOfDay hora) =>
    '${hora.hour.toString().padLeft(2, '0')}:'
    '${hora.minute.toString().padLeft(2, '0')}';

/// El selector de hora del sistema siempre en 24 h (nunca AM/PM, vaya como vaya el idioma del móvil) y con la esfera.
Future<TimeOfDay?> elegirHora24(BuildContext context, TimeOfDay inicial) {
  return showTimePicker(
    context: context,
    initialTime: inicial,
    initialEntryMode: TimePickerEntryMode.dial,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
      child: child!,
    ),
  );
}

/// La hora de un "HH:mm" (o null si no se entiende).
TimeOfDay? horaDeTexto(String? texto) {
  final partes = (texto ?? '').trim().split(':');

  if (partes.length < 2) return null;

  final h = int.tryParse(partes[0]);
  final m = int.tryParse(partes[1]);

  if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) return null;

  return TimeOfDay(hour: h, minute: m);
}

/// La hora de inicio más [minutos]; null si se pasa de la medianoche.
TimeOfDay? sumarMinutos(TimeOfDay hora, int minutos) {
  final total = hora.hour * 60 + hora.minute + minutos;

  if (total >= 24 * 60) return null;

  return TimeOfDay(hour: total ~/ 60, minute: total % 60);
}

/// Lo que la hora de fin propone al elegir la de inicio: 90 minutos después.
const int minutosPorDefecto = 90;

/// Lo máximo que puede durar un entrenamiento (igual que el servidor).
const int minutosMaximos = 180;

/// El mensaje de error de la hora de fin respecto a la de inicio (el mismo criterio que el servidor: posterior al inicio y
/// como máximo 3 horas); null si es válida o no hay hora de fin.
String? errorHoraFin(AppLocalizations t, TimeOfDay inicio, TimeOfDay? fin) {
  if (fin == null) return null;

  final diferencia =
      (fin.hour * 60 + fin.minute) - (inicio.hour * 60 + inicio.minute);

  if (diferencia <= 0) return t.scheduleEndTimeAfterStart;
  if (diferencia > minutosMaximos) return t.scheduleEndTimeTooLong;

  return null;
}

/// La franja del **horario semanal** (no la de las sesiones sueltas ni la de editar una sesión): el inicio entre las 15:00 y
/// las 22:59 y el fin, si lo hay, como muy tarde a las 23:00.
const TimeOfDay inicioMinimoHorario = TimeOfDay(hour: 15, minute: 0);
const TimeOfDay finMaximoHorario = TimeOfDay(hour: 23, minute: 0);

int _minutosDe(TimeOfDay hora) => hora.hour * 60 + hora.minute;

/// El error de la franja del horario semanal (el mismo criterio que el servidor): inicio antes de las 15:00 o a las 23:00 o
/// más tarde, o fin después de las 23:00; null si está dentro.
String? errorFranjaHorario(
  AppLocalizations t,
  TimeOfDay inicio,
  TimeOfDay? fin,
) {
  final i = _minutosDe(inicio);

  if (i < _minutosDe(inicioMinimoHorario) ||
      i >= _minutosDe(finMaximoHorario)) {
    return t.scheduleOutOfRange;
  }

  if (fin != null && _minutosDe(fin) > _minutosDe(finMaximoHorario)) {
    return t.scheduleOutOfRange;
  }

  return null;
}

/// La hora de fin que se propone al elegir la de inicio: 90 minutos después. En el horario semanal se recorta a las 23:00 como
/// máximo y, si el inicio es a las 22:59 o más tarde, no se propone ninguna.
TimeOfDay? finPropuesto(TimeOfDay inicio, {bool franjaSemanal = false}) {
  final propuesta = sumarMinutos(inicio, minutosPorDefecto);

  if (!franjaSemanal) return propuesta;

  if (_minutosDe(inicio) >= _minutosDe(finMaximoHorario) - 1) return null;

  if (propuesta == null ||
      _minutosDe(propuesta) > _minutosDe(finMaximoHorario)) {
    return finMaximoHorario;
  }

  return propuesta;
}

/// "de 18:00 a 19:30" para el lector de pantalla; sin hora de fin, solo la hora.
String textoFranjaAccesible(AppLocalizations t, String? hora, String? horaFin) {
  final fin = horaFin?.trim() ?? '';

  if (fin.isEmpty) return franjaHoras(hora, null);

  return t.timeRangeSemantics(hora ?? '', fin);
}

/// Un texto con una franja ("Martes · 18:00–19:30") que el lector de pantalla dice "Martes · de 18:00 a 19:30".
class TextoConFranja extends StatelessWidget {
  const TextoConFranja({
    super.key,
    required this.visible,
    required this.prefijo,
    required this.hora,
    required this.horaFin,
    this.style,
  });

  /// Lo que se ve, completo.
  final String visible;

  /// Lo que va antes de la franja en la versión hablada ("Martes · ").
  final String prefijo;
  final String? hora;
  final String? horaFin;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Semantics(
      label: '$prefijo${textoFranjaAccesible(t, hora, horaFin)}',
      excludeSemantics: true,
      child: Text(visible, style: style),
    );
  }
}

/// Los dos campos de hora de un entrenamiento, uno al lado del otro: Hora (inicio) y Hora de fin (con un botón para
/// quitarla). Al elegir la de inicio con la de fin vacía, propone inicio + 90 minutos. Avisa de cada cambio con
/// [onChanged]; el error de la hora de fin se ve en cuanto se elige.
class SelectorHoras extends StatefulWidget {
  const SelectorHoras({
    super.key,
    required this.horaInicial,
    this.horaFinInicial,
    required this.onChanged,
    required this.etiquetaHora,
    this.enabled = true,
    this.franjaSemanal = false,
  });

  final TimeOfDay horaInicial;
  final TimeOfDay? horaFinInicial;
  final void Function(TimeOfDay hora, TimeOfDay? horaFin) onChanged;
  final String etiquetaHora;
  final bool enabled;

  /// Aplica la franja del horario semanal (15:00–23:00): error si se sale, el selector se abre dentro de ella y la
  /// propuesta de fin se recorta a las 23:00. Las sesiones sueltas y editar una sesión no la usan.
  final bool franjaSemanal;

  @override
  State<SelectorHoras> createState() => _SelectorHorasState();
}

class _SelectorHorasState extends State<SelectorHoras> {
  late TimeOfDay _hora = widget.horaInicial;
  late TimeOfDay? _fin = widget.horaFinInicial;

  AppLocalizations get _t => AppLocalizations.of(context);

  Future<void> _elegirHora() async {
    // En el horario semanal el selector se abre siempre en una hora de la franja
    final fuera =
        widget.franjaSemanal && errorFranjaHorario(_t, _hora, null) != null;

    final elegida = await elegirHora24(
      context,
      fuera ? inicioMinimoHorario : _hora,
    );

    if (elegida == null) return;

    setState(() {
      _hora = elegida;
      _fin ??= finPropuesto(elegida, franjaSemanal: widget.franjaSemanal);
    });

    widget.onChanged(_hora, _fin);
  }

  Future<void> _elegirFin() async {
    final elegida = await elegirHora24(
      context,
      _fin ??
          finPropuesto(_hora, franjaSemanal: widget.franjaSemanal) ??
          _hora,
    );

    if (elegida == null) return;

    setState(() => _fin = elegida);
    widget.onChanged(_hora, _fin);
  }

  void _quitarFin() {
    setState(() => _fin = null);
    widget.onChanged(_hora, null);
  }

  @override
  Widget build(BuildContext context) {
    final t = _t;
    final error = errorHoraFin(t, _hora, _fin);
    final errorFranja = widget.franjaSemanal
        ? errorFranjaHorario(t, _hora, _fin)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: InkWell(
                key: const ValueKey('campo-hora'),
                borderRadius: BorderRadius.circular(4),
                onTap: widget.enabled ? _elegirHora : null,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: widget.etiquetaHora,
                    border: const OutlineInputBorder(),
                    errorText: errorFranja == null ? null : '',
                    errorStyle: const TextStyle(height: 0, fontSize: 0),
                    suffixIcon: const Icon(Icons.access_time),
                  ),
                  child: Text(horaATexto(_hora)),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: InkWell(
                key: const ValueKey('campo-hora-fin'),
                borderRadius: BorderRadius.circular(4),
                onTap: widget.enabled ? _elegirFin : null,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: t.scheduleEndTimeLabel,
                    border: const OutlineInputBorder(),
                    errorText: error == null && errorFranja == null ? null : '',
                    errorStyle: const TextStyle(height: 0, fontSize: 0),
                    suffixIcon: _fin == null
                        ? const Icon(Icons.access_time)
                        : IconButton(
                            key: const ValueKey('quitar-hora-fin'),
                            icon: const Icon(Icons.close),
                            tooltip: t.scheduleEndTimeClear,
                            onPressed: widget.enabled ? _quitarFin : null,
                          ),
                  ),
                  child: Text(_fin == null ? '' : horaATexto(_fin!)),
                ),
              ),
            ),
          ],
        ),
        if (errorFranja != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              errorFranja,
              key: const ValueKey('error-franja-horario'),
              style: const TextStyle(color: Colors.redAccent, fontSize: 12),
            ),
          ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              error,
              key: const ValueKey('error-hora-fin'),
              style: const TextStyle(color: Colors.redAccent, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
