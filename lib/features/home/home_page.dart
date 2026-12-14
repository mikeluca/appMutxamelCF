import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/config/app_config.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widget/club_app_bar_title.dart';
import '../../l10n/gen/app_localizations.dart';
import '../matches/models/match_model.dart';
import '../matches/services/match_service.dart';
import '../news/models/news_model.dart';
import '../news/pages/news_detail_page.dart';
import '../news/pages/news_page.dart';
import '../news/services/news_services.dart';
import '../../../routing/app_routes.dart';
import '../auth/services/auth_manager.dart';
import '../matches/widgets/match_card.dart';
import '../directo/widgets/celebra_goles.dart';
import '../auth/services/notificacion_service.dart';
import '../../core/notifications/services/push_notification_service.dart';
import '../auth/pages/notificaciones_page.dart';
import '../../core/navigation/app_navigator.dart';
import '../estadisticas/services/estadisticas_service.dart';
import '../estadisticas/widgets/tarjeta_lideres_inicio.dart';
import 'models/patrocinador.dart';
import 'models/proximo_partido.dart';
import 'services/patrocinador_service.dart';
import 'services/proximos_partidos_service.dart';
import 'widgets/patrocinadores_seccion.dart';
import 'widgets/proximo_partido_seccion.dart';

class HomePage extends StatefulWidget {
  /// Cada cuánto se vuelve a pedir la tarjeta del Primer Equipo mientras el partido está en juego.
  static const Duration intervaloEnDirecto = Duration(seconds: 30);

  /// Solo para tests: sustituyen a los servicios reales, al aviso de push y al intervalo.
  final MatchService? matchService;
  final NewsService? newsService;
  final PatrocinadorService? patrocinadorService;
  final ProximosPartidosService? proximosPartidosService;
  final EstadisticasService? estadisticasService;

  /// Solo para tests: qué se hace al tocar una tarjeta de "Tu próximo partido" (por defecto, abrir su pantalla).
  final void Function(ProximoPartido entrada)? alTocarProximoPartido;
  final Stream<void>? avisosDeResultados;
  final Duration intervalo;

  /// Si la portada es la pestaña visible (en el shell, solo con la pestaña de inicio abierta). Sin
  /// él, siempre visible.
  final ValueListenable<bool>? visible;

  const HomePage({
    super.key,
    this.matchService,
    this.newsService,
    this.patrocinadorService,
    this.proximosPartidosService,
    this.estadisticasService,
    this.alTocarProximoPartido,
    this.avisosDeResultados,
    this.intervalo = intervaloEnDirecto,
    this.visible,
  });

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> with WidgetsBindingObserver {
  static const _sinPartidoPrimerEquipo = MatchModel(
    categoria: 'Primer Equipo',
    equipo: 'Primer Equipo',
    rival: '',
  );

  late final MatchService _matchService = widget.matchService ?? MatchService();
  late final NewsService _newsService = widget.newsService ?? NewsService();

  late final PatrocinadorService _patrocinadorService =
      widget.patrocinadorService ?? PatrocinadorService();

  late final ProximosPartidosService _proximosPartidosService =
      widget.proximosPartidosService ?? const ProximosPartidosService();

  int _notificacionesNoLeidas = 0;

  /// "Tu próximo partido": solo con sesión y solo en memoria. Si falla o viene vacía la sección no se muestra (sin
  /// ningún error a la vista).
  List<ProximoPartido> _proximosPartidos = const [];
  int _peticionProximos = 0;

  /// Los patrocinadores del backend (solo en memoria). Si falla o viene vacía la sección no se muestra.
  List<Patrocinador> _patrocinadores = const [];
  bool _cargandoPatrocinadores = true;

  /// La tarjeta del Primer Equipo: lo último que ha contestado el servidor.
  MatchModel? _partido;
  bool _cargandoPartido = true;
  bool _errorPartido = false;
  bool _hayPartido = false;

  late Future<List<NewsModel>> _futureNews;

  /// Mientras la tarjeta del Primer Equipo dice que el partido está en juego, y la portada está a la
  /// vista, se vuelve a pedir cada 30 segundos.
  Timer? _temporizador;
  StreamSubscription<void>? _avisos;
  bool _enJuego = false;
  bool _enPrimerPlano = true;
  bool _refrescando = false;

  bool get _visible => widget.visible?.value ?? true;

  ColorScheme get _colors => Theme.of(context).colorScheme;
  AppLocalizations get _t => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    widget.visible?.addListener(_alCambiarVisibilidad);

    // Al iniciar o cerrar sesión (o al restaurarla al arrancar) se vuelve a pedir "Tu próximo partido".
    AuthManager.cambios.addListener(_cargarProximosPartidos);
    _cargarProximosPartidos();

    // Un push del directo con la app abierta refresca la tarjeta al momento.
    _avisos =
        (widget.avisosDeResultados ??
                PushNotificationService.avisosDeResultados)
            .listen((_) => _refrescarPortada());

    _cargarPartido(inicial: true);

    _futureNews = _newsService.obtenerNoticias();

    _cargarPatrocinadores();

    _cargarContadorNotificaciones();
  }

