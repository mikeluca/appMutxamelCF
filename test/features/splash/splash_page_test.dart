import 'package:app_mutxamel_cf/core/version/control_version.dart';
import 'package:app_mutxamel_cf/features/splash/splash_page.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:app_mutxamel_cf/routing/app_routes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _frase = 'La app oficial del club';

Future<void> _pintar(
  WidgetTester tester, {
  Duration carga = const Duration(milliseconds: 200),
  bool sinAnimaciones = false,
  Size pantalla = const Size(390, 844),
}) async {
  tester.view.physicalSize = pantalla;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(size: pantalla, disableAnimations: sinAnimaciones),
      child: MaterialApp(
        locale: const Locale('es'),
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
        ),
      ),
    ),
  );
}

String _escrito(WidgetTester tester) =>
    tester.widget<Text>(find.byKey(const Key('splash_tagline_escrito'))).data!;

Future<void> _avanzar(WidgetTester tester, int ms) =>
    tester.pump(Duration(milliseconds: ms));

double _escala(WidgetTester tester) => tester
    .widget<Transform>(
      find.ancestor(
        of: find.byKey(const Key('splash_escudo')),
        matching: find.byType(Transform),
      ),
    )
    .transform
    .getMaxScaleOnAxis();

void main() {
  setUp(() => ControlVersion.reiniciar());

  testWidgets('el escudo en el centro exacto y los patrocinadores con la '
      'imagen nueva, abajo y centrados', (tester) async {
    await _pintar(tester);
    await tester.pump();

    final escudo = tester.getRect(find.byKey(const Key('splash_escudo')));
    expect(escudo.size, const Size(180, 220));
    expect(escudo.center, const Offset(390 / 2, 844 / 2));

    final patro = find.byKey(const Key('splash_patrocinadores'));
    final r = tester.getRect(patro);
    expect(r.size, const Size(328, 65));
    expect(r.center.dx, 390 / 2);
    expect(r.bottom, 844 - 24);
    expect(
      ((tester.widget<Image>(patro).image) as AssetImage).assetName,
      'assets/images/splash_patrocinadores.png',
    );

    // El texto, justo debajo del escudo (8 pt).
    expect(
      tester.getTopLeft(find.byKey(const Key('splash_tagline'))).dy,
      escudo.bottom + 8,
    );

    await tester.pumpAndSettle(const Duration(seconds: 4));
  });

  testWidgets('en pantallas estrechas los patrocinadores se reducen', (
    tester,
  ) async {
    await _pintar(tester, pantalla: const Size(320, 640));
    await tester.pump();
    final r = tester.getRect(find.byKey(const Key('splash_patrocinadores')));
    expect(r.width, lessThanOrEqualTo(320 - 32));
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });

  testWidgets('el texto se escribe letra a letra y acaba entero sin cursor', (
    tester,
  ) async {
    await _pintar(tester);
    await tester.pump();
    expect(_escrito(tester), '|');

    await _avanzar(tester, 400);
    final mitad = _escrito(tester);
    expect(mitad, isNot(contains(_frase)));
    expect(mitad.length, inInclusiveRange(10, 14)); // 11 letras + cursor
    expect(mitad, endsWith('|'));
    expect(_frase, startsWith(mitad.replaceAll('|', '')));

    await _avanzar(tester, 1000);
    expect(_escrito(tester), _frase);
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });

  testWidgets('el ancho del texto no cambia mientras se escribe', (
    tester,
  ) async {
    await _pintar(tester);
    await tester.pump();
    final ancho = tester.getSize(find.byKey(const Key('splash_tagline'))).width;
    for (var i = 0; i < 12; i++) {
      await _avanzar(tester, 100);
      expect(
        tester.getSize(find.byKey(const Key('splash_tagline'))).width,
        ancho,
      );
    }
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });

  testWidgets(
    'el lector de pantalla lee la frase completa desde el principio',
    (tester) async {
      final handle = tester.ensureSemantics();
      await _pintar(tester);
      await tester.pump();
      expect(find.bySemanticsLabel(_frase), findsOneWidget);
      handle.dispose();
      await tester.pumpAndSettle(const Duration(seconds: 4));
    },
  );

  testWidgets('si la carga termina antes que la animación, no navega hasta '
      'que acaba la animación', (tester) async {
    await _pintar(tester, carga: const Duration(milliseconds: 100));
    await tester.pump();
    await _avanzar(tester, 600);
    expect(find.text('PORTADA'), findsNothing);
    await _avanzar(tester, 600); // 1,2 s
    expect(find.text('PORTADA'), findsNothing);
    await _avanzar(tester, 150); // 1,35 s
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(find.text('PORTADA'), findsOneWidget);
  });

  testWidgets('si la carga tarda más, navega al terminar la carga', (
    tester,
  ) async {
    await _pintar(tester, carga: const Duration(seconds: 3));
    await tester.pump();
    await _avanzar(tester, 2900);
    expect(find.text('PORTADA'), findsNothing);
    await _avanzar(tester, 200);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(find.text('PORTADA'), findsOneWidget);
  });

  testWidgets('con "reducir movimiento": texto entero, indicador visible y '
      'sin espera mínima', (tester) async {
    await _pintar(
      tester,
      sinAnimaciones: true,
      carga: const Duration(milliseconds: 100),
    );
    await tester.pump();
    expect(_escrito(tester), _frase);
    expect(_escala(tester), 1.0);
    expect(tester.widget<Opacity>(find.byType(Opacity).first).opacity, 1.0);

    await _avanzar(tester, 150);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(find.text('PORTADA'), findsOneWidget);
  });

  testWidgets('el latido crece un 4 % tras escribir y vuelve a 1,0', (
    tester,
  ) async {
    await _pintar(tester);
    await tester.pump();
    await _avanzar(tester, 700);
    expect(_escala(tester), 1.0);

    await _avanzar(tester, 350); // 1,05 s: mitad del latido
    expect(_escala(tester), closeTo(1.04, 0.001));
    final centro = tester
        .getRect(find.byKey(const Key('splash_escudo')))
        .center;
    expect(centro, offsetMoreOrLessEquals(const Offset(390 / 2, 844 / 2)));

    await _avanzar(tester, 400); // 1,45 s
    expect(_escala(tester), 1.0);
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });
}
