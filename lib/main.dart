import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/config/app_preferences.dart';
import 'core/errores/informes_errores.dart';
import 'core/theme/app_theme.dart';
import 'core/version/control_version.dart';
import 'l10n/gen/app_localizations.dart';

import 'features/bienvenida/pages/bienvenida_page.dart';
import 'features/public/public_shell_page.dart';
import 'features/splash/splash_page.dart';

import 'routing/app_routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'features/auth/pages/login_page.dart';
import 'features/auth/pages/club_page.dart';
import 'features/familia/pages/mi_solicitud_familia_page.dart';
import 'features/familia/pages/pedir_acceso_jugador_page.dart';
import 'features/familia/pages/solicitudes_familia_page.dart';
import 'features/auth/pages/mi_perfil_page.dart';
import 'features/auth/pages/mis_jugadores_page.dart';
import 'features/auth/pages/mis_clasificaciones_page.dart';
import 'features/auth/pages/mis_partidos_page.dart';
import 'features/calendario/pages/calendario_page.dart';
import 'features/auth/pages/mis_equipos_page.dart';
import 'features/admin/models/admin_model.dart';
import 'features/admin/pages/subir_datos_ffcv_page.dart';
import 'features/admin/pages/usuarios_admin_page.dart';
import 'features/admin/pages/estado_app_page.dart';
import 'features/admin/pages/temas_app_page.dart';
import 'features/admin/pages/moderacion_page.dart';
import 'features/coordinacion/pages/fin_de_semana_page.dart';
import 'features/coordinacion/pages/seguimiento_jugadores_page.dart';
import 'features/coordinacion/pages/festivos_page.dart';
import 'features/coordinacion/pages/horarios_club_page.dart';
import 'features/coordinacion/pages/reparto_page.dart';
import 'features/coordinacion/pages/alta_prueba_page.dart';
import 'features/invitados/pages/invitaciones_page.dart';
import 'features/continuidad/pages/continuidad_page.dart';
import 'features/auth/pages/ajustes_page.dart';
import 'features/auth/pages/comunicaciones_page.dart';
import 'features/imagenes_redes/pages/imagenes_redes_page.dart';
import 'features/partido_en_vivo/pages/partido_en_vivo_page.dart';
import 'features/cuotas/pages/cuotas_page.dart';
import 'core/navigation/app_navigator.dart';
import 'core/notifications/services/push_notification_service.dart';
import 'features/auth/services/idioma_service.dart';
import 'features/auth/services/auth_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Informes de errores (Crashlytics): sin envío en debug ni si el usuario los ha desactivado en Ajustes.
  await InformesErrores.iniciar();

  // Necesario para que el calendario visual (table_calendar) pueda
  // pintar nombres de mes/día de la semana en es/en/ca sin lanzar
  // LocaleDataException.
  await initializeDateFormatting();

  final temaGuardado = await AppPreferences.obtenerTema();

  // Instalacion nueva: aun no hay idioma guardado (toda version anterior lo guardaba en el primer arranque).
  final instalacionNueva = !await AppPreferences.existeIdiomaGuardado();

  String idiomaInicial;

  if (await AppPreferences.existeIdiomaGuardado()) {
    // El usuario ya tiene una preferencia (elegida en Ajustes o detectada
    // en un arranque anterior): se respeta siempre, sin volver a detectar.
    idiomaInicial = await AppPreferences.obtenerIdioma();
  } else {
    // Primer arranque (app recién instalada, sin preferencia guardada):
    // se detecta el idioma del dispositivo y se fija para el futuro.
    final idiomaDispositivo =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode;

    switch (idiomaDispositivo) {
      case 'es':
        idiomaInicial = 'es';
        break;
      case 'ca':
        idiomaInicial = 'ca';
        break;
      default:
        idiomaInicial = 'en';
    }

    await AppPreferences.guardarIdioma(idiomaInicial);
  }

  // Quien actualiza desde una version anterior no ve la bienvenida.
  if (!instalacionNueva) {
    await AppPreferences.guardarBienvenidaHecha();
  }

  // El resto de la inicialización (notificaciones) se hace en SplashPage para no retrasar el primer frame.
  runApp(
    MutxamelCfApp(
      temaInicial: temaGuardado,
      idiomaInicial: idiomaInicial,
      instalacionNueva: instalacionNueva,
    ),
  );

  // La sesión guardada se restaura una vez, en segundo plano y sin bloquear la portada: así las pestañas que dependen de
  // ella (el juego) la tienen sin haber pasado por "Área Club". Un fallo de red no borra la sesión (FL-03).
  unawaited(AuthManager.restaurarSesion().catchError((_) => false));
}

class MutxamelCfApp extends StatefulWidget {
  final String temaInicial;
  final String idiomaInicial;

  /// Primer arranque de una instalacion nueva: se ve la bienvenida (y no la pantalla de avisos al arrancar).
  final bool instalacionNueva;

  const MutxamelCfApp({
    super.key,
    required this.temaInicial,
    required this.idiomaInicial,
    this.instalacionNueva = false,
  });

