import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/nombre_rol.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../routing/app_routes.dart';
import '../../admin/services/admin_service.dart';
import '../../familia/pages/pedir_acceso_jugador_page.dart';
import '../../familia/pages/solicitudes_familia_page.dart';
import '../../familia/services/solicitud_familia_service.dart';
import '../../familia/widgets/tarjeta_solicitud_familia.dart';
import '../../../core/navigation/app_navigator.dart';
import '../../club/models/pendientes.dart';
import '../../club/services/pendientes_service.dart';
import '../../club/widgets/tarjeta_pendientes.dart';
import '../models/auth_user.dart';
import '../models/club_menu.dart';
import '../services/auth_manager.dart';
import '../services/comunicacion_service.dart';

class ClubPage extends StatefulWidget {
  /// Solo para tests: sustituye al servicio real del contador de moderación.
  final AdminService? adminService;

  /// Solo para tests: sustituye al servicio real de las solicitudes de familia.
  final SolicitudFamiliaService solicitudFamiliaService;

  /// Solo para tests: sustituye al servicio real de "Pendientes".
  final PendientesService pendientesService;

  const ClubPage({
    super.key,
    this.adminService,
    this.solicitudFamiliaService = const SolicitudFamiliaService(),
    this.pendientesService = const PendientesService(),
  });

  @override
  State<ClubPage> createState() => _ClubPageState();
}

class _ClubPageState extends State<ClubPage> {
  int _comunicacionesNoLeidas = 0;
  int _reportesPendientes = 0;
  int _solicitudesFamiliaPendientes = 0;

  /// "Pendientes": null mientras no se sabe (cargando, o si falla: la tarjeta no se muestra). Solo en memoria.
  List<GrupoPendiente>? _pendientes;
  int _peticionPendientes = 0;

  /// Quien puede tener algo por hacer: entrenadores, coordinación, administración y Redes sociales. Las cuentas solo de
  /// familia o jugador no ven la tarjeta.
  static bool _veTarjetaPendientes(AuthUser? usuario) =>
      usuario != null &&
      (usuario.tieneRol('ENTRENADOR') ||
          usuario.tieneRol('COORDINADOR') ||
          usuario.tieneRol('ADMIN_APP') ||
          usuario.tieneRol('RRSS'));

  Future<void> _cargarPendientes() async {
    final peticion = ++_peticionPendientes;

    if (!_veTarjetaPendientes(AuthManager.usuarioActual)) {
      if (_pendientes != null && mounted) setState(() => _pendientes = null);

      return;
    }

    List<GrupoPendiente>? lista;

    try {
      lista = await widget.pendientesService.obtener();
    } catch (_) {
      // Si falla, la tarjeta no se muestra y no se ve ningún error.
      lista = null;
    }

    if (!mounted || peticion != _peticionPendientes) return;

    setState(() => _pendientes = lista);
  }

  /// Abre un elemento de "Pendientes" con la navegación de los avisos y, al volver, se refresca.
  Future<void> _abrirPendiente(ElementoPendiente elemento) async {
    await AppNavigator.abrirPendiente(elemento);

    if (mounted) await _cargarPendientes();
  }

  /// "Ver todos": la pantalla completa de esa función.
  Future<void> _verTodosPendientes(GrupoPendiente grupo) async {
    final usuario = AuthManager.usuarioActual;
    final gestionGlobal =
        usuario?.tieneRol('COORDINADOR') == true ||
        usuario?.tieneRol('ADMIN_APP') == true;

    switch (grupo.codigo) {
      case GrupoPendiente.usuariosCaducadas:
        await AppNavigator.abrirUsuariosCaducadas();
      case GrupoPendiente.imagenesPrevia:
      case GrupoPendiente.imagenesResultados:
        if (grupo.elementos.isNotEmpty) {
          await AppNavigator.abrirPendiente(grupo.elementos.first);
        } else {
          await Navigator.pushNamed(context, AppRoutes.socialImages);
        }
      default:
        final ruta = switch (grupo.codigo) {
          GrupoPendiente.listasSinPasar => AppRoutes.myTeams,
          GrupoPendiente.convocatoriasSinPublicar =>
            gestionGlobal ? AppRoutes.weekend : AppRoutes.calendar,
          GrupoPendiente.resultadosPendientes =>
            gestionGlobal ? AppRoutes.weekend : AppRoutes.myMatches,
          GrupoPendiente.solicitudesFamilia => AppRoutes.familyRequests,
          GrupoPendiente.moderacion => AppRoutes.moderation,
          _ => AppRoutes.invitations,
        };

        await Navigator.pushNamed(context, ruta);
    }

    if (mounted) await _cargarPendientes();
  }

