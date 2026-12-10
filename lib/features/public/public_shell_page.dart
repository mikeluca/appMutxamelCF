import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/app_localizations.dart';
import '../fanzone/audio/reproductor_club.dart';
import '../club/pages/club_info_page.dart';
import '../home/home_page.dart';
import '../matches/pages/matches_page.dart';
import '../juego/estado_mutxigol.dart';
import '../juego/models/juego_modelos.dart';
import '../juego/pages/mutxigol_page.dart';
import '../store/pages/store_page.dart';

class PublicShellPage extends StatefulWidget {
  /// Las pestañas (en este orden: Inicio, Fan Zone, Partidos, Tienda, Club). Solo se pasan en los tests, para no
  /// levantar pantallas que necesitan red o WebView; sin ellas, las de siempre.
  @visibleForTesting
  final List<Widget>? paginas;

  const PublicShellPage({super.key, this.paginas});

  @override
  State<PublicShellPage> createState() => _PublicShellPageState();
}

class _PublicShellPageState extends State<PublicShellPage> {
  int _currentIndex = 0;

  final GlobalKey<HomePageState> _homeKey = GlobalKey<HomePageState>();

  /// Si la portada es la pestaña visible: mientras no lo es, no se actualiza el partido en juego.
  final ValueNotifier<bool> _homeVisible = ValueNotifier<bool>(true);

  late final List<Widget> _pages;

  @override
  void dispose() {
    _homeVisible.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    _pages =
        widget.paginas ??
        [
          HomePage(key: _homeKey, visible: _homeVisible),
          const MutxigolPage(),
          const MatchesPage(),
          const StorePage(),
          const ClubInfoPage(),
        ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // true para que el contenido se vea alrededor/detrás de la barra
      // flotante al hacer scroll. El Scaffold suma la altura de la barra
      // al MediaQuery.padding.bottom del body, y cada página lo añade al
      // padding inferior de su scroll para que el final no quede tapado
      // (p.ej. el botón "Crear pedido" de la Tienda).
      extendBody: true,

      body: IndexedStack(index: _currentIndex, children: _pages),

      bottomNavigationBar: _buildFloatingNavigationBar(),
    );
  }

  void _seleccionar(int index) {
    // Al cambiar de pestaña la canción del club se pausa (y no se reanuda sola al volver).
    if (index != _currentIndex) ReproductorClub.pausar();

    setState(() {
      _currentIndex = index;
    });

    _homeVisible.value = index == 0;

    if (index == 0) {
      _homeKey.currentState?.actualizarContadorNotificaciones();
    }
  }

  // Barra propia en lugar de NavigationBar: esta fuerza una altura mínima
  // y su propio SafeArea, y quedaba más alta que icono + texto. Aquí la
  // altura es exactamente la del contenido.
  Widget _buildFloatingNavigationBar() {
    final t = AppLocalizations.of(context);

    final items = <(Widget, Widget, String)>[
      (const Icon(Icons.home_outlined), const Icon(Icons.home), t.navHome),
      // La pestaña de la Fan Zone lleva la cara de Mutxigol (con la equipación elegida) recortada en círculo.
      (
        const _CaraMutxigol(seleccionada: false),
        const _CaraMutxigol(seleccionada: true),
        t.navGame,
      ),
      (
        const Icon(Icons.sports_soccer_outlined),
        const Icon(Icons.sports_soccer),
        t.navMatches,
      ),
      (
        const Icon(Icons.storefront_outlined),
        const Icon(Icons.storefront),
        t.navStore,
      ),
      (const Icon(Icons.info_outline), const Icon(Icons.info), t.navClub),
    ];

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Material(
          elevation: 8,
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.76),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                for (var i = 0; i < items.length; i++)
                  Expanded(
                    child: _NavItem(
                      icono: items[i].$1,
                      iconoSeleccionado: items[i].$2,
                      etiqueta: items[i].$3,
                      seleccionado: i == _currentIndex,
                      onTap: () => _seleccionar(i),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icono,
    required this.iconoSeleccionado,
    required this.etiqueta,
    required this.seleccionado,
    required this.onTap,
  });

  final Widget icono;
  final Widget iconoSeleccionado;
  final String etiqueta;
  final bool seleccionado;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).navigationBarTheme;
    final estiloEtiqueta = theme.labelTextStyle?.resolve({
      if (seleccionado) WidgetState.selected,
    });

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 32,
            decoration: BoxDecoration(
              color: seleccionado ? theme.indicatorColor : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: seleccionado ? iconoSeleccionado : icono,
          ),
          const SizedBox(height: 4),
          Text(
            etiqueta,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: estiloEtiqueta,
          ),
        ],
      ),
    );
  }
}

/// La cara de Mutxigol en pequeño, recortada en círculo, como icono de su pestaña. Si la imagen no carga, un icono de
/// juego.
class _CaraMutxigol extends StatelessWidget {
  const _CaraMutxigol({required this.seleccionada});

  final bool seleccionada;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;

    return ValueListenableBuilder<Equipacion>(
      valueListenable: EstadoMutxigol.equipacion,
      builder: (context, equipacion, _) => Center(
        child: Container(
          key: const ValueKey('icono-mutxigol'),
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: seleccionada ? colores.primary : Colors.transparent,
              width: 2,
            ),
          ),
          child: ClipOval(
            child: Image.asset(
              ImagenesMutxigol.pose(equipacion, PoseMutxigol.cara),
              fit: BoxFit.cover,
              gaplessPlayback: true,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.sports_esports, size: 22),
            ),
          ),
        ),
      ),
    );
  }
}
