import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../ficha_partido/models/ficha_partido_model.dart';
import '../../ficha_partido/models/reloj_directo.dart';
import '../models/momentos_partido.dart';
import 'visibilidad_en_pantalla.dart';

/// Crea el temporizador de la marca del minuto actual; los tests lo sustituyen.
typedef CrearTemporizadorMarca =
    Timer Function(Duration intervalo, void Function(Timer) alTic);

/// La barra de momentos del partido: una línea de 0 a 2·minutosParte (marcas en 0, la mitad con "DESC." y el final)
/// con un balón en el minuto de cada gol. Los del equipo local van arriba y los del visitante abajo; el color dice de
/// quién es (azul del club para el Mutxamel, gris para el rival). Las tarjetas y los cambios no salen aquí (están en la
/// lista de eventos). En directo lleva una marca del minuto actual con el reloj que avanza. Tocar un balón muestra un
/// globo con el detalle.
///
/// Los goles cercanos del mismo equipo se ponen uno al lado del otro y, si no caben, en una segunda fila más alejada
/// de la línea: nunca se montan entre sí ni tapan la línea o las etiquetas (que van debajo de todo).
///
/// Sin goles con minuto no se muestra. Dibujada solo con widgets, sin imágenes externas.
class BarraMomentos extends StatelessWidget {
  final FichaPartido ficha;

  /// Solo para tests: la hora del móvil y el temporizador de la marca del minuto actual.
  final DateTime Function()? ahora;
  final CrearTemporizadorMarca? crearTemporizador;

  const BarraMomentos({
    super.key,
    required this.ficha,
    this.ahora,
    this.crearTemporizador,
  });

  /// Diámetro del balón y separaciones (en píxeles lógicos).
  static const double _tamanoIcono = 18;
  static const double _hueco = 3;
  static const double _pasoFila = _tamanoIcono + 2;
  static const double _separacionLinea = 6;

