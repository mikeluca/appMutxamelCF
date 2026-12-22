import 'dart:io';
import 'dart:ui' as ui;

import 'package:app_mutxamel_cf/core/version/control_version.dart';
import 'package:app_mutxamel_cf/features/splash/splash_page.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:app_mutxamel_cf/routing/app_routes.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Genera las capturas del splash completo (escudo, texto, saludo, patrocinadores y adornos) de `docs/temas_capturas/`.
///
/// No forma parte de la batería normal: solo se ejecuta con la variable de entorno `CAPTURAR_TEMAS=1`:
///
/// ```
/// CAPTURAR_TEMAS=1 flutter test test/features/splash/capturas_temas_test.dart
/// ```
///
/// Los siete temas en 360 × 780 y los cinco que cambian también en 320 × 568 y 800 × 1280. Las imágenes de los assets se
/// cargan antes de capturar (`precacheImage` dentro de `runAsync`), o saldrían vacías.
const _ruta = 'docs/temas_capturas';

const _padding = EdgeInsets.only(top: 24);

Future<void> _fuentes() async {
  final raiz = Platform.environment['FLUTTER_ROOT'] ?? '';
  final carpeta = '$raiz/bin/cache/artifacts/material_fonts';

  if (!Directory(carpeta).existsSync()) return;

  final cargador = FontLoader('Roboto');

  for (final f in ['regular', 'medium', 'bold']) {
    final fichero = File('$carpeta/roboto-$f.ttf');

    if (fichero.existsSync()) {
      cargador.addFont(
        Future.value(ByteData.sublistView(fichero.readAsBytesSync())),
      );
    }
  }

  await cargador.load();
}

Future<void> _capturar(
  WidgetTester tester,
  TemaArranque tema,
  Size pantalla,
) async {
  tester.view.physicalSize = pantalla;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  ControlVersion.reiniciar();
  ControlVersion.temaForzadoDefinido = '';
  ControlVersion.esDepuracion = () => true;

  final clave = GlobalKey();

  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(size: pantalla, viewPadding: _padding),
      child: RepaintBoundary(
        key: clave,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(fontFamily: 'Roboto'),
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routes: {AppRoutes.public: (_) => const SizedBox()},
          home: SplashPage(
            duracion: const Duration(minutes: 1),
            inicializarNotificaciones: () async {},
            comprobarVersion: () async => null,
            sincronizarIdioma: () async {},
            obtenerTema: () async => tema,
            ahora: () => DateTime(2026, 12, 25),
          ),
        ),
      ),
    ),
  );

  // Las imágenes de los assets, decodificadas antes de capturar.
  await tester.runAsync(() async {
    final contexto = tester.element(find.byType(SplashPage));

    for (final a in [
      'assets/images/splash_escudo.png',
      'assets/images/splash_patrocinadores.png',
      'assets/images/senyera.png',
    ]) {
      await precacheImage(AssetImage(a), contexto);
    }

    await Future<void>.delayed(const Duration(milliseconds: 300));
  });

  // Llega el tema, entra el fundido y avanza la animación hasta un momento representativo.
  await tester.pump();
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }

  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 200)),
  );
  await tester.pump();

  final limite = tester.renderObject<RenderRepaintBoundary>(find.byKey(clave));
  final imagen = await tester.runAsync(() => limite.toImage());
  final bytes = await tester.runAsync(
    () => imagen!.toByteData(format: ui.ImageByteFormat.png),
  );

  final nombre =
      '$_ruta/${tema.valor.toLowerCase()}_${pantalla.width.toInt()}x${pantalla.height.toInt()}.png';

  File(nombre)
    ..createSync(recursive: true)
    ..writeAsBytesSync(bytes!.buffer.asUint8List());

  await tester.pumpWidget(const SizedBox());
}

void main() {
  final activo = Platform.environment['CAPTURAR_TEMAS'] == '1';

  setUpAll(() async {
    if (activo) await _fuentes();
  });

  const cambian = [
    TemaArranque.navidad,
    TemaArranque.reyes,
    TemaArranque.verano,
    TemaArranque.morosCristianos,
    TemaArranque.diaComunitat,
  ];

  for (final tema in TemaArranque.conAdornos) {
    final tamanos = [
      const Size(360, 780),
      if (cambian.contains(tema)) ...const [Size(320, 568), Size(800, 1280)],
    ];

    for (final tamano in tamanos) {
      testWidgets(
        'captura ${tema.valor} ${tamano.width.toInt()}x${tamano.height.toInt()}',
        (tester) => _capturar(tester, tema, tamano),
        skip: !activo,
      );
    }
  }
}
