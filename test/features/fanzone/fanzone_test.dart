import 'package:app_mutxamel_cf/features/fanzone/audio/reproductor_cancion.dart';
import 'package:app_mutxamel_cf/features/fanzone/audio/reproductor_club.dart';
import 'package:app_mutxamel_cf/features/fanzone/models/cancion_club.dart';
import 'package:app_mutxamel_cf/features/fanzone/services/fanzone_service.dart';
import 'package:app_mutxamel_cf/features/fanzone/widgets/tarjeta_cancion_club.dart';
import 'package:app_mutxamel_cf/features/juego/estado_mutxigol.dart';
import 'package:app_mutxamel_cf/features/juego/pages/mutxigol_page.dart';
import 'package:app_mutxamel_cf/features/public/public_shell_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/juego_helpers.dart';

/// Un reproductor que no toca just_audio: apunta lo que se le pide y su estado lo ponen los tests.
class ReproductorFalso implements ReproductorCancion {
  final ValueNotifier<EstadoReproductor> _estado = ValueNotifier(
    const EstadoReproductor(),
  );

  final List<String> llamadas = [];

  /// Cómo queda el estado tras `reproducir`.
  FaseReproduccion alReproducir = FaseReproduccion.reproduciendo;

  @override
  ValueListenable<EstadoReproductor> get estado => _estado;

  void poner(EstadoReproductor e) => _estado.value = e;

  @override
  Future<void> reproducir(Uri audio) async {
    llamadas.add('reproducir:$audio');
    _estado.value = _estado.value.copiar(fase: alReproducir);
  }

  @override
  Future<void> pausar() async {
    llamadas.add('pausar');

    if (_estado.value.suena) {
      _estado.value = _estado.value.copiar(fase: FaseReproduccion.pausado);
    }
  }

  @override
  Future<void> saltarA(Duration posicion) async {
    llamadas.add('saltar:${posicion.inSeconds}');
    _estado.value = _estado.value.copiar(posicion: posicion);
  }

  @override
  Future<void> liberar() async => llamadas.add('liberar');
}

class FanZoneFalso extends FanZoneService {
  FanZoneFalso({this.respuesta, this.error});

  final CancionClub? respuesta;
  final Object? error;
  int peticiones = 0;

  @override
  Future<CancionClub> cancion() async {
    peticiones++;

    if (error != null) throw error!;

    return respuesta!;
  }
}

CancionClub _cancion({
  String? autor = 'Peña Mutxamel',
  String? letra = 'Mutxamel, Mutxamel\nel club de mi pueblo',
  String? spotify = 'https://open.spotify.com/track/abc',
  String? youtube = 'https://www.youtube.com/watch?v=xyz',
}) => CancionClub(
  titulo: 'Himno del Mutxamel',
  autor: autor,
  audioUrl: '/media/cancion-club.mp3?v=3',
  duracionSegundos: 187,
  letra: letra,
  spotifyUrl: spotify,
  youtubeUrl: youtube,
);