  @override
  Widget build(BuildContext context) {
    final cabecera = ficha.cabecera;
    final minutosParte = cabecera.minutosParte;

    final momentos = colocarMomentos(
      ficha.eventos,
      minutosParte: minutosParte,
      mutxamelEsLocal: cabecera.mutxamelEsLocal,
      fase: cabecera.reloj?.fase,
    );

    if (momentos.isEmpty) return const SizedBox.shrink();

    final t = AppLocalizations.of(context);
    final tema = Theme.of(context);
    final colors = tema.colorScheme;
    final oscuro = tema.brightness == Brightness.dark;
    final total = minutosParte * 2;
    final reloj = cabecera.reloj;

    // Azul del club (más claro en oscuro para que se lea) y gris para el rival.
    final colorNuestro = oscuro ? const Color(0xFF64B5F6) : AppColors.azul;
    final colorRival = oscuro
        ? const Color(0xFFB0B7BF)
        : const Color(0xFF6B7178);

    // Con letra grande las etiquetas crecen: se deja sitio.
    final escala = MediaQuery.textScalerOf(context).scale(1.0).clamp(1.0, 2.0);
    final alturaEtiquetas = 22.0 * escala;

    return Semantics(
      container: true,
      label: t.momentsBarLabel,
      child: Padding(
        key: const ValueKey('barra-momentos'),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        child: LayoutBuilder(
          builder: (context, restricciones) {
            final ancho = restricciones.maxWidth;

            // Cada lado reparte sus goles con el ancho real.
            final posiciones = <int, PosicionIcono>{};

            for (final arriba in const [true, false]) {
              final lado = momentos.where((m) => m.arriba == arriba).toList()
                ..sort((a, b) => a.fraccion.compareTo(b.fraccion));

              final reparto = repartirIconos(
                [for (final m in lado) m.fraccion * ancho],
                ancho: ancho,
                diametro: _tamanoIcono,
                hueco: _hueco,
              );

              for (var k = 0; k < lado.length; k++) {
                posiciones[lado[k].indice] = reparto[k];
              }
            }

            int filas(bool arriba) {
              var mayor = -1;

              for (final m in momentos.where((m) => m.arriba == arriba)) {
                if (posiciones[m.indice]!.fila > mayor) {
                  mayor = posiciones[m.indice]!.fila;
                }
              }

              return mayor + 1;
            }

            final filasArriba = filas(true);
            final filasAbajo = filas(false);

            // Sin goles en un lado no se deja hueco de más (solo lo de las marcas de la línea).
            final zonaArriba = filasArriba == 0
                ? 10.0
                : _separacionLinea + filasArriba * _pasoFila - 1;
            final zonaAbajo = filasAbajo == 0
                ? 10.0
                : _separacionLinea + filasAbajo * _pasoFila - 1;

            // El reloj de la marca del minuto actual ocupa la parte de arriba.
            final extraReloj = reloj != null ? 18.0 : 0.0;
            final yLinea = extraReloj + zonaArriba;
            final yEtiquetas = yLinea + zonaAbajo + 2;
            final alto = yEtiquetas + alturaEtiquetas;

            return SizedBox(
              height: alto,
              width: ancho,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // La línea central y sus tres marcas.
                  Positioned(
                    left: 0,
                    right: 0,
                    top: yLinea - 1,
                    child: Container(height: 3, color: colors.outlineVariant),
                  ),
                  for (final fraccion in const [0.0, 0.5, 1.0])
                    Positioned(
                      left: (fraccion * ancho - 1).clamp(0, ancho - 2),
                      top: yLinea - 8,
                      child: Container(
                        width: 2,
                        height: 17,
                        color: colors.outline,
                      ),
                    ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: yEtiquetas,
                    height: alturaEtiquetas,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        _Etiqueta(
                          x: 0,
                          ancho: ancho,
                          alineacion: Alignment.centerLeft,
                          texto: "0'",
                        ),
                        _Etiqueta(
                          x: ancho / 2,
                          ancho: ancho,
                          alineacion: Alignment.center,
                          texto: t.momentsHalftimeShort,
                          clave: 'momentos-mitad',
                        ),
                        _Etiqueta(
                          x: ancho,
                          ancho: ancho,
                          alineacion: Alignment.centerRight,
                          texto: "$total'",
                          clave: 'momentos-final',
                        ),
                      ],
                    ),
                  ),
                  for (final momento in momentos)
                    Positioned(
                      key: ValueKey('momento-${momento.indice}'),
                      left: posiciones[momento.indice]!.x - _tamanoIcono / 2,
                      top: momento.arriba
                          ? yLinea -
                                _separacionLinea -
                                _tamanoIcono -
                                posiciones[momento.indice]!.fila * _pasoFila
                          : yLinea +
                                1 +
                                _separacionLinea +
                                posiciones[momento.indice]!.fila * _pasoFila,
                      width: _tamanoIcono,
                      height: _tamanoIcono,
                      child: Tooltip(
                        message: _detalle(t, momento.evento),
                        triggerMode: TooltipTriggerMode.tap,
                        showDuration: const Duration(seconds: 3),
                        child: _Balon(
                          color: momento.evento.esNuestro
                              ? colorNuestro
                              : colorRival,
                          penalti: momento.evento.penalti,
                        ),
                      ),
                    ),
                  if (reloj != null)
                    _MarcaMinutoActual(
                      reloj: reloj,
                      minutosParte: minutosParte,
                      ancho: ancho,
                      alto: yLinea + zonaAbajo - 4,
                      ahora: ahora,
                      crearTemporizador: crearTemporizador,
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// El globo: "17' Jugador", "24' Jugador (p)", "60' Gol del rival · Dorsal 9".
  static String _detalle(AppLocalizations t, EventoFicha e) {
    final minuto = e.minuto == null ? '' : "${e.minuto}' ";
    final penalti = e.penalti ? ' (p)' : '';

    if (e.tipo == EventoFicha.golFavor) {
      return '$minuto${e.jugador ?? t.fichaGoal}$penalti';
    }

    return '$minuto${t.fichaGoalAgainst}'
        '${e.dorsalRival == null ? '' : ' · ${t.fichaDorsal(e.dorsalRival.toString())}'}'
        '$penalti';
  }
}

/// El balón de un gol: del color de su equipo y, si fue de penalti, con una "P" pequeña en la esquina.
class _Balon extends StatelessWidget {
  final Color color;
  final bool penalti;

  const _Balon({required this.color, required this.penalti});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: Icon(
            Icons.sports_soccer,
            size: BarraMomentos._tamanoIcono,
            color: color,
          ),
        ),
        if (penalti)
          Positioned(
            right: -3,
            bottom: -4,
            child: Text(
              'P',
              key: const ValueKey('momento-penalti'),
              style: TextStyle(
                fontSize: 8,
                height: 1,
                fontWeight: FontWeight.w900,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
      ],
    );
  }
}

class _Etiqueta extends StatelessWidget {
  final double x;
  final double ancho;
  final Alignment alineacion;
  final String texto;
  final String? clave;

  const _Etiqueta({
    required this.x,
    required this.ancho,
    required this.alineacion,
    required this.texto,
    this.clave,
  });

  @override
  Widget build(BuildContext context) {
    const caja = 56.0;
    final izquierda = alineacion == Alignment.centerLeft
        ? 0.0
        : alineacion == Alignment.centerRight
        ? ancho - caja
        : x - caja / 2;

    return Positioned(
      left: izquierda,
      width: caja,
      top: 0,
      bottom: 0,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: alineacion,
        child: Text(
          texto,
          key: clave == null ? null : ValueKey(clave),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

/// La marca vertical del minuto actual con el reloj que avanza (repintada cada segundo con un temporizador local que
/// solo corre con la app en primer plano y la pantalla a la vista). En el descanso se queda en la mitad.
class _MarcaMinutoActual extends StatefulWidget {
  final RelojDirecto reloj;
  final int minutosParte;
  final double ancho;
  final double alto;
  final DateTime Function()? ahora;
  final CrearTemporizadorMarca? crearTemporizador;

  const _MarcaMinutoActual({
    required this.reloj,
    required this.minutosParte,
    required this.ancho,
    required this.alto,
    this.ahora,
    this.crearTemporizador,
  });

  @override
  State<_MarcaMinutoActual> createState() => _MarcaMinutoActualState();
}

class _MarcaMinutoActualState extends State<_MarcaMinutoActual>
    with WidgetsBindingObserver, VisibilidadEnPantalla<_MarcaMinutoActual> {
  Timer? _temporizador;

  DateTime _ahora() => (widget.ahora ?? DateTime.now)();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sincronizar();
  }

  @override
  void didUpdateWidget(_MarcaMinutoActual anterior) {
    super.didUpdateWidget(anterior);
    _sincronizar();
  }

  @override
  void alCambiarVisibilidad() {
    if (enPantalla && mounted) setState(() {});

    _sincronizar();
  }

  void _sincronizar() {
    final debeCorrer = !widget.reloj.enDescanso && enPantalla;

    if (debeCorrer && _temporizador == null) {
      final crear = widget.crearTemporizador ?? Timer.periodic;

      _temporizador = crear(const Duration(seconds: 1), (_) {
        if (mounted) setState(() {});
      });
    } else if (!debeCorrer) {
      _temporizador?.cancel();
      _temporizador = null;
    }
  }

  @override
  void dispose() {
    _temporizador?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.minutosParte * 2;
    final tiempo = widget.reloj.tiempo(_ahora());

    // En el descanso, en la mitad; en juego, en su minuto sin salirse de la barra.
    final minutos = tiempo == null
        ? widget.minutosParte.toDouble()
        : (tiempo.inMilliseconds / 60000).clamp(0, total).toDouble();

    final texto = tiempo == null
        ? AppLocalizations.of(context).momentsHalftimeShort
        : (widget.reloj.texto(_ahora()) ?? '');

    const caja = 52.0;
    final x = (minutos / total) * widget.ancho;
    final izquierda = (x - caja / 2).clamp(0.0, widget.ancho - caja);
    final color = Theme.of(context).colorScheme.error;

    return Positioned(
      key: const ValueKey('marca-minuto-actual'),
      left: izquierda,
      width: caja,
      top: 0,
      height: widget.alto + 4,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                texto,
                key: const ValueKey('marca-minuto-texto'),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onError,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment(((x - izquierda) / caja) * 2 - 1, 0),
              child: Container(width: 2, color: color),
            ),
          ),
        ],
      ),
    );
  }
}
