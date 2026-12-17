import 'package:app_mutxamel_cf/features/coordinacion/utils/codigo_equipo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('código corto de cada categoría, con su letra', () {
    const casos = {
      'Prebenjamín A': 'PreB-A',
      'Benjamín A': 'B-A',
      'Alevín C': 'A-C',
      'Infantil B': 'I-B',
      'Cadete A': 'C-A',
      'Juvenil "B"': 'J-B',
      'Filial': 'Filial',
      'Primer Equipo': '1er Equipo',
      'Veteranos': 'Vet',
      'Escuelita': 'Esc',
      'Escuelita A': 'Esc-A',
      'Prebenjamín': 'PreB',
      'Femenino A': 'Feme-A',
    };

    casos.forEach((nombre, codigo) {
      expect(codigoEquipo(nombre), codigo, reason: nombre);
    });
  });

  test(
    'sin distinguir mayúsculas ni tildes y Prebenjamín antes que Benjamín',
    () {
      expect(codigoEquipo('PREBENJAMIN b'), 'PreB-B');
      expect(codigoEquipo('benjamin c'), 'B-C');
      expect(codigoEquipo('Prebenjamín A'), isNot('B-A'));
    },
  );
}
