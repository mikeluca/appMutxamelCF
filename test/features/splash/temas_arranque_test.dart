import 'dart:async';

import 'package:app_mutxamel_cf/core/version/control_version.dart';
import 'package:app_mutxamel_cf/features/splash/splash_page.dart';
import 'package:app_mutxamel_cf/features/splash/temas/tema_arranque_capa.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:app_mutxamel_cf/routing/app_routes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _claveDe = {
  TemaArranque.navidad: 'tema_navidad',
  TemaArranque.anoNuevo: 'tema_ano_nuevo',
  TemaArranque.reyes: 'tema_reyes',
  TemaArranque.verano: 'tema_verano',
  TemaArranque.diaComunitat: 'tema_dia_comunitat',
  TemaArranque.morosCristianos: 'tema_moros_cristians',
  TemaArranque.cancerMama: 'tema_cancer_mama',
};

const _saludosEs = {
  TemaArranque.navidad: '¡Feliz Navidad!',
  TemaArranque.anoNuevo: '¡Feliz 2027!',
  TemaArranque.reyes: '¡Felices Reyes!',
  TemaArranque.verano: '¡Feliz verano!',
  TemaArranque.diaComunitat: "¡Feliz 9 d'Octubre!",
  TemaArranque.morosCristianos: '¡Felices Fiestas de Moros y Cristianos!',
  TemaArranque.cancerMama: 'Juntos contra el cáncer de mama',
};

const _saludosCa = {
  TemaArranque.navidad: 'Bon Nadal!',
  TemaArranque.anoNuevo: 'Bon 2027!',
  TemaArranque.reyes: 'Bon dia de Reis!',
  TemaArranque.verano: 'Bon estiu!',
  TemaArranque.diaComunitat: "Bon 9 d'Octubre!",
  TemaArranque.morosCristianos: 'Bones Festes de Moros i Cristians!',
  TemaArranque.cancerMama: 'Junts contra el càncer de mama',
};

const _saludosEn = {
  TemaArranque.navidad: 'Merry Christmas!',
  TemaArranque.anoNuevo: 'Happy 2027!',
  TemaArranque.reyes: "Happy Three Kings' Day!",
  TemaArranque.verano: 'Happy summer!',
  TemaArranque.diaComunitat: 'Happy Valencian Community Day!',
  TemaArranque.morosCristianos: 'Happy Moors and Christians Festival!',
  TemaArranque.cancerMama: 'Together against breast cancer',
};

Future<void> _pintar(
  WidgetTester tester, {
  Future<TemaArranque> Function()? tema,
  bool sinAnimaciones = false,
  Size pantalla = const Size(390, 844),
  String idioma = 'es',
  DateTime? hoy,
  Duration carga = const Duration(seconds: 3),
}) async {
  tester.view.physicalSize = pantalla;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(size: pantalla, disableAnimations: sinAnimaciones),
      child: MaterialApp(
        locale: Locale(idioma),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routes: {
          AppRoutes.public: (_) => const Scaffold(body: Text('PORTADA')),
        },
        home: SplashPage(
          duracion: carga,
          inicializarNotificaciones: () async {},
          comprobarVersion: () async => null,
          sincronizarIdioma: () async {},
          obtenerTema: tema,
          ahora: hoy == null ? null : () => hoy,
        ),
      ),
    ),
  );
}

Rect _escudo(WidgetTester tester) =>
    tester.getRect(find.byKey(const Key('splash_escudo')));

