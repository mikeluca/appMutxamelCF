import 'package:app_mutxamel_cf/core/version/control_version.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _json([Object? tema = _sinClave]) => {
  'minimaAndroid': '1.0.18',
  'minimaIos': '1.0.18',
  'recomendadaAndroid': '1.0.18',
  'recomendadaIos': '1.0.18',
  'urlAndroid': 'a',
  'urlIos': 'b',
  if (tema != _sinClave) 'temaArranque': tema,
};

const Object _sinClave = Object();

void main() {
  setUp(() {
    ControlVersion.reiniciar();
    ControlVersion.temaForzadoDefinido = '';
    ControlVersion.esDepuracion = () => true;
  });

  group('VersionRemota lee temaArranque', () {
    test('los siete valores', () {
      const esperados = {
        'NAVIDAD': TemaArranque.navidad,
        'ANO_NUEVO': TemaArranque.anoNuevo,
        'REYES': TemaArranque.reyes,
        'VERANO': TemaArranque.verano,
        'DIA_COMUNITAT': TemaArranque.diaComunitat,
        'MOROS_CRISTIANS': TemaArranque.morosCristianos,
        'CANCER_MAMA': TemaArranque.cancerMama,
      };

      for (final e in esperados.entries) {
        expect(
          VersionRemota.fromJson(_json(e.key)).temaArranque,
          e.value,
          reason: e.key,
        );
      }

      expect(TemaArranque.conAdornos, hasLength(7));
    });

    test('el enum tiene siete temas más ninguno y PASCUA y HOGUERAS dan '
        'ninguno', () {
      expect(TemaArranque.values, hasLength(8));
      expect(TemaArranque.values.last, TemaArranque.ninguno);

      for (final retirado in ['PASCUA', 'HOGUERAS', 'pascua', ' Hogueras ']) {
        expect(
          VersionRemota.fromJson(_json(retirado)).temaArranque,
          TemaArranque.ninguno,
          reason: retirado,
        );
        expect(TemaArranque.desdeServidor(retirado), TemaArranque.ninguno);
      }
    });

    test('un valor desconocido, null o la clave ausente dan ninguno', () {
      expect(
        VersionRemota.fromJson(_json('SAN_VALENTIN')).temaArranque,
        TemaArranque.ninguno,
      );
      expect(
        VersionRemota.fromJson(_json('')).temaArranque,
        TemaArranque.ninguno,
      );
      expect(
        VersionRemota.fromJson(_json(null)).temaArranque,
        TemaArranque.ninguno,
      );
      expect(
        VersionRemota.fromJson(_json(42)).temaArranque,
        TemaArranque.ninguno,
      );
      expect(
        VersionRemota.fromJson(_json()).temaArranque,
        TemaArranque.ninguno,
      );
    });
  });

  group('el tema que toca pintar', () {
    test(
      'sale de la última consulta que salió bien, solo en memoria',
      () async {
        ControlVersion.obtenerInstalada = () async => '1.0.19';
        ControlVersion.esIos = () => false;
        ControlVersion.obtenerRemota = () async =>
            VersionRemota.fromJson(_json('NAVIDAD'));

        expect(ControlVersion.temaArranque, TemaArranque.ninguno);

        await ControlVersion.comprobar();

        expect(ControlVersion.temaArranque, TemaArranque.navidad);
        expect(ControlVersion.temaEfectivo, TemaArranque.navidad);

        ControlVersion.reiniciar();

        expect(ControlVersion.temaArranque, TemaArranque.ninguno);
      },
    );

    test('el forzado con --dart-define gana en debug y profile', () async {
      ControlVersion.temaForzadoDefinido = 'VERANO';
      ControlVersion.obtenerInstalada = () async => '1.0.19';
      ControlVersion.esIos = () => false;
      ControlVersion.obtenerRemota = () async =>
          VersionRemota.fromJson(_json('NAVIDAD'));

      await ControlVersion.comprobar();

      expect(ControlVersion.temaForzado, TemaArranque.verano);
      expect(ControlVersion.temaEfectivo, TemaArranque.verano);
    });

    test('en release se ignora y manda el servidor', () async {
      ControlVersion.temaForzadoDefinido = 'VERANO';
      ControlVersion.esDepuracion = () => false;
      ControlVersion.obtenerInstalada = () async => '1.0.19';
      ControlVersion.esIos = () => false;
      ControlVersion.obtenerRemota = () async =>
          VersionRemota.fromJson(_json('NAVIDAD'));

      await ControlVersion.comprobar();

      expect(ControlVersion.temaForzado, TemaArranque.ninguno);
      expect(ControlVersion.temaEfectivo, TemaArranque.navidad);
    });

    test('un valor forzado que no es un tema no hace nada', () {
      ControlVersion.temaForzadoDefinido = 'NOEXISTE';

      expect(ControlVersion.temaForzado, TemaArranque.ninguno);
    });
  });
}