  @override
  void dispose() {
    AuthManager.cambios.removeListener(_cargarPendientes);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    // Al cambiar el usuario (o sus roles) se vuelve a decidir si hay tarjeta; se refresca al entrar en el Área Club.
    AuthManager.cambios.addListener(_cargarPendientes);
    _cargarPendientes();

    final usuario = AuthManager.usuarioActual;

    // Una cuenta sin roles (familia pendiente de aprobar) no ve comunicaciones ni nada privado: el backend lo rechaza.
    if (usuario != null &&
        usuario.roles.isNotEmpty &&
        !esSoloDirectoYRrss(usuario)) {
      _cargarContadorComunicaciones();
    }

    if (usuario?.tieneRol('ADMIN_APP') == true) {
      _cargarContadorModeracion();
    }

    if (_esRevisorDeSolicitudes(usuario?.roles ?? const [])) {
      _cargarContadorSolicitudesFamilia();
    }
  }

  /// Quien revisa las solicitudes de familia: coordinación, administradores y entrenadores (estos, solo las suyas).
  static bool _esRevisorDeSolicitudes(List<String> roles) =>
      roles.contains('COORDINADOR') ||
      roles.contains('ADMIN_APP') ||
      roles.contains('ENTRENADOR');

  Future<void> _cargarContadorSolicitudesFamilia() async {
    try {
      final cantidad = await widget.solicitudFamiliaService.contarPendientes();

      if (!mounted) return;

      setState(() => _solicitudesFamiliaPendientes = cantidad);
    } catch (_) {
      // Si falla el contador, la opción sigue funcionando sin él.
    }
  }

