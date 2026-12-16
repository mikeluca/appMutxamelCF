import 'dart:async';

import 'package:material_ui/material_ui.dart';
import '../../routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/version/control_version.dart';
import '../../core/notifications/services/local_notification_service.dart';
import '../../core/navigation/app_navigator.dart';
import '../../core/notifications/services/permiso_notificaciones.dart';
import '../../core/notifications/services/push_notification_service.dart';
import '../../l10n/gen/app_localizations.dart';
import '../auth/services/idioma_service.dart';

/// Medidas de la pantalla de arranque. Tienen que coincidir con las de las
/// imágenes de la pantalla nativa (tool/generar_splash.dart y
/// flutter_native_splash en pubspec.yaml), para que al pasar de la nativa a
/// esta no haya salto.
class SplashMedidas {
  SplashMedidas._();

  static const double escudoAncho = 180;
  static const double escudoAlto = 220;
  static const double patrocinadoresAncho = 328;
  static const double patrocinadoresAlto = 65;

  /// Margen inferior de los patrocinadores (más el del sistema).
  static const double margenInferior = 24;

  static const double separacionTexto = 8;
  static const double separacionIndicador = 45;

  /// Escritura del texto: en total, lo mismo en cualquier idioma.
  static const Duration escritura = Duration(milliseconds: 800);

  /// Latido del escudo (y fundido del indicador, que empieza a la vez).
  static const Duration latido = Duration(milliseconds: 500);

  /// Fundido del indicador de carga.
  static const Duration fundidoIndicador = Duration(milliseconds: 200);

  /// Crecimiento del escudo en el latido.
  static const double latidoEscala = 0.04;

  /// Parpadeo del cursor al terminar (2 parpadeos, entre las dos partes).
  static const Duration parpadeoCursor = Duration(milliseconds: 200);

  static const Duration animacion = Duration(milliseconds: 1300);

  static final int _msEscritura = escritura.inMilliseconds;
  static final int _msLatido = latido.inMilliseconds;

  /// Parte del texto escrita a los [ms] milisegundos: el tiempo por letra es
  /// escritura / nº de caracteres, así dura lo mismo en cualquier idioma.
  static String textoEscrito(String texto, double ms) {
    if (texto.isEmpty) return texto;
    final n = (ms / _msEscritura * texto.length).floor().clamp(0, texto.length);
    return texto.substring(0, n);
  }

  /// Cursor "|": visible mientras se escribe; al terminar parpadea 2 veces
  /// (0,2 s) y desaparece.
  static bool cursorVisible(double ms) {
    if (ms < _msEscritura) return true;
    final t = ms - _msEscritura;
    if (t >= parpadeoCursor.inMilliseconds) return false;
    final tramo = parpadeoCursor.inMilliseconds / 4;
    return (t / tramo).floor().isOdd;
  }

  /// Latido del escudo: al terminar la escritura crece un 4 % y vuelve a 1,0 en
  /// 0,5 s, con curva suave.
  static double escalaLatido(double ms) {
    final u = ((ms - _msEscritura) / _msLatido).clamp(0.0, 1.0);
    final subida = u < 0.5 ? u * 2 : (1 - u) * 2;
    return 1 + latidoEscala * Curves.easeInOut.transform(subida);
  }

  /// Fundido del indicador (0,2 s) desde que termina la escritura.
  static double opacidadIndicador(double ms) =>
      ((ms - _msEscritura) / fundidoIndicador.inMilliseconds).clamp(0.0, 1.0);
}

class SplashPage extends StatefulWidget {
  /// Lo que dura la carga del splash antes de pasar a home. Si la animación
  /// dura más, se espera a que termine.
  final Duration duracion;

  /// Solo para tests: sustituye a la inicialización real de las notificaciones
  /// (Firebase, permisos, plugin local).
  final Future<void> Function()? inicializarNotificaciones;

  /// Solo para tests: sustituye a la consulta de la versión mínima (red y plugin
  /// de la versión instalada).
  final Future<EstadoVersion?> Function()? comprobarVersion;

