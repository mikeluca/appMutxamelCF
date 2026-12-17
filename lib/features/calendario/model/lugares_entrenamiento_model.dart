import '../../../l10n/gen/app_localizations.dart';

/// Los códigos de las zonas del campo de fútbol de Els Oms (los mismos que en el servidor).
const String zonaCampoEntero = 'CAMPO_ENTERO';
const String zonaMitad1 = 'MITAD_1';
const String zonaMitad2 = 'MITAD_2';

const List<String> codigosZona = [zonaCampoEntero, zonaMitad1, zonaMitad2];

/// El lugar con zonas de siempre (Els Oms Fútbol), por si el servidor no contesta.
const String lugarElsOmsFutbol = 'Polideportivo Mutxamel "Els Oms" Fútbol';

/// El nombre de una zona en el idioma de la app; null si no hay zona o no se conoce.
String? nombreZona(AppLocalizations t, String? codigo) => switch (codigo) {
  zonaCampoEntero => t.trainingZoneWhole,
  zonaMitad1 => t.trainingZoneHalf1,
  zonaMitad2 => t.trainingZoneHalf2,
  _ => null,
};

/// «lugar · zona» (o solo el lugar si no hay zona). Null si no hay ninguno de los dos.
String? lugarConZona(AppLocalizations t, String? lugar, String? zona) {
  final nombre = nombreZona(t, zona);
  final l = lugar?.trim() ?? '';

  if (l.isEmpty) return nombre;
  if (nombre == null) return l;

  return '$l · $nombre';
}

/// Lo que manda `GET /api/app/lugares-entrenamiento`: las opciones del desplegable del lugar y qué lugares tienen zonas
/// (con sus códigos). Sin red, la app usa [porDefecto].
class LugaresEntrenamientoModel {
  final List<String> predefinidos;

  /// Los lugares que dejan elegir una zona del campo.
  final List<String> conZonas;

  /// Los códigos de zona que acepta el servidor, en orden.
  final List<String> zonas;

  const LugaresEntrenamientoModel({
    required this.predefinidos,
    required this.conZonas,
    required this.zonas,
  });

  static const LugaresEntrenamientoModel porDefecto =
      LugaresEntrenamientoModel(
        predefinidos: [
          lugarElsOmsFutbol,
          'Polideportivo Mutxamel "Els Oms" Fútbol Sala',
          'Hogar Provincial de Alicante',
        ],
        conZonas: [lugarElsOmsFutbol],
        zonas: codigosZona,
      );

  factory LugaresEntrenamientoModel.fromJson(Map<String, dynamic> json) {
    List<String> lista(Object? v) => [
      for (final e in v as List<dynamic>? ?? []) e.toString(),
    ];

    final predefinidos = lista(json['predefinidos']);

    if (predefinidos.isEmpty) return porDefecto;

    // Un servidor antiguo no manda las zonas: se usan las de siempre
    final zonas = [
      for (final z in json['zonas'] as List<dynamic>? ?? [])
        if (z is Map<String, dynamic>) z['codigo'].toString(),
    ];

    return LugaresEntrenamientoModel(
      predefinidos: predefinidos,
      conZonas: json.containsKey('conZonas')
          ? lista(json['conZonas'])
          : const [lugarElsOmsFutbol],
      zonas: zonas.isEmpty ? codigosZona : zonas,
    );
  }

  bool tieneZonas(String? lugar) => lugar != null && conZonas.contains(lugar);
}
