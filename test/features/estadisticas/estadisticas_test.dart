import 'package:app_mutxamel_cf/core/network/api_client.dart';
import 'package:app_mutxamel_cf/features/estadisticas/models/estadisticas_model.dart';
import 'package:app_mutxamel_cf/features/estadisticas/pages/estadisticas_temporada_page.dart';
import 'package:app_mutxamel_cf/features/estadisticas/pages/jugador_estadisticas_page.dart';
import 'package:app_mutxamel_cf/features/estadisticas/services/estadisticas_service.dart';
import 'package:app_mutxamel_cf/features/estadisticas/widgets/tarjeta_lideres_inicio.dart';
import 'package:app_mutxamel_cf/features/ficha_partido/models/ficha_partido_model.dart';
import 'package:app_mutxamel_cf/features/ficha_partido/pages/ficha_partido_page.dart';
import 'package:app_mutxamel_cf/features/ficha_partido/services/ficha_partido_service.dart';
import 'package:app_mutxamel_cf/features/ficha_partido/widgets/ficha_alineacion.dart';
import 'package:app_mutxamel_cf/features/matches/models/match_model.dart';
import 'package:app_mutxamel_cf/features/matches/pages/matches_page.dart';
import 'package:app_mutxamel_cf/features/matches/services/match_service.dart';
import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

const _aguiar = JugadorFila(
  jugadorId: 1,
  nombre: 'Aguiar',
  dorsal: 9,
  convocatorias: 10,
  titular: 8,
  suplente: 2,
  jugados: 9,
  minutos: 810,
  goles: 5,
  amarillas: 2,
);
const _carbonell = JugadorFila(
  jugadorId: 2,
  nombre: 'Juan Carbonell',
  dorsal: 10,
  convocatorias: 10,
  titular: 10,
  jugados: 10,
  minutos: 900,
  goles: 9,
  rojas: 1,
);
const _menor = JugadorFila(
  jugadorId: 3,
  nombre: 'Juvenil Menor',
  dorsal: 30,
  menor: true,
  invitado: true,
  convocatorias: 1,
  suplente: 1,
  jugados: 1,
  minutos: 20,
  goles: 1,
);

EstadisticasEquipo _equipo({
  bool minutosCompletos = true,
}) => EstadisticasEquipo(
  resumen: const ResumenEquipo(
    jugados: 6,
    ganados: 4,
    empatados: 1,
    perdidos: 1,
    golesFavor: 12,
    golesContra: 5,
    posicion: 3,
    puntos: 13,
  ),
  racha: const [
    RachaPartido(partidoId: 1, rival: 'Pego', resultado: '3-1', letra: 'G'),
    RachaPartido(partidoId: 2, rival: 'Alcoy', resultado: '2-2', letra: 'E'),
    RachaPartido(partidoId: 3, rival: 'Elx', resultado: '0-1', letra: 'P'),
    RachaPartido(partidoId: 4, rival: 'Novelda', resultado: '1-0', letra: 'G'),
    RachaPartido(partidoId: 5, rival: 'Dénia', resultado: '2-0', letra: 'G'),
    RachaPartido(partidoId: 6, rival: 'Calp', resultado: '4-1', letra: 'G'),
  ],
  lideresGoles: const [_carbonell, _aguiar, _menor],
  lideresMinutos: minutosCompletos ? const [_carbonell, _aguiar] : const [],
  lideresTarjetas: const [_carbonell, _aguiar],
  jugadores: const [_aguiar, _carbonell, _menor],
  minutosCompletos: minutosCompletos,
);

