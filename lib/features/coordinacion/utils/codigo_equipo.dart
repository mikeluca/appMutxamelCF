/// Código corto por categoría (el nombre del equipo empieza por ella). Prebenjamín antes que Benjamín. Es el mismo que
/// usa el cuadrante del panel.
const codigosCategoria = <(String, String)>[
  ('Prebenjamín', 'PreB'),
  ('Benjamín', 'B'),
  ('Alevín', 'A'),
  ('Infantil', 'I'),
  ('Cadete', 'C'),
  ('Juvenil', 'J'),
  ('Filial', 'Filial'),
  ('Primer Equipo', '1er Equipo'),
  ('Escuelita', 'Esc'),
  ('Veteranos', 'Vet'),
];

String _sinTildes(String t) {
  const de = 'áàäâéèëêíìïîóòöôúùüûÁÀÄÂÉÈËÊÍÌÏÎÓÒÖÔÚÙÜÛ';
  const a = 'aaaaeeeeiiiioooouuuuaaaaeeeeiiiioooouuuu';
  final b = StringBuffer();

  for (final c in t.toLowerCase().split('')) {
    final i = de.indexOf(c);

    b.write(i >= 0 ? a[i] : c);
  }

  return b.toString();
}

/// La letra del equipo: la última palabra si es una sola letra, o una letra entre comillas (`Juvenil "B"`). '' si no tiene.
String letraEquipo(String nombre) {
  final palabras = nombre.trim().split(RegExp(r'\s+'))
    ..removeWhere((p) => p.isEmpty);

  if (palabras.length < 2) return '';

  final ultima = palabras.last.replaceAll(
    RegExp('^["\'“”‘’«»]+|["\'“”‘’«»]+\$'),
    '',
  );

  return RegExp(r'^\p{L}$', unicode: true).hasMatch(ultima)
      ? ultima.toUpperCase()
      : '';
}

/// Código corto del equipo para los bloques estrechos: `PreB-A`, `B-A`, `A-C`, `J-B`, `Filial`, `1er Equipo`, `Vet`.
/// La categoría se reconoce por el principio del nombre, sin mayúsculas ni tildes; si no está en la tabla, sus 4 primeras
/// letras (`Femenino A` → `Feme-A`). Sin letra, solo el código de la categoría (`Prebenjamín` → `PreB`).
String codigoEquipo(String nombre) {
  final original = nombre.trim();
  final n = _sinTildes(original);
  final letra = letraEquipo(original);
  String? base;

  for (final (categoria, codigo) in codigosCategoria) {
    final c = _sinTildes(categoria);

    if (n == c || n.startsWith('$c ')) {
      base = codigo;
      break;
    }
  }

  if (base == null) {
    final primera = original.split(RegExp(r'\s+')).first;

    base = primera.length <= 4 ? primera : primera.substring(0, 4);
  }

  return letra.isEmpty ? base : '$base-$letra';
}
