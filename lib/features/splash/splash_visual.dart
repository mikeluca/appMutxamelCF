import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/version/tema_arranque.dart';
import '../../l10n/gen/app_localizations.dart';
import 'splash_page.dart' show SplashMedidas;
import 'temas/saludo_tema.dart';
import 'temas/tema_arranque_capa.dart';
import 'temas/tema_navidad.dart' show GorroNavidad;

/// Lo que se ve en la pantalla de arranque: escudo, texto que se escribe, saludo y adornos de la época, indicador y
/// patrocinadores. Lo usan el arranque real ([SplashPage]) y la vista previa de los temas del panel de administración,
/// así que lo que se previsualiza es exactamente lo que verá la gente.
class SplashVisual extends StatelessWidget {
  /// El tema con adornos ([TemaArranque.ninguno] = el arranque de siempre).
  final TemaArranque tema;

  /// El día de hoy (el año de Año Nuevo).
  final DateTime hoy;

  /// La animación única del splash (0 a 1 en [SplashMedidas.animacion]).
  final Animation<double> animacion;

  const SplashVisual({
    super.key,
    required this.tema,
    required this.hoy,
    required this.animacion,
  });

  @override
  Widget build(BuildContext context) {
    final margenSistema = MediaQuery.viewPaddingOf(context).bottom;
    final tagline = AppLocalizations.of(context).splashTagline;

    return Scaffold(
      backgroundColor: AppColors.azul,
      // Sin SafeArea: la pantalla nativa centra el escudo en la pantalla entera.
      body: LayoutBuilder(
        builder: (context, constraints) {
          final reducir = MediaQuery.disableAnimationsOf(context);
          final saludo = saludoDeTema(AppLocalizations.of(context), tema, hoy);

          return Stack(
            fit: StackFit.expand,
            children: [
              // ADORNOS DE LA ÉPOCA: debajo de todo (el escudo no cambia de sitio ni de tamaño; solo en Navidad lleva el gorro). Solo se pinta la capa, no la página.
              if (tema != TemaArranque.ninguno)
                Positioned.fill(
                  child: _Aparece(
                    key: const Key('tema_arranque_aparece'),
                    reducir: reducir,
                    child: TemaArranqueCapa(tema: tema, hoy: hoy),
                  ),
                ),
              AnimatedBuilder(
                animation: animacion,
                builder: (context, _) {
                  final ms =
                      animacion.value * SplashMedidas.animacion.inMilliseconds;
                  return Stack(
                    children: [
                      // ESCUDO: en el centro exacto de la pantalla; el latido
                      // escala desde su centro y no mueve nada más.
                      Center(
                        child: Transform.scale(
                          scale: SplashMedidas.escalaLatido(ms),
                          // Sin recorte: en Navidad el gorro se sale por arriba del recuadro del escudo.
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Image.asset(
                                'assets/images/splash_escudo.png',
                                key: const Key('splash_escudo'),
                                width: SplashMedidas.escudoAncho,
                                height: SplashMedidas.escudoAlto,
                                fit: BoxFit.contain,
                                filterQuality: FilterQuality.high,
                              ),
                              // SOLO en Navidad: el gorro de Papá Noel, dentro del mismo Transform.scale (late con el
                              // escudo). No cambia ni el sitio ni el tamaño de la imagen del escudo.
                              if (tema == TemaArranque.navidad)
                                Positioned(
                                  left: 0,
                                  top: 0,
                                  width: SplashMedidas.escudoAncho,
                                  height: SplashMedidas.escudoAlto,
                                  child: IgnorePointer(
                                    child: ExcludeSemantics(
                                      child: _Aparece(
                                        key: const Key('tema_gorro_aparece'),
                                        reducir: reducir,
                                        child: const GorroNavidad(),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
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
                            // El saludo de la época va en el hueco de siempre (no mueve el escudo ni el indicador).
                            SizedBox(
                              height: SplashMedidas.separacionIndicador,
                              width: double.infinity,
                              child: saludo == null
                                  ? null
                                  : _Aparece(
                                      reducir: reducir,
                                      child: _SaludoTema(texto: saludo),
                                    ),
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
              ),
            ],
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

/// Fundido de entrada de los adornos y del saludo (400 ms). Con "reducir movimiento" salen ya del todo visibles.
class _Aparece extends StatelessWidget {
  const _Aparece({super.key, required this.reducir, required this.child});

  final bool reducir;
  final Widget child;

  static const Duration duracion = Duration(milliseconds: 400);

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: reducir ? 1 : 0, end: 1),
      duration: reducir ? Duration.zero : duracion,
      curve: Curves.easeOut,
      builder: (context, valor, hijo) => Opacity(opacity: valor, child: hijo),
      child: child,
    );
  }
}

/// El saludo de la época: una línea, centrada, que se reduce para caber (nunca se corta).
class _SaludoTema extends StatelessWidget {
  const _SaludoTema({required this.texto});

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          texto,
          key: const Key('tema_arranque_saludo'),
          maxLines: 1,
          softWrap: false,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.dorado,
            fontSize: 17,
            fontWeight: FontWeight.w700,
            shadows: [Shadow(color: Colors.black38, blurRadius: 4)],
          ),
        ),
      ),
    );
  }
}