  Future<void> _abrirSolicitudesFamilia() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            SolicitudesFamiliaPage(servicio: widget.solicitudFamiliaService),
      ),
    );

    if (!mounted) return;

    unawaited(_cargarPendientes());

    await _cargarContadorSolicitudesFamilia();
  }

  Future<void> _abrirPedirAcceso() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PedirAccesoJugadorPage(servicio: widget.solicitudFamiliaService),
      ),
    );

    if (mounted) await _cargarPendientes();
  }

  Future<void> _cargarContadorModeracion() async {
    try {
      final cantidad = await (widget.adminService ?? AdminService())
          .contarReportesPendientes();

      if (!mounted) return;

      setState(() {
        _reportesPendientes = cantidad;
      });
    } catch (_) {
      // Si falla el contador, la opción sigue funcionando sin él.
    }
  }

  Future<void> _abrirModeracion() async {
    await Navigator.pushNamed(context, AppRoutes.moderation);

    if (!mounted) return;

    unawaited(_cargarPendientes());

    await _cargarContadorModeracion();
  }

  Future<void> _cargarContadorComunicaciones() async {
    try {
      final cantidad = await ComunicacionService.contarComunicacionesNoLeidas();

      if (!mounted) return;

      setState(() {
        _comunicacionesNoLeidas = cantidad;
      });
    } catch (_) {
      // Si falla el contador, no impedimos
      // que funcione el Área Club.
    }
  }

  Future<void> _abrirComunicaciones() async {
    await Navigator.pushNamed(context, AppRoutes.communication);

    if (!mounted) return;

    unawaited(_cargarPendientes());

    await _cargarContadorComunicaciones();
  }

  /// La pantalla de Cuotas (AppRoutes.cuotas / CuotasPage) sigue intacta
  /// para retomarla más adelante: de momento solo se deja de navegar a
  /// ella y se informa de que estará operativa próximamente.
  void _mostrarCuotasProximamente(BuildContext context) {
    final t = AppLocalizations.of(context);

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.clubPageFees),
        content: Text(t.clubPageFeesComingSoonMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.close),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(t.homeAreaClub), centerTitle: false),
      // Se reconstruye cuando cambia el usuario (p. ej. al aprobar el club una solicitud se recargan los roles).
      body: ValueListenableBuilder<int>(
        valueListenable: AuthManager.cambios,
        builder: (context, _, _) {
          final usuario = AuthManager.usuarioActual;
          final secciones = construirSeccionesClub(usuario);
          final sinRoles = usuario != null && usuario.roles.isEmpty;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _construirCabecera(context, usuario),

              // "Pendientes": solo para quien puede tener algo por hacer; si la petición falla, no se muestra.
              if (_veTarjetaPendientes(usuario) && _pendientes != null) ...[
                const SizedBox(height: 24),
                TarjetaPendientes(
                  grupos: _pendientes!,
                  onAbrirElemento: _abrirPendiente,
                  onVerTodos: _verTodosPendientes,
                ),
              ],

              // Una cuenta sin roles solo ve el estado de su solicitud.
              if (sinRoles) ...[
                const SizedBox(height: 24),
                TarjetaSolicitudFamilia(
                  servicio: widget.solicitudFamiliaService,
                  onPedirAcceso: _abrirPedirAcceso,
                ),
              ],

              for (final seccion in secciones)
                ..._construirSeccion(context, seccion),

              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }

  String _tituloSeccion(AppLocalizations t, SeccionClubId id) {
    switch (id) {
      case SeccionClubId.club:
        return t.clubPageSectionClub;
      case SeccionClubId.jugador:
        return t.clubSectionPlayer;
      case SeccionClubId.familia:
        return t.clubSectionFamily;
      case SeccionClubId.entrenador:
        return t.clubSectionCoach;
      case SeccionClubId.coordinacion:
        return t.clubSectionCoordination;
      case SeccionClubId.administracion:
        return t.clubSectionAdministration;
      case SeccionClubId.retransmision:
        return t.clubSectionBroadcast;
      case SeccionClubId.cuenta:
        return t.clubPageSectionAccount;
    }
  }

  List<Widget> _construirSeccion(BuildContext context, SeccionClub seccion) {
    final t = AppLocalizations.of(context);

    return [
      const SizedBox(height: 30),

      Text(
        _tituloSeccion(t, seccion.id),
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 12),

      for (var i = 0; i < seccion.opciones.length; i++) ...[
        if (i > 0) const SizedBox(height: 12),
        _construirOpcionClub(context, seccion.opciones[i]),
      ],
    ];
  }

  /// Abre la pantalla de la opción y, al volver, refresca "Pendientes".
  Future<void> _navegar(OpcionClub opcion) async {
    await Navigator.pushNamed(context, rutaDeOpcionClub(opcion)!);

    if (mounted) await _cargarPendientes();
  }

  Widget _construirOpcionClub(BuildContext context, OpcionClub opcion) {
    final t = AppLocalizations.of(context);
    final usuario = AuthManager.usuarioActual;
    final esGestionGlobal =
        usuario?.tieneRol('COORDINADOR') == true ||
        usuario?.tieneRol('ADMIN_APP') == true;

    switch (opcion) {
      case OpcionClub.comunicaciones:
        return _construirOpcionComunicaciones(context);
      case OpcionClub.calendario:
        return _construirOpcion(
          context,
          icono: Icons.event_note_outlined,
          titulo: t.clubPageCalendar,
          descripcion: t.clubPageCalendarDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.partidos:
        return _construirOpcion(
          context,
          icono: Icons.calendar_month_outlined,
          titulo: esGestionGlobal ? t.allMatchesTitle : t.clubPageMyMatches,
          descripcion: t.clubPageMyMatchesDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.clasificaciones:
        return _construirOpcion(
          context,
          icono: Icons.leaderboard_outlined,
          titulo: esGestionGlobal ? t.allStandingsTitle : t.clubPageMyStandings,
          descripcion: esGestionGlobal
              ? t.clubPageAllStandingsDesc
              : t.clubPageMyStandingsDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.miFicha:
        return _construirOpcion(
          context,
          icono: Icons.badge_outlined,
          titulo: t.clubPageMyCard,
          descripcion: t.clubPageMyCardDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.misJugadores:
        return _construirOpcion(
          context,
          icono: Icons.sports_soccer,
          titulo: t.clubPageMyPlayers,
          descripcion: t.clubPageMyPlayersDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.cuotas:
        return _construirOpcion(
          context,
          icono: Icons.payments_outlined,
          titulo: t.clubPageFees,
          descripcion: t.clubPageFeesComingSoonDesc,
          onTap: () => _mostrarCuotasProximamente(context),
        );
      case OpcionClub.misEquipos:
      case OpcionClub.todosLosEquipos:
        return _construirOpcion(
          context,
          icono: Icons.groups_outlined,
          titulo: opcion == OpcionClub.todosLosEquipos
              ? t.allTeamsTitle
              : t.clubPageMyTeams,
          descripcion: t.clubPageMyTeamsDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.finDeSemana:
        return _construirOpcion(
          context,
          icono: Icons.dashboard_outlined,
          titulo: t.clubPageWeekend,
          descripcion: t.clubPageWeekendDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.seguimientoJugadores:
        return _construirOpcion(
          context,
          icono: Icons.report_problem_outlined,
          titulo: t.clubPagePlayerTracking,
          descripcion: t.clubPagePlayerTrackingDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.repartoEquipos:
        return _construirOpcion(
          context,
          icono: Icons.swap_horiz_outlined,
          titulo: t.clubPageRoster,
          descripcion: t.clubPageRosterDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.horarios:
        return _construirOpcion(
          context,
          icono: Icons.schedule_outlined,
          titulo: t.clubPageSchedules,
          descripcion: t.clubPageSchedulesDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.festivos:
        return _construirOpcion(
          context,
          icono: Icons.event_available_outlined,
          titulo: t.clubPageHolidays,
          descripcion: t.clubPageHolidaysDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.altaPrueba:
        return _construirOpcion(
          context,
          icono: Icons.person_add_alt_outlined,
          titulo: t.clubPageTrial,
          descripcion: t.clubPageTrialDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.invitaciones:
        return _construirOpcion(
          context,
          icono: Icons.group_add_outlined,
          titulo: t.clubPageInvitations,
          descripcion: t.clubPageInvitationsDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.moderacion:
        return _construirOpcion(
          context,
          icono: Icons.shield_outlined,
          titulo: t.clubPageModeration,
          descripcion: t.clubPageModerationDesc,
          contador: _reportesPendientes,
          onTap: _abrirModeracion,
        );
      case OpcionClub.usuarios:
        return _construirOpcion(
          context,
          icono: Icons.manage_accounts_outlined,
          titulo: t.clubPageUsers,
          descripcion: t.clubPageUsersDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.temas:
        return _construirOpcion(
          context,
          icono: Icons.palette_outlined,
          titulo: t.clubPageThemes,
          descripcion: t.clubPageThemesDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.subirDatosFfcv:
        return _construirOpcion(
          context,
          icono: Icons.upload_file_outlined,
          titulo: t.clubPageFfcvUpload,
          descripcion: t.clubPageFfcvUploadDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.estadoApp:
        return _construirOpcion(
          context,
          icono: Icons.insights_outlined,
          titulo: t.clubPageAppStatus,
          descripcion: t.clubPageAppStatusDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.partidoEnDirecto:
        return _construirOpcion(
          context,
          icono: Icons.campaign_outlined,
          titulo: t.clubPageLiveMatch,
          descripcion: t.clubPageLiveMatchDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.imagenesRedes:
        return _construirOpcion(
          context,
          icono: Icons.photo_library_outlined,
          titulo: t.clubPageSocialImages,
          descripcion: t.clubPageSocialImagesDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.solicitudesFamilia:
        return _construirOpcion(
          context,
          icono: Icons.family_restroom_outlined,
          titulo: t.familyRequestsTitle,
          descripcion: t.familyRequestsDesc,
          contador: _solicitudesFamiliaPendientes,
          onTap: _abrirSolicitudesFamilia,
        );
      case OpcionClub.pedirAccesoJugador:
        return _construirOpcion(
          context,
          icono: Icons.person_add_alt_1_outlined,
          titulo: t.familyAskAnotherPlayer,
          descripcion: t.familyAskAnotherPlayerDesc,
          onTap: _abrirPedirAcceso,
        );
      case OpcionClub.miPerfil:
        return _construirOpcion(
          context,
          icono: Icons.person_outline,
          titulo: t.clubPageMyProfile,
          descripcion: t.clubPageMyProfileDesc,
          onTap: () => _navegar(opcion),
        );
      case OpcionClub.cerrarSesion:
        return Padding(
          padding: const EdgeInsets.only(top: 18),
          child: OutlinedButton.icon(
            onPressed: () async {
              await AuthManager.cerrarSesion();

              if (!context.mounted) return;

              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.public,
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: Text(t.clubPageLogout),
          ),
        );
    }
  }

  Widget _construirOpcionComunicaciones(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: _abrirComunicaciones,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.azul.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.notifications_none,
                  color: Theme.of(context).colorScheme.primary,
                  size: 25,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context).clubPageCommunications,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppLocalizations.of(context).clubPageCommunicationsDesc,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              if (_comunicacionesNoLeidas > 0) ...[
                const SizedBox(width: 8),
                _construirBurbuja(context, _comunicacionesNoLeidas),
                const SizedBox(width: 8),
              ],

              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _construirBurbuja(BuildContext context, int cantidad) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
      decoration: BoxDecoration(
        color: AppColors.dorado,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        cantidad > 99 ? '99+' : '$cantidad',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _construirCabecera(BuildContext context, dynamic usuario) {
    final nombre = (usuario?.nombre as String?)?.trim().isNotEmpty == true
        ? usuario.nombre as String
        : usuario?.email ?? AppLocalizations.of(context).clubPageDefaultMember;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.azulOscuro,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: const BoxDecoration(
              color: AppColors.blancoCalido,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              size: 34,
              color: AppColors.azulOscuro,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context).homeAreaClub,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),

                const SizedBox(height: 4),

                Text(
                  nombre,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),

                if (usuario != null && usuario.roles.isNotEmpty) ...[
                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final rol in usuario.roles)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            nombreDeRol(AppLocalizations.of(context), rol),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirOpcion(
    BuildContext context, {
    required IconData icono,
    required String titulo,
    required String descripcion,
    required VoidCallback onTap,
    int contador = 0,
  }) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.azul.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icono,
                  color: Theme.of(context).colorScheme.primary,
                  size: 25,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titulo,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      descripcion,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              if (contador > 0) ...[
                const SizedBox(width: 8),
                _construirBurbuja(context, contador),
                const SizedBox(width: 8),
              ],

              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