Future<void> _terminar(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 5));
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  setUp(() {
    ControlVersion.reiniciar();
    ControlVersion.temaForzadoDefinido = '';
    ControlVersion.esDepuracion = () => true;
  });

  testWidgets('sin tema no aparece la capa ni el saludo', (tester) async {
    await _pintar(tester, tema: () async => TemaArranque.ninguno);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byKey(const Key('tema_arranque_capa')), findsNothing);
    expect(find.byKey(const Key('tema_arranque_saludo')), findsNothing);

    await _terminar(tester);
  });

  for (final tema in TemaArranque.conAdornos) {
    testWidgets('con ${tema.valor} sale su capa y su saludo en es, ca y en', (
      tester,
    ) async {
      for (final (idioma, saludos) in [
        ('es', _saludosEs),
        ('ca', _saludosCa),
        ('en', _saludosEn),
      ]) {
        await _pintar(
          tester,
          tema: () async => tema,
          idioma: idioma,
          hoy: DateTime(2026, 12, 25),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        expect(find.byKey(const Key('tema_arranque_capa')), findsOneWidget);
        expect(find.byKey(Key(_claveDe[tema]!)), findsOneWidget);

        // Solo esa capa, no otra.
        for (final otra in _claveDe.entries.where((e) => e.key != tema)) {
          expect(find.byKey(Key(otra.value)), findsNothing);
        }

        expect(
          tester
              .widget<Text>(find.byKey(const Key('tema_arranque_saludo')))
              .data,
          saludos[tema],
          reason: '$idioma ${tema.valor}',
        );

        await _terminar(tester);
        await tester.pumpWidget(const SizedBox());
      }
    });
  }

  test(
    'el año de Año Nuevo: el siguiente en diciembre y el de hoy en enero',
    () {
      expect(anioQueEmpieza(DateTime(2026, 12, 31)), 2027);
      expect(anioQueEmpieza(DateTime(2026, 12, 1)), 2027);
      expect(anioQueEmpieza(DateTime(2027, 1, 1)), 2027);
      expect(anioQueEmpieza(DateTime(2027, 1, 15)), 2027);
    },
  );

  testWidgets('el saludo de Año Nuevo lleva el año según el mes', (
    tester,
  ) async {
    await _pintar(
      tester,
      tema: () async => TemaArranque.anoNuevo,
      hoy: DateTime(2027, 1, 2),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(
      tester.widget<Text>(find.byKey(const Key('tema_arranque_saludo'))).data,
      '¡Feliz 2027!',
    );

    await _terminar(tester);
  });

  testWidgets('el escudo sigue en el mismo sitio y con el mismo tamaño que '
      'sin tema, con cada tema', (tester) async {
    await _pintar(tester, tema: () async => TemaArranque.ninguno);
    await tester.pump();
    final sin = _escudo(tester);
    final patrocinadores = tester.getRect(
      find.byKey(const Key('splash_patrocinadores')),
    );
    final tagline = tester.getRect(find.byKey(const Key('splash_tagline')));
    await _terminar(tester);
    await tester.pumpWidget(const SizedBox());

    for (final tema in TemaArranque.conAdornos) {
      await _pintar(tester, tema: () async => tema);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(_escudo(tester), sin, reason: tema.valor);
      expect(
        tester.getRect(find.byKey(const Key('splash_patrocinadores'))),
        patrocinadores,
      );
      expect(tester.getRect(find.byKey(const Key('splash_tagline'))), tagline);

      await _terminar(tester);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('el gorro solo sale en Navidad y va dentro del Transform.scale '
      'del escudo', (tester) async {
    for (final tema in TemaArranque.conAdornos) {
      await _pintar(tester, tema: () async => tema);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final gorro = find.byKey(const Key('tema_navidad_gorro'));

      if (tema == TemaArranque.navidad) {
        expect(gorro, findsOneWidget);

        // El mismo Transform.scale que lleva el escudo: late con él.
        final transformEscudo = find
            .ancestor(
              of: find.byKey(const Key('splash_escudo')),
              matching: find.byType(Transform),
            )
            .first;
        expect(
          find.descendant(of: transformEscudo, matching: gorro),
          findsOneWidget,
        );

        // En coordenadas del escudo (180 × 220) y sin recortar lo que se sale por arriba.
        final pila = tester.widget<Stack>(
          find
              .ancestor(
                of: find.byKey(const Key('splash_escudo')),
                matching: find.byType(Stack),
              )
              .first,
        );
        expect(pila.clipBehavior, Clip.none);
        expect(tester.getSize(gorro), const Size(180, 220));
        expect(
          tester.getTopLeft(gorro),
          tester.getTopLeft(find.byKey(const Key('splash_escudo'))),
        );
      } else {
        expect(gorro, findsNothing, reason: tema.valor);
      }

      await _terminar(tester);
      await tester.pumpWidget(const SizedBox());
    }

    // Sin tema, tampoco.
    await _pintar(tester, tema: () async => TemaArranque.ninguno);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byKey(const Key('tema_navidad_gorro')), findsNothing);
    await _terminar(tester);
  });

  testWidgets('el gorro entra con el fundido de 400 ms', (tester) async {
    await _pintar(tester, tema: () async => TemaArranque.navidad);
    await tester.pump();
    await tester.pump();

    double opacidad() => tester
        .widget<Opacity>(
          find
              .descendant(
                of: find.byKey(const Key('tema_gorro_aparece')),
                matching: find.byType(Opacity),
              )
              .first,
        )
        .opacity;

    expect(opacidad(), lessThan(0.2));
    await tester.pump(const Duration(milliseconds: 450));
    expect(opacidad(), 1.0);

    await _terminar(tester);
  });

  testWidgets('PASCUA y HOGUERAS (retirados) no pintan nada, como cualquier '
      'valor desconocido', (tester) async {
    for (final valor in ['PASCUA', 'HOGUERAS', 'NOEXISTE']) {
      ControlVersion.temaForzadoDefinido = valor;

      await _pintar(tester);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(
        find.byKey(const Key('tema_arranque_capa')),
        findsNothing,
        reason: valor,
      );

      await _terminar(tester);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('el 9 d\'Octubre carga la Senyera y la pinta sin excepciones', (
    tester,
  ) async {
    await _pintar(tester, tema: () async => TemaArranque.diaComunitat);
    await tester.pump();

    // La imagen se decodifica fuera del reloj falso de los tests.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 400));
    }

    expect(find.byKey(const Key('tema_dia_comunitat')), findsOneWidget);
    expect(tester.takeException(), isNull);

    await _terminar(tester);
  });

  testWidgets('los adornos entran con un fundido de 400 ms', (tester) async {
    await _pintar(tester, tema: () async => TemaArranque.navidad);
    await tester.pump(); // llega el tema
    await tester.pump(); // primer fotograma de la capa

    double opacidad() => tester
        .widget<Opacity>(
          find
              .descendant(
                of: find.byKey(const Key('tema_arranque_aparece')),
                matching: find.byType(Opacity),
              )
              .first,
        )
        .opacity;

    expect(opacidad(), lessThan(0.2));

    await tester.pump(const Duration(milliseconds: 200));
    expect(opacidad(), inExclusiveRange(0.2, 1.0));

    await tester.pump(const Duration(milliseconds: 250));
    expect(opacidad(), 1.0);

    await _terminar(tester);
  });

  testWidgets('si la respuesta llega cuando el splash ya se va, no se pinta '
      'nada', (tester) async {
    final tardia = Completer<TemaArranque>();

    await _pintar(
      tester,
      tema: () => tardia.future,
      carga: const Duration(milliseconds: 100),
    );
    await tester.pump();
    await tester.pump(
      const Duration(seconds: 2),
    ); // la animación (1,3 s) acaba y navega
    await tester.pump(const Duration(milliseconds: 100));

    tardia.complete(TemaArranque.navidad);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byKey(const Key('tema_arranque_capa')), findsNothing);
    expect(find.text('PORTADA'), findsOneWidget);
  });

  testWidgets('sin red (la consulta falla) no se pinta nada', (tester) async {
    await _pintar(tester, tema: () => throw Exception('sin red'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byKey(const Key('tema_arranque_capa')), findsNothing);

    await _terminar(tester);
  });

  testWidgets('el forzado con --dart-define sale sin servidor', (tester) async {
    ControlVersion.temaForzadoDefinido = 'VERANO';

    await _pintar(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byKey(const Key('tema_verano')), findsOneWidget);

    await _terminar(tester);
  });

  testWidgets('en release el forzado se ignora', (tester) async {
    ControlVersion.temaForzadoDefinido = 'VERANO';
    ControlVersion.esDepuracion = () => false;

    await _pintar(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byKey(const Key('tema_arranque_capa')), findsNothing);

    await _terminar(tester);
  });

  testWidgets('con "reducir movimiento" los adornos salen quietos y '
      'pumpAndSettle termina', (tester) async {
    for (final tema in TemaArranque.conAdornos) {
      await _pintar(
        tester,
        tema: () async => tema,
        sinAnimaciones: true,
        carga: const Duration(milliseconds: 100),
      );
      await tester.pump();
      await tester.pump();

      // Ya visible del todo, sin fundido.
      expect(find.byKey(Key(_claveDe[tema]!)), findsOneWidget);
      expect(
        tester
            .widget<Opacity>(
              find
                  .descendant(
                    of: find.byKey(const Key('tema_arranque_aparece')),
                    matching: find.byType(Opacity),
                  )
                  .first,
            )
            .opacity,
        1.0,
      );

      // No hay ningún ticker de los adornos en marcha: la pantalla se queda en calma.
      await tester.pumpAndSettle(const Duration(milliseconds: 200));
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('el saludo largo cabe en un móvil pequeño reduciendo la letra', (
    tester,
  ) async {
    await _pintar(
      tester,
      tema: () async => TemaArranque.morosCristianos,
      pantalla: const Size(320, 568),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final saludo = tester.getRect(
      find.byKey(const Key('tema_arranque_saludo')),
    );

    expect(saludo.left, greaterThanOrEqualTo(0));
    expect(saludo.right, lessThanOrEqualTo(320));
    expect(tester.takeException(), isNull);

    await _terminar(tester);
  });

  group('cada capa pinta sin excepciones', () {
    for (final tamano in const [
      Size(360, 780),
      Size(320, 568),
      Size(800, 1280),
    ]) {
      for (final tema in TemaArranque.conAdornos) {
        for (final quieto in [false, true]) {
          testWidgets(
            '${tema.valor} ${tamano.width.toInt()}x${tamano.height.toInt()}'
            '${quieto ? ' (quieto)' : ''}',
            (tester) async {
              tester.view.physicalSize = tamano;
              tester.view.devicePixelRatio = 1;
              addTearDown(tester.view.resetPhysicalSize);
              addTearDown(tester.view.resetDevicePixelRatio);

              await tester.pumpWidget(
                MediaQuery(
                  data: MediaQueryData(size: tamano, disableAnimations: quieto),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: SizedBox.expand(
                      child: TemaArranqueCapa(
                        tema: tema,
                        hoy: DateTime(2026, 12, 31),
                      ),
                    ),
                  ),
                ),
              );

              // Varios instantes del bucle: las partículas, las ondas y los fuegos artificiales.
              for (var i = 0; i < 8; i++) {
                await tester.pump(const Duration(milliseconds: 2500));
              }

              expect(tester.takeException(), isNull);
              expect(find.byKey(Key(_claveDe[tema]!)), findsOneWidget);
            },
          );
        }
      }
    }
  });

  testWidgets('la capa libera su controlador al irse (sin tickers vivos)', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(size: Size(390, 844)),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: TemaArranqueCapa(tema: TemaArranque.navidad),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());

    // Si quedara un ticker activo, el test fallaría al terminar.
  });
}