  /// Pide los patrocinadores. Un fallo no enseña ningún mensaje: simplemente no se muestra la sección.
  Future<void> _cargarPatrocinadores() async {
    try {
      final lista = await _patrocinadorService.obtenerPatrocinadores();

      if (!mounted) return;

      setState(() {
        _patrocinadores = lista;
        _cargandoPatrocinadores = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _patrocinadores = const [];
        _cargandoPatrocinadores = false;
      });
    }
  }

  /// Pide "Tu próximo partido". Sin sesión no se pide nada y la sección desaparece; un fallo también la oculta, sin
  /// mensaje. Una respuesta que llega tarde (ya hay otra petición) se descarta.
  Future<void> _cargarProximosPartidos() async {
    final peticion = ++_peticionProximos;

    if (!AuthManager.estaAutenticado) {
      if (_proximosPartidos.isNotEmpty && mounted) {
        setState(() => _proximosPartidos = const []);
      }

      return;
    }

    List<ProximoPartido> lista;

    try {
      lista = await _proximosPartidosService.obtener();
    } catch (_) {
      lista = const [];
    }

    if (!mounted || peticion != _peticionProximos) return;

    setState(() => _proximosPartidos = lista);
  }

  @override
  void dispose() {
    AuthManager.cambios.removeListener(_cargarProximosPartidos);
    WidgetsBinding.instance.removeObserver(this);
    widget.visible?.removeListener(_alCambiarVisibilidad);
    _avisos?.cancel();
    _temporizador?.cancel();
    super.dispose();
  }

  /// Con la app en segundo plano no se pide nada; al volver, si el partido sigue en juego, se
  /// actualiza al momento.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _enPrimerPlano = state == AppLifecycleState.resumed;

    if (_enPrimerPlano && _enJuego) {
      _refrescarPortada();
    }

    // Al volver a la app, "Tu próximo partido" puede haber cambiado (convocatoria publicada...).
    if (_enPrimerPlano) {
      _cargarProximosPartidos();
    }

