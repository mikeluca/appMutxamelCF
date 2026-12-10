// table_calendar aún usa package:flutter/material.dart: necesita su Material.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy show Material, MaterialType;
import 'package:material_ui/material_ui.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../model/festivo_model.dart';

/// Vista visual del calendario (mes o semana, con marcadores por día
/// que tiene eventos) + agenda del día seleccionado debajo. Reutilizada
/// tanto por la vista de jugador/familiar (calendario único combinando
/// varios equipos) como por la de gestión del entrenador/coordinador
/// (un único equipo): es genérica sobre el tipo de elemento [T] para
/// que cada pantalla pueda decorar sus eventos con el contexto que
/// necesite (equipo, jugador...) sin acoplar este widget a un modelo
/// concreto. [fechaDe] indica cómo obtener la fecha de cada elemento y
/// [itemBuilder] cómo pintarlo.
class CalendarioMensual<T> extends StatefulWidget {
  final List<T> items;
  final DateTime Function(T item) fechaDe;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final String textoSinEventosDia;
  final String locale;
  final DateTime? primerDia;
  final DateTime? ultimoDia;

  /// Día que aparece seleccionado al abrir (hoy si es null o si cae fuera de
  /// [primerDia]-[ultimoDia]).
  final DateTime? diaInicial;

  /// Los festivos del equipo: sus días se marcan (fondo suave e icono) y, al elegir uno, la agenda del día empieza por una
  /// fila "Festivo: Navidad (22/12 – 06/01)". Un entrenamiento suelto en un festivo se ve igual, encima de la marca.
  final List<FestivoModel> festivos;

  const CalendarioMensual({
    super.key,
    required this.items,
    required this.fechaDe,
    required this.itemBuilder,
    required this.textoSinEventosDia,
    required this.locale,
    this.primerDia,
    this.ultimoDia,
    this.diaInicial,
    this.festivos = const [],
  });

  @override
  State<CalendarioMensual<T>> createState() => _CalendarioMensualState<T>();
}

