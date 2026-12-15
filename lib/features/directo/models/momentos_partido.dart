import '../../ficha_partido/models/ficha_partido_model.dart';
import '../../ficha_partido/models/reloj_directo.dart';

/// Un gol del partido colocado en la barra de momentos.
class Momento {
  /// Posición del hecho en la lista de eventos de la ficha.
  final int indice;
  final EventoFicha evento;

  /// Dónde cae en la barra, de 0 (inicio del partido) a 1 (final de la segunda parte).
  final double fraccion;

  /// true en el carril de arriba (el equipo local) y false en el de abajo (el visitante).
  final bool arriba;

  const Momento({
    required this.indice,
    required this.evento,
    required this.fraccion,
    required this.arriba,
  });
}

/// Coloca los goles de la ficha (los de [eventos], con lo último primero) en una línea de 0 a 2·[minutosParte].
///
/// * Solo goles: las tarjetas y los cambios se quedan en la lista de eventos, no en la barra.
/// * Arriba los del equipo local, abajo los del visitante: los goles del Mutxamel van con el Mutxamel y el gol del
///   rival con el rival (un gol en propia puerta ya llega como gol del equipo al que favorece).
/// * Los minutos de añadido se colocan al final de su parte (nunca se salen de ella): la primera parte acaba en
///   `minutosParte` y la segunda en `2·minutosParte`. La parte de cada hecho sale del separador DESCANSO (lo que
///   hay antes es primera parte); sin separador, del reloj y, si no, de si el minuto pasa de `minutosParte`.
/// * Los separadores y los hechos sin minuto no se colocan.
List<Momento> colocarMomentos(
  List<EventoFicha> eventos, {
  required int minutosParte,
  required bool mutxamelEsLocal,
  FaseReloj? fase,
}) {
  final duracion = minutosParte <= 0 ? 45 : minutosParte;
  final total = duracion * 2;

  final hayDescanso = eventos.any((e) => e.tipo == EventoFicha.descanso);

  final colocados = <Momento>[];

  // Del más antiguo al más reciente: lo anterior al DESCANSO es de la primera parte.
  var segunda = false;

  for (var i = eventos.length - 1; i >= 0; i--) {
    final evento = eventos[i];

    if (evento.tipo == EventoFicha.descanso) {
      segunda = true;
      continue;
    }

    if (evento.esSeparador) continue;

    if (evento.tipo != EventoFicha.golFavor &&
        evento.tipo != EventoFicha.golContra) {
      continue;
    }

    final minuto = evento.minuto;

    if (minuto == null || minuto < 0) continue;

    final enSegunda = hayDescanso
        ? segunda
        : (fase == FaseReloj.primeraParte ? false : minuto > duracion);

    final posicion = enSegunda
        ? minuto.clamp(duracion, total)
        : minuto.clamp(0, duracion);

    colocados.add(
      Momento(
        indice: i,
        evento: evento,
        fraccion: posicion / total,
        arriba: evento.esNuestro == mutxamelEsLocal,
      ),
    );
  }

  colocados.sort((a, b) => a.indice.compareTo(b.indice));

  return colocados;
}

/// Dónde se dibuja un icono: su centro horizontal y su fila (0 = la más cercana a la línea).
class PosicionIcono {
  final double x;
  final int fila;

  const PosicionIcono(this.x, this.fila);
}

