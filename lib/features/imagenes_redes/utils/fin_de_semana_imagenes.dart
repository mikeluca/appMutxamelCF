DateTime _soloDia(DateTime fecha) =>
    DateTime(fecha.year, fecha.month, fecha.day);

/// El viernes más reciente (el de hoy si hoy es viernes), sin hora.
DateTime viernesReciente(DateTime hoy) {
  final dia = _soloDia(hoy);
  final atras = (dia.weekday - DateTime.friday + 7) % 7;

  return DateTime(dia.year, dia.month, dia.day - atras);
}

/// true de viernes a lunes (el fin de semana del club).
bool _estaEnFinDeSemana(DateTime hoy) {
  final dia = _soloDia(hoy).weekday;

  return dia >= DateTime.friday || dia == DateTime.monday;
}

/// El fin de semana (su viernes) con el que abre la pestaña Previa. El fin de semana es de viernes a LUNES (igual que en el
/// servidor): de viernes a lunes abre el actual; de martes a jueves, el que viene.
DateTime viernesPorDefectoPrevia(DateTime hoy) {
  final reciente = viernesReciente(hoy);
  final enFinDeSemana = _estaEnFinDeSemana(hoy);

  return enFinDeSemana
      ? reciente
      : DateTime(reciente.year, reciente.month, reciente.day + 7);
}

/// El fin de semana (su viernes) con el que abre la pestaña Resultados: de lunes a jueves, el último viernes (el lunes es el
/// último día del fin de semana en curso, el de los resultados que se recuerdan a las 9:00; de martes a jueves, el que
/// acaba de terminar); de viernes a domingo el actual aún no ha terminado, así que es el anterior.
DateTime viernesPorDefectoResultados(DateTime hoy) {
  final reciente = viernesReciente(hoy);
  final enFinDeSemana = _soloDia(hoy).weekday >= DateTime.friday;

  return enFinDeSemana
      ? DateTime(reciente.year, reciente.month, reciente.day - 7)
      : reciente;
}

/// El lunes que cierra el fin de semana que empieza ese viernes (viernes + 3).
DateTime lunesDeFinDeSemana(DateTime viernes) =>
    DateTime(viernes.year, viernes.month, viernes.day + 3);

/// true si el fin de semana que empieza ese viernes ya ha terminado (pasó su LUNES).
bool finDeSemanaTerminado(DateTime viernes, DateTime hoy) =>
    _soloDia(hoy).isAfter(lunesDeFinDeSemana(viernes));

/// El viernes siguiente o anterior (por días de calendario: sumar 7 días no se desfasa al cambiar la hora).
DateTime desplazarSemanas(DateTime viernes, int semanas) =>
    DateTime(viernes.year, viernes.month, viernes.day + 7 * semanas);

/// dd/MM
String fechaCortaImagenes(DateTime fecha) {
  final dia = fecha.day.toString().padLeft(2, '0');
  final mes = fecha.month.toString().padLeft(2, '0');

  return '$dia/$mes';
}

/// Suma [dias] días de calendario.
DateTime desplazarDias(DateTime fecha, int dias) =>
    DateTime(fecha.year, fecha.month, fecha.day + dias);