const _fichaJugador = EstadisticasJugador(
  jugador: CabeceraJugador(
    jugadorId: 2,
    nombre: 'Juan Carbonell',
    dorsal: 10,
    posicion: 'Delantero',
    equipoId: 21,
    equipo: 'Primer Equipo',
  ),
  totales: TotalesJugador(
    convocatorias: 4,
    titular: 2,
    suplente: 2,
    jugados: 3,
    minutos: 150,
    goles: 3,
    amarillas: 1,
    rojas: 0,
    minutosCompletos: false,
  ),
  porPartido: [
    PartidoDeJugador(
      partidoId: 1,
      jornada: 1,
      rival: 'Pego',
      resultado: '3-1',
      convocado: true,
      titular: true,
      jugo: true,
      minutoEntrada: 0,
      minutoSalida: 90,
      minutos: 90,
      goles: 2,
    ),
    PartidoDeJugador(
      partidoId: 2,
      jornada: 2,
      rival: 'Alcoy',
      resultado: '2-2',
      convocado: true,
      jugo: true,
      minutoEntrada: 60,
      minutoSalida: 90,
      minutos: 30,
      goles: 1,
      amarillas: 1,
    ),
    PartidoDeJugador(
      partidoId: 3,
      jornada: 3,
      rival: 'Elx',
      resultado: '0-1',
      convocado: true,
      jugo: false,
      minutos: 0,
    ),
    PartidoDeJugador(
      partidoId: 4,
      jornada: 4,
      rival: 'Novelda',
      resultado: '1-0',
      minutos: 0,
    ),
    PartidoDeJugador(
      partidoId: 5,
      jornada: 5,
      rival: 'Dénia',
      resultado: '2-0',
      convocado: true,
      titular: true,
      minutosConocidos: false,
    ),
  ],
);

class _Falso extends EstadisticasService {
  EstadisticasEquipo equipoDatos;
  Object? falloEquipo;
  Object? falloJugador;
  Object? falloEquipos;
  List<EquipoEstadisticas> lista = const [
    EquipoEstadisticas(equipoId: 21, nombre: 'Primer Equipo'),
  ];
  int cargasEquipo = 0;
  EstadisticasJugador? fichaInvitada;

  _Falso([EstadisticasEquipo? datos]) : equipoDatos = datos ?? _equipo();

  @override
  Future<List<EquipoEstadisticas>> equipos() async {
    if (falloEquipos != null) throw falloEquipos!;

    return lista;
  }

  @override
  Future<EstadisticasEquipo> estadisticasEquipo(
    int equipoId, {
    bool forzar = false,
  }) async {
    cargasEquipo++;
    if (falloEquipo != null) throw falloEquipo!;

    return equipoDatos;
  }

  @override
  Future<EstadisticasJugador> estadisticasJugador(int jugadorId) async {
    if (falloJugador != null) throw falloJugador!;

    return fichaInvitada ?? _fichaJugador;
  }
}

class _PartidosFalsos extends MatchService {
  final List<MatchModel> partidos;

  _PartidosFalsos(this.partidos);

  @override
  Future<List<MatchModel>> obtenerResultados() async => partidos;
}

class _FichaFalsa extends FichaPartidoService {
  @override
  Future<FichaPartido> obtenerFicha(int partidoId, {String? idioma}) =>
      Future<FichaPartido>.error(const ApiException('x', statusCode: 404));
}

