import 'package:app_mutxamel_cf/features/coordinacion/utils/tramos_bloques.dart';
import 'package:flutter_test/flutter_test.dart';

int m(String hhmm) {
  final p = hhmm.split(':');

  return int.parse(p[0]) * 60 + int.parse(p[1]);
}

BloqueEntrada b(int id, String i, String f, {bool entero = false}) =>
    BloqueEntrada(id: id, inicio: m(i), fin: m(f), todoAncho: entero);

void esperar(RectanguloTramo r, String i, String f, double izq, double ancho) {
  expect(r.inicio, m(i));
  expect(r.fin, m(f));
  expect(r.izquierda, closeTo(izq, 1e-9));
  expect(r.ancho, closeTo(ancho, 1e-9));
}

void main() {
  test('lunes M2: ancho libre por tramos', () {
    // Orden fijo: hora de inicio y orden del club
    final r2 = tramosDeBloques([
      b(1, '17:30', '19:00'),
      b(2, '17:30', '19:00'),
      b(3, '17:30', '19:00'),
      b(4, '19:00', '20:30'),
      b(5, '19:00', '20:30'),
      b(6, '20:00', '21:30'),
      b(7, '21:30', '23:00'),
    ]);

    esperar(r2[1]!.single, '17:30', '19:00', 0, 1 / 3);
    esperar(r2[2]!.single, '17:30', '19:00', 1 / 3, 1 / 3);
    esperar(r2[3]!.single, '17:30', '19:00', 2 / 3, 1 / 3);

    // Infantil B: mitad y luego tercio, alineado a la izquierda
    expect(r2[4], hasLength(2));
    esperar(r2[4]![0], '19:00', '20:00', 0, 1 / 2);
    esperar(r2[4]![1], '20:00', '20:30', 0, 1 / 3);

    // Juvenil A: mitad y luego tercio
    expect(r2[5], hasLength(2));
    esperar(r2[5]![0], '19:00', '20:00', 1 / 2, 1 / 2);
    esperar(r2[5]![1], '20:00', '20:30', 1 / 3, 1 / 3);

    // Primer Equipo: tercio a la derecha y luego todo el ancho
    expect(r2[6], hasLength(2));
    esperar(r2[6]![0], '20:00', '20:30', 2 / 3, 1 / 3);
    esperar(r2[6]![1], '20:30', '21:30', 0, 1);

    // Juvenil B: todo el ancho
    esperar(r2[7]!.single, '21:30', '23:00', 0, 1);
  });

  test('M1: dos a la mitad y uno solo a todo el ancho', () {
    final r = tramosDeBloques([
      b(1, '17:00', '18:00'), // Prebenjamín A
      b(2, '17:00', '18:00'), // Prebenjamín B
      b(3, '18:00', '19:00'), // Alevín B
      b(4, '18:00', '19:00'), // Alevín C
      b(5, '19:00', '20:00'), // Cadete B
      b(6, '20:00', '21:00'), // Filial
    ]);

    esperar(r[1]!.single, '17:00', '18:00', 0, 0.5);
    esperar(r[2]!.single, '17:00', '18:00', 0.5, 0.5);
    esperar(r[3]!.single, '18:00', '19:00', 0, 0.5);
    esperar(r[4]!.single, '18:00', '19:00', 0.5, 0.5);
    esperar(r[5]!.single, '19:00', '20:00', 0, 1);
    esperar(r[6]!.single, '20:00', '21:00', 0, 1);
  });

  test('dos horarios que se tocan no coinciden: los dos a todo el ancho', () {
    final r = tramosDeBloques([b(1, '17:00', '18:30'), b(2, '18:30', '20:00')]);

    esperar(r[1]!.single, '17:00', '18:30', 0, 1);
    esperar(r[2]!.single, '18:30', '20:00', 0, 1);
  });

  test('Campo entero cuenta en la mitad pero siempre va a todo el ancho', () {
    // En Mitad 1: Campo entero 17:00-18:30 (id 1) y otro 17:30-19:00 (id 2)
    final r = tramosDeBloques([
      b(1, '17:00', '18:30', entero: true),
      b(2, '17:30', '19:00'),
    ]);

    expect(r[1], hasLength(1));
    esperar(r[1]!.single, '17:00', '18:30', 0, 1);
    // El otro se reparte como los demás: mitad mientras coincide, luego todo el ancho
    expect(r[2], hasLength(2));
    esperar(r[2]![0], '17:30', '18:30', 0.5, 0.5);
    esperar(r[2]![1], '18:30', '19:00', 0, 1);
  });

  test('indiceRectanguloMayor elige el de más área', () {
    final r = tramosDeBloques([
      b(1, '19:00', '22:00'),
      b(2, '19:00', '20:00'),
      b(3, '19:00', '20:00'),
    ]);

    expect(indiceRectanguloMayor(r[1]!), 1);
  });
}