void main() {
  late ReproductorFalso reproductor;
  late List<Uri> abiertas;

  setUp(() {
    EstadoMutxigol.reiniciar();
    reproductor = ReproductorFalso();
    ReproductorClub.fabrica = () => reproductor;
    abiertas = [];
  });

  tearDown(() {
    ReproductorClub.reiniciar();
    EstadoMutxigol.reiniciar();
  });

  Future<void> pintarTarjeta(
    WidgetTester tester,
    FanZoneService servicio,
  ) async {
    pantallaDeMovil(tester, alto: 900);
    await tester.pumpWidget(
      appDePrueba(
        Scaffold(
          body: SingleChildScrollView(
            child: TarjetaCancionClub(
              servicio: servicio,
              abrirUrl: (url) async {
                abiertas.add(url);

                return true;
              },
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  group('la tarjeta Canción del club', () {
    testWidgets('con autor y letra: título, autor, reproducir, tiempos y el botón Letra', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion()));

      expect(find.byKey(const ValueKey('tarjeta-cancion')), findsOneWidget);
      expect(find.text('Canción del club'), findsOneWidget);
      expect(find.text('Himno del Mutxamel'), findsOneWidget);
      expect(find.text('Peña Mutxamel'), findsOneWidget);
      expect(find.byKey(const ValueKey('boton-reproducir')), findsOneWidget);
      expect(find.byKey(const ValueKey('barra-progreso')), findsOneWidget);
      // La duración que manda el servidor, hasta que el reproductor dé la suya.
      expect(find.text('0:00'), findsOneWidget);
      expect(find.text('3:07'), findsOneWidget);
      expect(find.byKey(const ValueKey('boton-letra')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('boton-letra')));
      await tester.pumpAndSettle();

      // La letra, en una hoja desplazable y con el texto seleccionable.
      expect(find.byKey(const ValueKey('hoja-letra')), findsOneWidget);
      final letra = tester.widget<SelectableText>(find.byKey(const ValueKey('texto-letra')));

      expect(letra.data, 'Mutxamel, Mutxamel\nel club de mi pueblo');
      expect(find.byType(Scrollable), findsWidgets);
    });

    testWidgets('sin letra no sale el botón; sin autor no sale el autor', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion(letra: null, autor: null)));

      expect(find.byKey(const ValueKey('tarjeta-cancion')), findsOneWidget);
      expect(find.byKey(const ValueKey('boton-letra')), findsNothing);
      expect(find.byKey(const ValueKey('cancion-autor')), findsNothing);
    });

    testWidgets('con 404 la tarjeta no aparece, no se avisa de ningún error y los juegos siguen', (tester) async {
      pantallaDeMovil(tester, alto: 2000);
      await tester.pumpWidget(
        appDePrueba(
          MutxigolPage(
            servicio: JuegoServiceFalso(),
            fanZone: FanZoneFalso(error: errorHttp(404, 'No hay canción')),
          ),
        ),
      );
      await tester.pump();

      expect(find.byKey(const ValueKey('tarjeta-cancion')), findsNothing);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.text('No hay canción'), findsNothing);
      // Los juegos, debajo, como siempre.
      expect(find.text('Juegos de Mutxigol'), findsOneWidget);
      expect(find.byKey(const ValueKey('tarjeta-ATRAPA')), findsOneWidget);
      expect(find.byKey(const ValueKey('boton-ranking')), findsOneWidget);
    });

    testWidgets('con la canción, sale arriba y los juegos debajo', (tester) async {
      pantallaDeMovil(tester, alto: 2200);
      await tester.pumpWidget(
        appDePrueba(
          MutxigolPage(
            servicio: JuegoServiceFalso(),
            fanZone: FanZoneFalso(respuesta: _cancion()),
          ),
        ),
      );
      await tester.pump();

      final tarjeta = tester.getTopLeft(find.byKey(const ValueKey('tarjeta-cancion'))).dy;
      final seccion = tester.getTopLeft(find.byKey(const ValueKey('seccion-juegos'))).dy;
      final atrapa = tester.getTopLeft(find.byKey(const ValueKey('tarjeta-ATRAPA'))).dy;

      expect(tarjeta, lessThan(seccion));
      expect(seccion, lessThan(atrapa));
      expect(find.text('Fan Zone'), findsOneWidget); // el título de la página
    });

    testWidgets('Spotify y YouTube se abren fuera de la app, con la canción pausada antes', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion()));

      // Con la canción sonando.
      await tester.tap(find.byKey(const ValueKey('boton-reproducir')));
      await tester.pump();
      reproductor.llamadas.clear();

      await tester.tap(find.byKey(const ValueKey('boton-spotify')));
      await tester.pump();

      expect(reproductor.llamadas, ['pausar']);
      expect(abiertas, [Uri.parse('https://open.spotify.com/track/abc')]);

      await tester.tap(find.byKey(const ValueKey('boton-youtube')));
      await tester.pump();

      expect(abiertas.last, Uri.parse('https://www.youtube.com/watch?v=xyz'));
      expect(abiertas, hasLength(2));
      // Iconos genéricos de Material, no logos.
      expect(find.byIcon(Icons.music_note), findsWidgets);
      expect(find.byIcon(Icons.play_circle_outline), findsOneWidget);
    });

    testWidgets('sin enlaces no salen los botones de Spotify ni YouTube', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion(spotify: null, youtube: null)));

      expect(find.byKey(const ValueKey('boton-spotify')), findsNothing);
      expect(find.byKey(const ValueKey('boton-youtube')), findsNothing);

    });

    testWidgets('con solo uno de los dos enlaces sale solo ese botón', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion(youtube: null)));

      expect(find.byKey(const ValueKey('boton-spotify')), findsOneWidget);
      expect(find.byKey(const ValueKey('boton-youtube')), findsNothing);
    });

    testWidgets('un enlace que no es http(s) no se ofrece', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion(spotify: 'javascript:alert(1)', youtube: 'file:///etc/passwd')));

      expect(find.byKey(const ValueKey('boton-spotify')), findsNothing);
      expect(find.byKey(const ValueKey('boton-youtube')), findsNothing);
    });
  });

  group('la reproducción', () {
    testWidgets('reproducir pide el audio con la dirección completa por HTTPS, y pausar la deja en pausa', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion()));

      expect(find.byIcon(Icons.play_arrow), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('boton-reproducir')));
      await tester.pump();

      expect(reproductor.llamadas, ['reproducir:https://api.mutxamelcf.es/media/cancion-club.mp3?v=3']);
      expect(find.byIcon(Icons.pause), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('boton-reproducir')));
      await tester.pump();

      expect(reproductor.llamadas.last, 'pausar');
      expect(find.byIcon(Icons.play_arrow), findsOneWidget);
    });

    testWidgets('mientras carga se ve el indicador; la barra enseña la posición y permite saltar', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion()));

      await tester.tap(find.byKey(const ValueKey('boton-reproducir')));
      await tester.pump();
      reproductor.poner(const EstadoReproductor(fase: FaseReproduccion.cargando));
      await tester.pump();

      expect(find.byKey(const ValueKey('cargando-cancion')), findsOneWidget);

      reproductor.poner(const EstadoReproductor(
        fase: FaseReproduccion.reproduciendo,
        posicion: Duration(seconds: 42),
        duracion: Duration(seconds: 187),
      ));
      await tester.pump();

      expect(find.text('0:42'), findsOneWidget);
      expect(find.text('3:07'), findsOneWidget);

      // Saltar a otro punto: al soltar la barra se pide al reproductor.
      final barra = tester.widget<Slider>(find.byKey(const ValueKey('barra-progreso')));

      barra.onChangeEnd!(120000);
      await tester.pump();

      expect(reproductor.llamadas.last, 'saltar:120');
      expect(find.text('2:00'), findsOneWidget);
    });

    testWidgets('un error de red enseña el SnackBar y el botón vuelve a reproducir', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion()));

      reproductor.alReproducir = FaseReproduccion.error;
      await tester.tap(find.byKey(const ValueKey('boton-reproducir')));
      await tester.pump();

      expect(find.text('No se ha podido reproducir la canción'), findsOneWidget);
      expect(find.byIcon(Icons.play_arrow), findsOneWidget);

      // Otro toque lo intenta de nuevo.
      reproductor.alReproducir = FaseReproduccion.reproduciendo;
      await tester.tap(find.byKey(const ValueKey('boton-reproducir')));
      await tester.pump();

      expect(reproductor.llamadas.where((l) => l.startsWith('reproducir')), hasLength(2));
      expect(find.byIcon(Icons.pause), findsOneWidget);
    });

    testWidgets('al pasar a segundo plano se pausa y al volver no se reanuda sola', (tester) async {
      await pintarTarjeta(tester, FanZoneFalso(respuesta: _cancion()));

      await tester.tap(find.byKey(const ValueKey('boton-reproducir')));
      await tester.pump();
      reproductor.llamadas.clear();

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();

      expect(reproductor.llamadas, ['pausar']);
      expect(find.byIcon(Icons.play_arrow), findsOneWidget);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();

      expect(reproductor.llamadas, ['pausar']);
      expect(find.byIcon(Icons.play_arrow), findsOneWidget);
    });

    test('hay un solo reproductor para toda la app y se libera una vez', () async {
      final primero = ReproductorClub.obtener();

      expect(identical(ReproductorClub.obtener(), primero), isTrue);

      await ReproductorClub.liberar();

      expect(reproductor.llamadas, ['liberar']);

      // Tras liberar se crea uno nuevo; sin reproductor, pausar no crea ninguno.
      var creados = 0;

      ReproductorClub.fabrica = () {
        creados++;

        return ReproductorFalso();
      };
      await ReproductorClub.pausar();

      expect(creados, 0);
    });
  });

  group('la pestaña', () {
    Future<void> pintarShell(WidgetTester tester) async {
      pantallaDeMovil(tester, alto: 900);
      await tester.pumpWidget(
        appDePrueba(
          const PublicShellPage(
            paginas: [
              Text('pestaña-inicio'),
              Text('pestaña-fanzone'),
              Text('pestaña-partidos'),
              Text('pestaña-tienda'),
              Text('pestaña-club'),
            ],
          ),
        ),
      );
      await tester.pump();
    }

    testWidgets('se llama "Fan Zone" (y no Mutxigol) en es, ca y en', (tester) async {
      for (final locale in const [Locale('es'), Locale('ca'), Locale('en')]) {
        pantallaDeMovil(tester, alto: 900);
        await tester.pumpWidget(
          appDePrueba(const PublicShellPage(paginas: [Text('a'), Text('b'), Text('c'), Text('d'), Text('e')]), locale: locale),
        );
        await tester.pump();

        expect(find.text('Fan Zone'), findsOneWidget, reason: '$locale');
        expect(find.text('Mutxigol'), findsNothing, reason: '$locale');
      }
    });

    testWidgets('cambiar de pestaña pausa la canción', (tester) async {
      await pintarShell(tester);

      ReproductorClub.obtener();

      await tester.tap(find.text('Partidos'));
      await tester.pump();

      expect(reproductor.llamadas, ['pausar']);
    });

    testWidgets('entrar en una partida pausa la canción', (tester) async {
      pantallaDeMovil(tester, alto: 2200);
      await tester.pumpWidget(
        appDePrueba(
          MutxigolPage(
            servicio: JuegoServiceFalso(),
            fanZone: FanZoneFalso(respuesta: _cancion()),
          ),
        ),
      );
      await tester.pump();
      ReproductorClub.obtener();

      await tester.tap(find.byKey(const ValueKey('tarjeta-ATRAPA')));
      await tester.pump();

      expect(reproductor.llamadas, contains('pausar'));
    });
  });
}