  /// Solo para tests: sustituye a la sincronización del idioma con el backend y
  /// de los topics anónimos.
  final Future<void> Function()? sincronizarIdioma;

  /// Instalacion nueva: en vez de la portada, la bienvenida (idioma y avisos).
  final bool mostrarBienvenida;

  /// App actualizada desde una version anterior: si el permiso de notificaciones sigue sin decidir, se ofrece la pantalla
  /// previa una vez (ya sobre la portada).
  final bool ofrecerAvisos;

  const SplashPage({
    super.key,
    this.duracion = const Duration(seconds: 3),
    this.inicializarNotificaciones,
    this.comprobarVersion,
    this.sincronizarIdioma,
    this.mostrarBienvenida = false,
    this.ofrecerAvisos = false,
  });

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  // Una sola animación para todo: escritura (0 a 0,8 s), latido del escudo y
  // fundido del indicador (0,8 a 1,3 s).
  late final AnimationController _animacion;
  late final Future<void> _notificacionesListas;
  Timer? _timer;

  bool _animacionIniciada = false;
  bool _cargaLista = false;
  bool _animacionLista = false;
  bool _navegando = false;

  @override
  void initState() {
    super.initState();

    _animacion = AnimationController(
      vsync: this,
      duration: SplashMedidas.animacion,
    );

    // Permisos/red de notificaciones corren en paralelo, sin bloquear el primer frame.
    // Un fallo al inicializar las notificaciones se anota aquí mismo (no se
    // queda como error sin capturar) y no impide pasar a home.
    _notificacionesListas = _inicializarNotificaciones().then<void>(
      (_) {},
      onError: (Object e) {
        debugPrint('ERROR AL INICIALIZAR LAS NOTIFICACIONES: $e');
      },
    );

    // La versión mínima se consulta en paralelo, sin retrasar el splash: si la
    // app está obsoleta, la pantalla de actualización sustituye a todo lo demás
    // aunque la respuesta llegue después de pasar a home. Sin red, la app sigue.
    (widget.comprobarVersion ?? ControlVersion.comprobar)().then<void>(
      (_) {},
      onError: (Object e) {
        debugPrint('ERROR AL COMPROBAR LA VERSIÓN DE LA APP: $e');
      },
    );

    _timer = Timer(widget.duracion, () {
      _cargaLista = true;
      _intentarContinuar();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_animacionIniciada) return;
    _animacionIniciada = true;

    // "Reducir movimiento": sin escritura ni latido, todo a la vista y sin
    // duración mínima.
    if (MediaQuery.disableAnimationsOf(context)) {
      _animacion.value = 1;
      _animacionLista = true;
      return;
    }

    _animacion.forward().whenComplete(() {
      if (!mounted) return;
      _animacionLista = true;
      _intentarContinuar();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animacion.dispose();
    super.dispose();
  }

  /// Se pasa a la pantalla siguiente cuando terminan las dos cosas: la carga y
  /// la animación.
  void _intentarContinuar() {
    if (!mounted || _navegando || !_cargaLista || !_animacionLista) return;
    _navegando = true;
    _continuar();
  }

  Future<void> _continuar() async {
    // Ya bloqueada por una versión obsoleta: no se pasa a home.
    if (ControlVersion.bloqueada) return;

    Navigator.pushReplacementNamed(
      context,
      widget.mostrarBienvenida ? AppRoutes.welcome : AppRoutes.public,
    );

    ControlVersion.splashTerminado();

    // El aviso de convocatoria con el que se arrancó la app se abre ahora,
    // ya sobre home: antes, el pushReplacement de arriba lo habría tapado.
    await _notificacionesListas;

    // El idioma de la app llega al backend (si cambió desde el último envío)
    // y los topics anónimos se ajustan a él. No bloquea: un fallo se
    // reintenta en el siguiente arranque.
    await (widget.sincronizarIdioma ?? _sincronizarIdioma)();

    await PushNotificationService.procesarAvisoPendiente();

    if (widget.ofrecerAvisos) {
      final contexto = AppNavigator.navigatorKey.currentContext;

      if (contexto != null && contexto.mounted) {
        await PermisoNotificaciones.asegurar(contexto, MotivoPermiso.arranque);
      }
    }

    // Hay una versión recomendada (no obligatoria): se avisa una vez al día.
    await ControlVersion.avisarSiProcede();
  }

  Future<void> _sincronizarIdioma() async {
    await IdiomaService.sincronizarAlArrancar();

    await PushNotificationService.sincronizarTopicsAnonimos();

    await PushNotificationService.sincronizarPartidosSeguidos();
  }

  Future<void> _inicializarNotificaciones() async {
    final sustituta = widget.inicializarNotificaciones;

    if (sustituta != null) {
      await sustituta();
      return;
    }

    await LocalNotificationService.inicializar();

    await PushNotificationService.inicializar();

    await PushNotificationService.procesarNotificacionInicial();
  }

  @override
  Widget build(BuildContext context) {
    final margenSistema = MediaQuery.viewPaddingOf(context).bottom;
    final tagline = AppLocalizations.of(context).splashTagline;

    return Scaffold(
      backgroundColor: AppColors.azul,
      // Sin SafeArea: la pantalla nativa centra el escudo en la pantalla entera.
      body: LayoutBuilder(
        builder: (context, constraints) {
          return AnimatedBuilder(
            animation: _animacion,
            builder: (context, _) {
              final ms =
                  _animacion.value * SplashMedidas.animacion.inMilliseconds;
              return Stack(
                children: [
                  // ESCUDO: en el centro exacto de la pantalla; el latido
                  // escala desde su centro y no mueve nada más.
                  Center(
                    child: Transform.scale(
                      scale: SplashMedidas.escalaLatido(ms),
                      child: Image.asset(
                        'assets/images/splash_escudo.png',
                        key: const Key('splash_escudo'),
                        width: SplashMedidas.escudoAncho,
                        height: SplashMedidas.escudoAlto,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ),

                  // TEXTO E INDICADOR: justo debajo del escudo.
                  Positioned(
                    top:
                        constraints.maxHeight / 2 +
                        SplashMedidas.escudoAlto / 2 +
                        SplashMedidas.separacionTexto,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        _TextoEscrito(texto: tagline, ms: ms),
                        const SizedBox(
                          height: SplashMedidas.separacionIndicador,
                        ),
                        Opacity(
                          opacity: SplashMedidas.opacidadIndicador(ms),
                          child: SizedBox(
                            width: 28,
                            height: 28,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.dorado,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // PATROCINADORES: la misma imagen que la pantalla nativa, a
                  // 328 x 65 y, si no cabe, reducida.
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: SplashMedidas.margenInferior + margenSistema,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Image.asset(
                        'assets/images/splash_patrocinadores.png',
                        key: const Key('splash_patrocinadores'),
                        width: SplashMedidas.patrocinadoresAncho,
                        height: SplashMedidas.patrocinadoresAlto,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

/// Texto que se escribe letra a letra. El hueco es el del texto completo desde
/// el principio, así no "baila"; el lector de pantalla lee la frase entera.
class _TextoEscrito extends StatelessWidget {
  final String texto;
  final double ms;

  const _TextoEscrito({required this.texto, required this.ms});

  @override
  Widget build(BuildContext context) {
    const estilo = TextStyle(color: Colors.white70, fontSize: 16);
    final escrito = SplashMedidas.textoEscrito(texto, ms);
    final cursor = SplashMedidas.cursorVisible(ms);

    return Semantics(
      label: texto,
      excludeSemantics: true,
      child: Stack(
        key: const Key('splash_tagline'),
        clipBehavior: Clip.none,
        children: [
          // Texto entero transparente: fija el tamaño.
          Text(
            texto,
            softWrap: false,
            style: estilo.copyWith(color: Colors.transparent),
          ),
          Positioned(
            left: 0,
            top: 0,
            child: Text(
              cursor ? '$escrito|' : escrito,
              key: const Key('splash_tagline_escrito'),
              softWrap: false,
              style: estilo,
            ),
          ),
        ],
      ),
    );
  }
}
