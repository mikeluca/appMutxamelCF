/// "18:00–19:30" si hay hora de fin; solo "18:00" si no; "" sin hora de inicio.
String franjaHoras(String? hora, String? horaFin) {
  final inicio = hora?.trim() ?? '';
  final fin = horaFin?.trim() ?? '';

  if (inicio.isEmpty) return '';
  if (fin.isEmpty) return inicio;

  return '$inicio–$fin';
}