    _sincronizarTemporizador();
  }

  void _alCambiarVisibilidad() {
    if (_visible && _enJuego) {
      _refrescarPortada();
    }

    // Al entrar en Inicio con sesión.
    if (_visible) {
      _cargarProximosPartidos();
    }

    _sincronizarTemporizador();
  }

  /// Pide la tarjeta del Primer Equipo y apunta si el partido está en juego. Con [silencioso] (y algo ya a
  /// la vista) no pasa por la tarjeta de "cargando" y, si falla, se queda lo que se veía.
  Future<void> _cargarPartido({
    bool silencioso = false,
    bool inicial = false,
  }) async {
    final sinCargando = silencioso && _hayPartido;

    if (!sinCargando && !inicial) {
      setState(() {
        _cargandoPartido = true;
        _errorPartido = false;
      });
    }

    try {
      final partido = await _matchService.obtenerResultadoPrimerEquipo();

      if (!mounted) return;

      setState(() {
        _partido = partido;
        _hayPartido = true;
        _cargandoPartido = false;
        _errorPartido = false;
        _enJuego = partido?.enJuego ?? false;
      });

      _sincronizarTemporizador();
    } catch (_) {
      if (!mounted || sinCargando) return;

      setState(() {
        _cargandoPartido = false;
        _errorPartido = true;
      });
    }
  }

  Future<void> _refrescarPortada() async {
    if (_refrescando || !mounted) return;

    _refrescando = true;

    try {
      await _cargarPartido(silencioso: true);
    } finally {
      _refrescando = false;
    }
  }

  void _sincronizarTemporizador() {
    final debePedir = _enJuego && _visible && _enPrimerPlano;

    if (debePedir && _temporizador == null) {
      _temporizador = Timer.periodic(
        widget.intervalo,
        (_) => _refrescarPortada(),
      );
    } else if (!debePedir) {
      _temporizador?.cancel();
      _temporizador = null;
    }
  }

  Future<void> _cargarContadorNotificaciones() async {
    try {
      final cantidad = await NotificacionService.contarNoLeidas();

      if (!mounted) return;

      setState(() {
        _notificacionesNoLeidas = cantidad;
      });
    } catch (_) {
      // Si falla el contador no impedimos
      // que funcione el resto de la pantalla.
    }
  }

  Future<void> actualizarContadorNotificaciones() async {
    await _cargarContadorNotificaciones();
  }

  /// Sube con cada pull to refresh para que la tarjeta de líderes vuelva a pedir sus datos.
  int _recargasEstadisticas = 0;

  Future<void> _recargar() async {
    setState(() {
      _futureNews = _newsService.obtenerNoticias();
      _recargasEstadisticas++;
    });

    await Future.wait([
      _cargarPartido(silencioso: true),
      _futureNews,
      _cargarPatrocinadores(),
      _cargarContadorNotificaciones(),
      _cargarProximosPartidos(),
    ]);
  }

  Future<void> _abrirAreaClub() async {
    final sesionValida = await AuthManager.restaurarSesion();

    if (!mounted) return;

    if (sesionValida) {
      Navigator.pushNamed(context, AppRoutes.club);
    } else {
      Navigator.pushNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: ClubAppBarTitle(titulo: AppConstants.appName),
        actions: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                tooltip: _t.homeNotificationsTooltip,
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificacionesPage(),
                    ),
                  );

                  _cargarContadorNotificaciones();
                },
              ),
              if (_notificacionesNoLeidas > 0)
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.dorado,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      _notificacionesNoLeidas > 99
                          ? '99+'
                          : '$_notificacionesNoLeidas',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          TextButton.icon(
            onPressed: _abrirAreaClub,
            icon: const Icon(Icons.login, size: 19),
            label: Text(
              _t.homeAreaClub,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _recargar,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          // El bottom del MediaQuery incluye la barra flotante (extendBody).
          padding: EdgeInsets.fromLTRB(
            16,
            20,
            16,
            16 + MediaQuery.paddingOf(context).bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTarjetaPrimerEquipo(),

              // "Líderes del Primer Equipo": solo si hay estadísticas públicas; si falla, no se ve nada.
              TarjetaLideresInicio(
                recarga: _recargasEstadisticas,
                service: widget.estadisticasService,
              ),

              // "Tu próximo partido": solo con sesión y con alguna entrada.
              ProximoPartidoSeccion(
                entradas: _proximosPartidos,
                onTocar:
                    widget.alTocarProximoPartido ??
                    (entrada) => AppNavigator.abrirProximoPartido(entrada),
              ),

              const SizedBox(height: 28),

              _buildSectionTitle(_t.homeLatestNews),

              const SizedBox(height: 12),

              _buildMainNews(),

              PatrocinadoresSeccion(
                cargando: _cargandoPatrocinadores,
                patrocinadores: _patrocinadores,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTarjetaPrimerEquipo() {
    if (_cargandoPartido && !_hayPartido) {
      return const _MatchLoadingCard();
    }

    if (_errorPartido) {
      return _MatchErrorCard(onRetry: _cargarPartido);
    }

    // El backend siempre devuelve un ResultadoDTO para el primer equipo (rival vacío si no hay próximo
    // partido ni último jugado, igual que una jornada de descanso), pero por si alguna vez llegara un
    // cuerpo vacío, se pinta la misma tarjeta "sin partido" en vez de dejar la sección sin tarjeta.
    final partido = _partido ?? _sinPartidoPrimerEquipo;

    // Si el marcador sube mientras la portada está a la vista, se celebra el gol (ver CelebraGoles).
    return CelebraGoles(
      partidoId: partido.tieneFicha ? partido.id : null,
      golesFavor: partido.golesFavor,
      golesContra: partido.golesContra,
      mutxamelEsLocal: partido.local,
      child: MatchCard(match: partido, mostrarPrimerEquipo: true),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 21,
        fontWeight: FontWeight.bold,
        color: _colors.onSurface,
      ),
    );
  }

  Widget _buildMainNews() {
    return FutureBuilder<List<NewsModel>>(
      future: _futureNews,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Card(
            child: SizedBox(
              height: 180,
              child: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        if (snapshot.hasError) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(Icons.error_outline, size: 42),
                  const SizedBox(height: 12),
                  Text(_t.homeNewsLoadError, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _futureNews = _newsService.obtenerNoticias();
                      });
                    },
                    child: Text(_t.retry),
                  ),
                ],
              ),
            ),
          );
        }

        final noticias = snapshot.data ?? [];

        if (noticias.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(child: Text(_t.homeNoNewsAvailable)),
            ),
          );
        }

        final noticiasMostrar = noticias.take(3).toList();

        return Column(
          children: [
            ...noticiasMostrar.map(
              (noticia) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildNewsCard(noticia),
              ),
            ),
            // La pestaña Noticias ya no está en la barra: la lista completa se abre desde aquí.
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                key: const ValueKey('ver-todas-noticias'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => NewsPage(newsService: _newsService),
                    ),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                iconAlignment: IconAlignment.end,
                label: Text(_t.homeSeeAllNews),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildNewsCard(NewsModel noticia) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NewsDetailPage(noticia: noticia),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (noticia.imagenUrl != null && noticia.imagenUrl!.isNotEmpty)
              Image.network(
                '${AppConfig.mediaBaseUrl}'
                '${noticia.imagenUrl}',
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildNewsImagePlaceholder();
                },
              )
            else
              // Sin imagen asociada: mismo fallback que ya usa la
              // web (noticia3.jpg) en vez de un icono generico, para
              // que ninguna noticia se quede sin imagen al mostrar.
              Image.network(
                '${AppConfig.mediaBaseUrl}/images/noticia3.jpg',
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildNewsImagePlaceholder();
                },
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                noticia.titulo,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: _colors.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNewsImagePlaceholder() {
    return Container(
      height: 170,
      width: double.infinity,
      color: AppColors.azulOscuro.withValues(alpha: 0.08),
      child: const Center(
        child: Icon(Icons.article_outlined, size: 50, color: AppColors.azul),
      ),
    );
  }
}

class _MatchLoadingCard extends StatelessWidget {
  const _MatchLoadingCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: SizedBox(
        height: 240,
        width: double.infinity,
        child: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _MatchErrorCard extends StatelessWidget {
  final VoidCallback onRetry;

  const _MatchErrorCard({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.error_outline, size: 42),
              const SizedBox(height: 12),
              Text(
                AppLocalizations.of(context).homeMatchLoadError,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: onRetry,
                child: Text(AppLocalizations.of(context).retry),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