  @override
  State<MutxamelCfApp> createState() => _MutxamelCfAppState();
}

class _MutxamelCfAppState extends State<MutxamelCfApp>
    with WidgetsBindingObserver {
  late String _temaActual;
  late String _idiomaActual;

  @override
  void initState() {
    super.initState();

    _temaActual = widget.temaInicial;
    _idiomaActual = widget.idiomaInicial;

    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  // Al volver de segundo plano se vuelve a consultar la versión mínima.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ControlVersion.alReanudar();
    }
  }

  ThemeMode get _themeMode {
    switch (_temaActual) {
      case 'light':
        return ThemeMode.light;

      case 'dark':
        return ThemeMode.dark;

      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  Future<void> _cambiarTema(String tema) async {
    await AppPreferences.guardarTema(tema);

    if (!mounted) return;

    setState(() {
      _temaActual = tema;
    });
  }

  Future<void> _cambiarIdioma(String idioma) async {
    final anterior = _idiomaActual;

    await AppPreferences.guardarIdioma(idioma);

    if (!mounted) return;

    setState(() {
      _idiomaActual = idioma;
    });

    // Sin esperar y sin bloquear: el backend escribe los avisos en este idioma
    // y quien no tiene cuenta cambia de topic. Si el envío falla, se reintenta
    // en el siguiente arranque.
    unawaited(IdiomaService.alCambiarIdioma(idioma));
    unawaited(PushNotificationService.alCambiarIdioma(anterior, idioma));
    unawaited(InformesErrores.actualizarClaves());
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mutxamel C.F.',
      debugShowCheckedModeBanner: false,

      navigatorKey: AppNavigator.navigatorKey,

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      themeMode: _themeMode,

      locale: Locale(_idiomaActual),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
        GlobalCupertinoLocalizations.delegate,
      ],

      initialRoute: AppRoutes.splash,

      routes: {
        AppRoutes.splash: (context) => SplashPage(
          mostrarBienvenida: widget.instalacionNueva,
          ofrecerAvisos: !widget.instalacionNueva,
        ),
        AppRoutes.welcome: (context) => BienvenidaPage(
          idiomaActual: _idiomaActual,
          onIdiomaChanged: _cambiarIdioma,
        ),
        AppRoutes.public: (context) => const PublicShellPage(),

        AppRoutes.login: (context) => const LoginPage(),
        AppRoutes.club: (context) => const ClubPage(),
        AppRoutes.profile: (context) => const MiPerfilPage(),
        AppRoutes.players: (context) => const MisJugadoresPage(),
        AppRoutes.myMatches: (context) => const MisPartidosPage(),
        AppRoutes.myStandings: (context) => const MisClasificacionesPage(),
        AppRoutes.myCard: (context) =>
            const MisJugadoresPage(soloMiFicha: true),
        AppRoutes.calendar: (context) => const CalendarioPage(),
        AppRoutes.myTeams: (context) => const MisEquiposPage(),
        AppRoutes.moderation: (context) => const ModeracionPage(),
        // "Cuentas pendientes" ya es Usuarios; la ruta antigua se abre filtrada por Pendiente.
        AppRoutes.pendingAccounts: (context) =>
            const UsuariosAdminPage(estadoInicial: EstadoCuenta.pendiente),
        AppRoutes.users: (context) => const UsuariosAdminPage(),
        AppRoutes.ffcvUpload: (context) => const SubirDatosFfcvPage(),
        AppRoutes.appStatus: (context) => const EstadoAppPage(),
        AppRoutes.themes: (context) => const TemasAppPage(),
        AppRoutes.weekend: (context) => const FinDeSemanaPage(),
        AppRoutes.playerTracking: (context) => const SeguimientoJugadoresPage(),
        AppRoutes.rosterAllocation: (context) => const RepartoPage(),
        AppRoutes.holidays: (context) => const FestivosPage(),
        AppRoutes.schedules: (context) => const HorariosClubPage(),
        AppRoutes.trialPlayer: (context) => const AltaPruebaPage(),
        AppRoutes.invitations: (context) => const InvitacionesPage(),
        AppRoutes.continuity: (context) => const ContinuidadPage(),
        AppRoutes.settings: (context) => AjustesPage(
          temaActual: _temaActual,
          onTemaChanged: _cambiarTema,
          idiomaActual: _idiomaActual,
          onIdiomaChanged: _cambiarIdioma,
        ),
        AppRoutes.communication: (context) => const ComunicacionesPage(),
        AppRoutes.liveMatch: (context) => const PartidoEnVivoPage(),
        AppRoutes.socialImages: (context) => const ImagenesRedesPage(),
        AppRoutes.cuotas: (context) => const CuotasPage(),
        AppRoutes.familyRequests: (context) => const SolicitudesFamiliaPage(),
        AppRoutes.myFamilyRequest: (context) => const MiSolicitudFamiliaPage(),
        AppRoutes.askAnotherPlayer: (context) => const PedirAccesoJugadorPage(),
      },
    );
  }
}