MaterialApp _app(Widget home, {ThemeData? tema}) => MaterialApp(
  locale: const Locale('es'),
  theme: tema,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
  });

  // Pantalla alta: la lista es perezosa y así se construye todo.
  void pantallaAlta(WidgetTester tester) {
    tester.view.physicalSize = const Size(400, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  group('EstadisticasTemporadaPage', () {
    testWidgets('resumen, racha, lideres y plantilla', (tester) async {
      pantallaAlta(tester);
      await tester.pumpWidget(
        _app(
          EstadisticasTemporadaPage(
            equipoId: 21,
            nombreEquipo: 'Primer Equipo',
            service: _Falso(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('estadisticas-resumen')),
        findsOneWidget,
      );
      expect(find.text('3º'), findsOneWidget);
      expect(find.text('13'), findsOneWidget);
      for (final id in [1, 2, 3, 4, 5, 6]) {
        expect(find.byKey(ValueKey('racha-$id')), findsOneWidget);
      }
      expect(find.byKey(const ValueKey('lideres-Goles')), findsOneWidget);
      expect(find.byKey(const ValueKey('lideres-Minutos')), findsOneWidget);
      expect(find.byKey(const ValueKey('lideres-Tarjetas')), findsOneWidget);
      expect(find.byKey(const ValueKey('plantilla-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('orden-minutos')), findsOneWidget);
      expect(find.byKey(const ValueKey('nota-minutos')), findsNothing);
    });

    testWidgets(
      'con minutosCompletos = false no hay lider ni orden de minutos',
      (tester) async {
        pantallaAlta(tester);
        await tester.pumpWidget(
          _app(
            EstadisticasTemporadaPage(
              equipoId: 21,
              nombreEquipo: 'Primer Equipo',
              service: _Falso(_equipo(minutosCompletos: false)),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const ValueKey('lideres-Minutos')), findsNothing);
        expect(find.byKey(const ValueKey('orden-minutos')), findsNothing);
        expect(find.byKey(const ValueKey('nota-minutos')), findsOneWidget);
        expect(
          tester
              .widget<Text>(find.byKey(const ValueKey('plantilla-detalle-1')))
              .data,
          contains('Min. —'),
        );
      },
    );

    testWidgets('el menor no se puede tocar y el mayor abre su ficha', (
      tester,
    ) async {
      pantallaAlta(tester);
      final falso = _Falso();

      await tester.pumpWidget(
        _app(
          EstadisticasTemporadaPage(
            equipoId: 21,
            nombreEquipo: 'Primer Equipo',
            service: falso,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const ValueKey('plantilla-3')));
      await tester.tap(find.byKey(const ValueKey('plantilla-3')));
      await tester.pumpAndSettle();
      expect(find.byType(JugadorEstadisticasPage), findsNothing);

      await tester.ensureVisible(find.byKey(const ValueKey('plantilla-2')));
      await tester.tap(find.byKey(const ValueKey('plantilla-2')));
      await tester.pumpAndSettle();
      expect(find.byType(JugadorEstadisticasPage), findsOneWidget);
    });

    testWidgets(
      'un jugador invitado sale sin ninguna etiqueta junto al nombre',
      (tester) async {
        pantallaAlta(tester);

        await tester.pumpWidget(
          _app(
            EstadisticasTemporadaPage(
              equipoId: 21,
              nombreEquipo: 'Primer Equipo',
              service: _Falso(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // _menor tiene invitado = true: su nombre sale limpio.
        expect(find.text('Juvenil Menor'), findsWidgets);
        for (final etiqueta in ['nvitado', 'Guest', 'Convidat']) {
          expect(find.textContaining(etiqueta), findsNothing);
        }

        final invitada = EstadisticasJugador(
          jugador: const CabeceraJugador(
            jugadorId: 9,
            nombre: 'Prestado Filial',
            dorsal: 21,
            posicion: 'Medio',
            equipoId: 21,
            equipo: 'Primer Equipo',
            invitado: true,
          ),
          totales: _fichaJugador.totales,
          porPartido: _fichaJugador.porPartido,
        );
        final falso = _Falso()..fichaInvitada = invitada;

        await tester.pumpWidget(
          _app(JugadorEstadisticasPage(jugadorId: 9, service: falso)),
        );
        await tester.pumpAndSettle();

        expect(find.text('Prestado Filial'), findsOneWidget);
        for (final etiqueta in ['nvitado', 'Guest', 'Convidat', 'filial)']) {
          expect(find.textContaining(etiqueta), findsNothing);
        }
      },
    );

    testWidgets('cambia el orden de la plantilla', (tester) async {
      pantallaAlta(tester);
      await tester.pumpWidget(
        _app(
          EstadisticasTemporadaPage(
            equipoId: 21,
            nombreEquipo: 'Primer Equipo',
            service: _Falso(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      double y(int id) =>
          tester.getTopLeft(find.byKey(ValueKey('plantilla-$id'))).dy;

      await tester.ensureVisible(find.byKey(const ValueKey('orden-dorsal')));
      // Por goles: Carbonell (9) antes que Aguiar (5).
      expect(y(2) < y(1), isTrue);

      await tester.tap(find.byKey(const ValueKey('orden-dorsal')));
      await tester.pumpAndSettle();
      // Por dorsal: el 9 antes que el 10.
      expect(y(1) < y(2), isTrue);
    });

    testWidgets('tocar un cuadrado de la racha abre la ficha del partido', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          EstadisticasTemporadaPage(
            equipoId: 21,
            nombreEquipo: 'Primer Equipo',
            service: _Falso(),
            fichaService: _FichaFalsa(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('racha-2')));
      await tester.pumpAndSettle();

      expect(find.byType(FichaPartidoPage), findsOneWidget);
    });

    testWidgets('error con Reintentar, y luego los datos', (tester) async {
      pantallaAlta(tester);
      final falso = _Falso()..falloEquipo = const ApiException('boom');

      await tester.pumpWidget(
        _app(
          EstadisticasTemporadaPage(
            equipoId: 21,
            nombreEquipo: 'Primer Equipo',
            service: falso,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('No se han podido cargar las estadísticas'),
        findsOneWidget,
      );

      falso.falloEquipo = null;
      await tester.tap(find.byKey(const ValueKey('estadisticas-reintentar')));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('estadisticas-resumen')),
        findsOneWidget,
      );
    });

    testWidgets('estado vacio', (tester) async {
      pantallaAlta(tester);
      await tester.pumpWidget(
        _app(
          EstadisticasTemporadaPage(
            equipoId: 21,
            nombreEquipo: 'Primer Equipo',
            service: _Falso(const EstadisticasEquipo()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Todavía no hay partidos con estadísticas'),
        findsOneWidget,
      );
    });

    testWidgets('se ve en tema oscuro y a 360 px sin desbordar', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          EstadisticasTemporadaPage(
            equipoId: 21,
            nombreEquipo: 'Primer Equipo',
            service: _Falso(),
          ),
          tema: ThemeData.dark(),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });

  group('JugadorEstadisticasPage', () {
    testWidgets(
      'cifras, grafico, leyenda y lista con no convocado y sin minutos',
      (tester) async {
        await tester.pumpWidget(
          _app(JugadorEstadisticasPage(jugadorId: 2, service: _Falso())),
        );
        await tester.pumpAndSettle();

        expect(find.text('Juan Carbonell'), findsOneWidget);
        expect(find.text('#10 · Delantero · Primer Equipo'), findsOneWidget);
        expect(find.text('3'), findsWidgets);
        // Minutos no fiables: la cifra grande es "—".
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('cifra-minutos')),
            matching: find.text('—'),
          ),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('grafico-jornadas')), findsOneWidget);
        expect(find.byKey(const ValueKey('leyenda-grafico')), findsOneWidget);
        for (final id in [1, 2, 3, 4, 5]) {
          expect(find.byKey(ValueKey('barra-$id')), findsOneWidget);
        }
        // Balones: dos goles en el partido 1 (con numero), uno en el 2 (sin numero).
        expect(find.byKey(const ValueKey('gol-1')), findsOneWidget);
        expect(find.byKey(const ValueKey('goles-1')), findsOneWidget);
        expect(find.byKey(const ValueKey('gol-2')), findsOneWidget);
        expect(find.byKey(const ValueKey('goles-2')), findsNothing);
        expect(find.byKey(const ValueKey('gol-3')), findsNothing);
        // Barra rayada y "—" en la lista del partido sin minutos.
        expect(find.byKey(const ValueKey('barra-rayada-5')), findsOneWidget);
        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('partido-5')),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(
          tester.widget<Text>(find.byKey(const ValueKey('minutos-5'))).data,
          '—',
        );
        expect(
          tester.widget<Text>(find.byKey(const ValueKey('minutos-4'))).data,
          'No convocado',
        );
        expect(
          tester.widget<Text>(find.byKey(const ValueKey('minutos-1'))).data,
          "90'",
        );
      },
    );

    testWidgets(
      'un 404 muestra Estadisticas no disponibles y se puede volver',
      (tester) async {
        final falso = _Falso()
          ..falloJugador = const ApiException('no', statusCode: 404);

        await tester.pumpWidget(
          _app(
            Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          JugadorEstadisticasPage(jugadorId: 3, service: falso),
                    ),
                  ),
                  child: const Text('abrir'),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('abrir'));
        await tester.pumpAndSettle();

        expect(find.text('Estadísticas no disponibles'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('jugador-volver')));
        await tester.pumpAndSettle();

        expect(find.byType(JugadorEstadisticasPage), findsNothing);
      },
    );

    testWidgets('otro error ofrece Reintentar', (tester) async {
      final falso = _Falso()..falloJugador = const ApiException('boom');

      await tester.pumpWidget(
        _app(JugadorEstadisticasPage(jugadorId: 2, service: falso)),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('jugador-error')), findsOneWidget);
      expect(find.byKey(const ValueKey('jugador-reintentar')), findsOneWidget);
    });
  });

  group('Tarjeta de Inicio', () {
    testWidgets('muestra el maximo goleador y los ultimos 5 partidos', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(Scaffold(body: TarjetaLideresInicio(service: _Falso()))),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('tarjeta-lideres-inicio')),
        findsOneWidget,
      );
      expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('lideres-inicio-goleador')))
            .data,
        'Juan Carbonell',
      );
      expect(find.text('9 goles'), findsOneWidget);
      // De los 6 de la racha, solo los 5 ultimos (del 2 al 6).
      expect(find.byKey(const ValueKey('inicio-racha-1')), findsNothing);
      for (final id in [2, 3, 4, 5, 6]) {
        expect(find.byKey(ValueKey('inicio-racha-$id')), findsOneWidget);
      }

      await tester.tap(find.byKey(const ValueKey('tarjeta-lideres-inicio')));
      await tester.pumpAndSettle();
      expect(find.byType(EstadisticasTemporadaPage), findsOneWidget);
    });

    testWidgets('si el endpoint falla, no aparece ni hay errores', (
      tester,
    ) async {
      final falso = _Falso()..falloEquipos = const ApiException('boom');

      await tester.pumpWidget(
        _app(Scaffold(body: TarjetaLideresInicio(service: falso))),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('tarjeta-lideres-inicio')),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('sin equipos o sin datos, no aparece', (tester) async {
      final sinEquipos = _Falso()..lista = const [];

      await tester.pumpWidget(
        _app(Scaffold(body: TarjetaLideresInicio(service: sinEquipos))),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('tarjeta-lideres-inicio')),
        findsNothing,
      );

      final sinDatos = _Falso(const EstadisticasEquipo());

      await tester.pumpWidget(
        _app(Scaffold(body: TarjetaLideresInicio(service: sinDatos))),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('tarjeta-lideres-inicio')),
        findsNothing,
      );

      final fallaEquipo = _Falso()..falloEquipo = const ApiException('boom');

      await tester.pumpWidget(
        _app(Scaffold(body: TarjetaLideresInicio(service: fallaEquipo))),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('tarjeta-lideres-inicio')),
        findsNothing,
      );
    });
  });

  group('Boton Estadisticas en la tarjeta de Partidos', () {
    MatchModel partido({
      DateTime? dia,
      bool retirado = false,
      int? equipoId = 21,
    }) => MatchModel(
      id: 30,
      equipoId: equipoId,
      categoria: 'Senior',
      equipo: 'Primer Equipo',
      rival: 'Pego C.F.',
      dia: dia,
      hora: '17:00',
      campo: 'Camp Municipal Els Oms',
      tipo: 'LIGA',
      rivalRetirado: retirado,
    );

    final futuro = DateTime.now().add(const Duration(days: 20));

    Future<void> pintar(
      WidgetTester tester,
      MatchModel p, {
      bool conEstadisticas = true,
      EstadisticasService? service,
    }) async {
      tester.view.physicalSize = const Size(360, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: PartidoListaCard(
                partido: p,
                conEstadisticas: conEstadisticas,
                estadisticasService: service,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('con calendario y clasificacion, sin desbordar en 360 px', (
      tester,
    ) async {
      await pintar(tester, partido(dia: futuro));

      expect(find.byKey(const ValueKey('boton-estadisticas')), findsOneWidget);
      expect(find.text('Estadísticas'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('fila-calendario-clasificacion')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('sin boton de calendario tambien cabe', (tester) async {
      await pintar(tester, partido());

      expect(find.byKey(const ValueKey('boton-estadisticas')), findsOneWidget);
      expect(find.text('Clasificación'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('fila-calendario-clasificacion')),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'sin estadisticas publicas o con el rival retirado no hay boton',
      (tester) async {
        await pintar(tester, partido(dia: futuro), conEstadisticas: false);
        expect(find.byKey(const ValueKey('boton-estadisticas')), findsNothing);

        await pintar(tester, partido(dia: futuro, retirado: true));
        expect(find.byKey(const ValueKey('boton-estadisticas')), findsNothing);
      },
    );

    testWidgets('tocarlo abre las estadisticas del equipo', (tester) async {
      await pintar(tester, partido(dia: futuro), service: _Falso());

      await tester.tap(find.byKey(const ValueKey('boton-estadisticas')));
      await tester.pumpAndSettle();

      expect(find.byType(EstadisticasTemporadaPage), findsOneWidget);
    });

    testWidgets('MatchesPage lo muestra solo para los equipos de la lista', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          MatchesPage(
            matchService: _PartidosFalsos([
              partido(dia: futuro),
              partido(dia: futuro, equipoId: 22),
            ]),
            estadisticasService: _Falso(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Solo el equipo 21 está en la lista de equipos con estadísticas.
      expect(find.byKey(const ValueKey('boton-estadisticas')), findsOneWidget);
    });
  });

  group('Buscar jugador de la ficha del partido', () {
    test('por nombre y dorsal; null si no esta o es ambiguo', () async {
      final servicio = _Falso(
        const EstadisticasEquipo(
          jugadores: [
            _aguiar,
            _carbonell,
            _menor,
            JugadorFila(jugadorId: 7, nombre: 'Gabi', dorsal: 15),
            JugadorFila(jugadorId: 8, nombre: 'Gabi', dorsal: 16),
          ],
        ),
      );

      expect((await servicio.buscarJugador('aguiar', 9))?.jugadorId, 1);
      expect((await servicio.buscarJugador('Aguiar', null))?.jugadorId, 1);
      expect(await servicio.buscarJugador('Aguiar', 11), isNull);
      expect(await servicio.buscarJugador('Desconocido', 1), isNull);
      // Dos Gabi: el dorsal desambigua; sin él, ambiguo.
      expect((await servicio.buscarJugador('Gabi', 16))?.jugadorId, 8);
      expect(await servicio.buscarJugador('Gabi', null), isNull);
      // Un menor se encuentra, pero la pantalla no lo abre.
      expect(
        (await servicio.buscarJugador('Juvenil Menor', 30))?.menor,
        isTrue,
      );
    });
  });

  group('Ficha del partido', () {
    testWidgets(
      'tocar un jugador de la alineacion avisa con su nombre y dorsal',
      (tester) async {
        String? nombre;
        int? dorsal;

        await tester.pumpWidget(
          _app(
            Scaffold(
              body: FichaAlineacion(
                alineacion: const AlineacionFicha(
                  titulares: [TitularFicha(dorsal: 9, nombre: 'Aguiar')],
                  suplentes: [SuplenteFicha(dorsal: 14, nombre: 'Gabi')],
                ),
                alTocarJugador: (n, d) {
                  nombre = n;
                  dorsal = d;
                },
              ),
            ),
          ),
        );

        await tester.tap(find.byKey(const ValueKey('jugador-Aguiar')));
        expect((nombre, dorsal), ('Aguiar', 9));

        await tester.tap(find.byKey(const ValueKey('jugador-Gabi')));
        expect((nombre, dorsal), ('Gabi', 14));
      },
    );
  });
}