/// Reparte iconos de [diametro] en filas para que ninguno se monte sobre otro, con el ancho real disponible.
///
/// [ideales] son los centros que les tocan por su minuto (de izquierda a derecha). Los cercanos se ponen uno al lado
/// del otro en la misma fila, desplazados lo justo (cada grupo queda centrado en sus minutos). Si para eso un icono
/// tendría que alejarse más de [maxDesplazamiento] de su minuto, pasa a una segunda fila (la más alejada de la
/// línea). Todos los centros quedan entre [diametro]/2 y [ancho]-[diametro]/2. Devuelve las posiciones en el orden
/// de [ideales].
List<PosicionIcono> repartirIconos(
  List<double> ideales, {
  required double ancho,
  required double diametro,
  double hueco = 3,
  double? maxDesplazamiento,
  int maxFilas = 2,
}) {
  final separacion = diametro + hueco;
  final limite = maxDesplazamiento ?? separacion * 1.6;
  final minimo = diametro / 2;
  final maximo = ancho - diametro / 2;

  final orden = List<int>.generate(ideales.length, (i) => i)
    ..sort((a, b) => ideales[a].compareTo(ideales[b]));

  final filas = List.generate(maxFilas, (_) => <int>[]);

  double desplazamientoMaximo(List<int> fila, List<double> xs) {
    var mayor = 0.0;

    for (var k = 0; k < fila.length; k++) {
      final d = (xs[k] - ideales[fila[k]]).abs();

      if (d > mayor) mayor = d;
    }

    return mayor;
  }

  for (final i in orden) {
    var puesto = false;

    for (var f = 0; f < maxFilas && !puesto; f++) {
      final candidata = [...filas[f], i];
      final xs = _separar(
        candidata.map((k) => ideales[k]).toList(),
        separacion,
        minimo,
        maximo,
      );

      // La última fila acepta lo que venga: es la que queda.
      if (f == maxFilas - 1 || desplazamientoMaximo(candidata, xs) <= limite) {
        filas[f].add(i);
        puesto = true;
      }
    }
  }

  final resultado = List<PosicionIcono>.filled(
    ideales.length,
    const PosicionIcono(0, 0),
  );

  for (var f = 0; f < maxFilas; f++) {
    final xs = _separar(
      filas[f].map((k) => ideales[k]).toList(),
      separacion,
      minimo,
      maximo,
    );

    for (var k = 0; k < filas[f].length; k++) {
      resultado[filas[f][k]] = PosicionIcono(xs[k], f);
    }
  }

  return resultado;
}

/// Separa centros ordenados al menos [separacion] entre sí: los que chocan forman un grupo centrado en sus minutos.
/// Después se mete todo entre [minimo] y [maximo] sin volver a juntarlos.
List<double> _separar(
  List<double> ideales,
  double separacion,
  double minimo,
  double maximo,
) {
  // Cada grupo: índice del primero, cuántos, y el centro de sus ideales.
  final grupos = <({int primero, int n, double suma})>[];

  for (var i = 0; i < ideales.length; i++) {
    grupos.add((primero: i, n: 1, suma: ideales[i]));

    // Mientras choque con el anterior, se funden.
    while (grupos.length > 1) {
      final b = grupos.last;
      final a = grupos[grupos.length - 2];
      final inicioA = a.suma / a.n - (a.n - 1) * separacion / 2;
      final inicioB = b.suma / b.n - (b.n - 1) * separacion / 2;

      if (inicioB - (inicioA + a.n * separacion) >= -1e-9) break;

      grupos
        ..removeLast()
        ..removeLast()
        ..add((primero: a.primero, n: a.n + b.n, suma: a.suma + b.suma));
    }
  }

  final xs = List<double>.filled(ideales.length, 0);

  for (final g in grupos) {
    final inicio = g.suma / g.n - (g.n - 1) * separacion / 2;

    for (var k = 0; k < g.n; k++) {
      xs[g.primero + k] = inicio + k * separacion;
    }
  }

  // Dentro de la barra: primero por la izquierda y luego por la derecha, sin que se pisen.
  if (xs.isNotEmpty) {
    if (xs.first < minimo) xs[0] = minimo;

    for (var i = 1; i < xs.length; i++) {
      if (xs[i] < xs[i - 1] + separacion) xs[i] = xs[i - 1] + separacion;
    }

    if (xs.last > maximo) {
      xs[xs.length - 1] = maximo;

      for (var i = xs.length - 2; i >= 0; i--) {
        if (xs[i] > xs[i + 1] - separacion) xs[i] = xs[i + 1] - separacion;
      }
    }
  }

  return xs;
}
