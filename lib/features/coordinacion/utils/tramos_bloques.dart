/// Un horario de una sub-columna del cuadrante: en minutos desde las 00:00. [todoAncho] es Campo entero: cuenta como
/// activo en sus tramos pero siempre va a todo el ancho.
class BloqueEntrada {
  const BloqueEntrada({
    required this.id,
    required this.inicio,
    required this.fin,
    this.todoAncho = false,
  });

  final int id;
  final int inicio;
  final int fin;
  final bool todoAncho;
}

/// Un rectángulo de un horario: de [inicio] a [fin] (minutos), con [izquierda] y [ancho] como fracción (0–1) de la
/// sub-columna.
class RectanguloTramo {
  const RectanguloTramo({
    required this.inicio,
    required this.fin,
    required this.izquierda,
    required this.ancho,
  });

  final int inicio;
  final int fin;
  final double izquierda;
  final double ancho;

  @override
  String toString() => 'Rect($inicio-$fin, izq $izquierda, ancho $ancho)';
}

/// Bloques por tramos: en cada momento un bloque ocupa el ancho libre de su sub-columna (solo, todo el ancho; con otros
/// dos, un tercio) y el ancho cambia a lo largo del bloque cuando cambia con quién coincide.
///
/// [bloques] va EN EL ORDEN FIJO (hora de inicio y, a igual hora, orden del club): decide quién va a la izquierda en
/// todos los tramos. El día se corta por todas las horas de inicio y fin; en cada tramo los activos son los que lo
/// cubren (uno que acaba a las 18:30 y otro que empieza a las 18:30 no coinciden) y cada uno ocupa 1/N. Los tramos
/// seguidos del mismo ancho y posición se juntan en un solo rectángulo. Devuelve los rectángulos de cada id.
Map<int, List<RectanguloTramo>> tramosDeBloques(List<BloqueEntrada> bloques) {
  final resultado = <int, List<RectanguloTramo>>{
    for (final b in bloques) b.id: <RectanguloTramo>[],
  };
  final puntos = <int>{
    for (final b in bloques) ...[b.inicio, b.fin],
  }.toList()..sort();

  bool igual(double a, double b) => (a - b).abs() < 1e-9;

  for (var i = 0; i + 1 < puntos.length; i++) {
    final a = puntos[i];
    final z = puntos[i + 1];
    final activos = [
      for (final b in bloques)
        if (b.inicio < z && b.fin > a) b,
    ];
    final n = activos.length;

    for (var k = 0; k < n; k++) {
      final b = activos[k];
      final izquierda = b.todoAncho ? 0.0 : k / n;
      final ancho = b.todoAncho ? 1.0 : 1 / n;
      final lista = resultado[b.id]!;
      final ultimo = lista.isEmpty ? null : lista.last;

      if (ultimo != null &&
          ultimo.fin == a &&
          igual(ultimo.izquierda, izquierda) &&
          igual(ultimo.ancho, ancho)) {
        lista[lista.length - 1] = RectanguloTramo(
          inicio: ultimo.inicio,
          fin: z,
          izquierda: izquierda,
          ancho: ancho,
        );
      } else {
        lista.add(
          RectanguloTramo(
            inicio: a,
            fin: z,
            izquierda: izquierda,
            ancho: ancho,
          ),
        );
      }
    }
  }

  return resultado;
}

/// El índice del rectángulo más grande (más alto por más ancho); el primero si empatan.
int indiceRectanguloMayor(List<RectanguloTramo> rectangulos) {
  var mejor = 0;

  double area(RectanguloTramo r) => (r.fin - r.inicio) * r.ancho;

  for (var i = 1; i < rectangulos.length; i++) {
    if (area(rectangulos[i]) > area(rectangulos[mejor])) mejor = i;
  }

  return mejor;
}