class _CalendarioMensualState<T> extends State<CalendarioMensual<T>> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  CalendarFormat _formato = CalendarFormat.month;

  @override
  void initState() {
    super.initState();

    final hoy = _soloFecha(DateTime.now());
    final inicial = widget.diaInicial == null
        ? null
        : _soloFecha(widget.diaInicial!);

    final dentroDeLaVentana =
        inicial != null &&
        (widget.primerDia == null ||
            !inicial.isBefore(_soloFecha(widget.primerDia!))) &&
        (widget.ultimoDia == null ||
            !inicial.isAfter(_soloFecha(widget.ultimoDia!)));

    _focusedDay = dentroDeLaVentana ? inicial : hoy;
    _selectedDay = _focusedDay;
  }

  DateTime _soloFecha(DateTime fecha) =>
      DateTime(fecha.year, fecha.month, fecha.day);

  List<FestivoModel> _festivosDelDia(DateTime dia) =>
      widget.festivos.where((f) => f.contiene(dia)).toList();

  List<T> _eventosDelDia(DateTime dia) {
    final clave = _soloFecha(dia);

    return widget.items
        .where((item) => _soloFecha(widget.fechaDe(item)) == clave)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final eventosDelDiaSeleccionado = _eventosDelDia(_selectedDay);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          margin: EdgeInsets.zero,
          color: colors.surface,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            // table_calendar aún importa package:flutter/material.dart: puente temporal.
            // ignore: deprecated_member_use
            child: MaterialUiCompatibilityBridge(
              child: legacy.Material(
                type: legacy.MaterialType.transparency,
                child: TableCalendar<T>(
                  locale: widget.locale,
                  firstDay:
                      widget.primerDia ??
                      DateTime.now().subtract(const Duration(days: 365)),
                  lastDay:
                      widget.ultimoDia ??
                      DateTime.now().add(const Duration(days: 365)),
                  focusedDay: _focusedDay,
                  currentDay: _soloFecha(DateTime.now()),
                  selectedDayPredicate: (dia) =>
                      _soloFecha(dia) == _selectedDay,
                  calendarFormat: _formato,
                  availableCalendarFormats: const {
                    CalendarFormat.month: 'Mes',
                    CalendarFormat.week: 'Semana',
                  },
                  startingDayOfWeek: StartingDayOfWeek.monday,
                  eventLoader: _eventosDelDia,
                  holidayPredicate: (dia) => _festivosDelDia(dia).isNotEmpty,
                  calendarBuilders: CalendarBuilders<T>(
                    markerBuilder: (context, dia, eventos) {
                      if (_festivosDelDia(dia).isEmpty) return null;

                      // Un festivo: el icono en la esquina, y los puntos de los eventos (si hay) debajo
                      return Stack(
                        children: [
                          Positioned(
                            top: 2,
                            right: 4,
                            child: Icon(
                              Icons.event_available,
                              size: 12,
                              color: colors.tertiary,
                              semanticLabel: _festivosDelDia(dia).first.nombre,
                            ),
                          ),
                          if (eventos.isNotEmpty)
                            Positioned(
                              bottom: 4,
                              left: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  for (
                                    var i = 0;
                                    i < eventos.length && i < 3;
                                    i++
                                  )
                                    Container(
                                      width: 6,
                                      height: 6,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colors.secondary,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  onFormatChanged: (formato) {
                    setState(() => _formato = formato);
                  },
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = _soloFecha(selectedDay);
                      _focusedDay = focusedDay;
                    });
                  },
                  headerStyle: HeaderStyle(
                    formatButtonShowsNext: false,
                    titleCentered: true,
                    formatButtonDecoration: BoxDecoration(
                      border: Border.all(color: colors.outlineVariant),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    formatButtonTextStyle: TextStyle(color: colors.onSurface),
                    titleTextStyle: TextStyle(
                      color: colors.onSurface,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                    leftChevronIcon: Icon(
                      Icons.chevron_left,
                      color: colors.onSurface,
                    ),
                    rightChevronIcon: Icon(
                      Icons.chevron_right,
                      color: colors.onSurface,
                    ),
                  ),
                  daysOfWeekStyle: DaysOfWeekStyle(
                    weekdayStyle: TextStyle(color: colors.onSurfaceVariant),
                    weekendStyle: TextStyle(color: colors.onSurfaceVariant),
                  ),
                  calendarStyle: CalendarStyle(
                    outsideDaysVisible: false,
                    defaultTextStyle: TextStyle(color: colors.onSurface),
                    weekendTextStyle: TextStyle(color: colors.onSurface),
                    todayDecoration: BoxDecoration(
                      color: colors.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    todayTextStyle: TextStyle(color: colors.onPrimaryContainer),
                    selectedDecoration: BoxDecoration(
                      color: colors.primary,
                      shape: BoxShape.circle,
                    ),
                    selectedTextStyle: TextStyle(color: colors.onPrimary),
                    markerDecoration: BoxDecoration(
                      color: colors.secondary,
                      shape: BoxShape.circle,
                    ),
                    markersMaxCount: 3,
                    holidayDecoration: BoxDecoration(
                      color: colors.tertiaryContainer.withValues(alpha: 0.6),
                      shape: BoxShape.circle,
                    ),
                    holidayTextStyle: TextStyle(color: colors.onSurface),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        // El día es festivo: una fila por cada festivo que lo cubre, encima de lo que haya
        for (final festivo in _festivosDelDia(_selectedDay)) ...[
          Card(
            key: const ValueKey('fila-festivo'),
            margin: EdgeInsets.zero,
            color: colors.tertiaryContainer.withValues(alpha: 0.6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Icon(
                    Icons.event_available,
                    color: colors.onTertiaryContainer,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppLocalizations.of(
                        context,
                      ).calendarHolidayRow(festivo.nombre, festivo.rangoTexto),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: colors.onTertiaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (eventosDelDiaSeleccionado.isEmpty)
          Card(
            margin: EdgeInsets.zero,
            color: colors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(Icons.event_busy, color: colors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.textoSinEventosDia,
                      style: TextStyle(color: colors.onSurface),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          Column(
            children: [
              for (final item in eventosDelDiaSeleccionado) ...[
                widget.itemBuilder(context, item),
                const SizedBox(height: 10),
              ],
            ],
          ),
      ],
    );
  }
}
