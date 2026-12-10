import 'package:flutter/foundation.dart';

import 'reproductor_cancion.dart';
import 'reproductor_just_audio.dart';

/// El único reproductor de toda la app: si ya existe se reutiliza, no se crea otro. Solo suena con la app abierta:
/// quien cambie de pestaña, entre en una partida o abra otra app llama a [pausar]; nada se reanuda solo.
class ReproductorClub {
  ReproductorClub._();

  /// Cómo se crea el reproductor; los tests ponen uno falso.
  @visibleForTesting
  static ReproductorCancion Function() fabrica = ReproductorJustAudio.new;

  static ReproductorCancion? _instancia;

  /// El reproductor (se crea la primera vez que se pide).
  static ReproductorCancion obtener() => _instancia ??= fabrica();

  /// Pausa la canción si suena. Sin reproductor creado no hace nada (y no lo crea).
  static Future<void> pausar() async => _instancia?.pausar();

  /// Libera el reproductor: al cerrar la sesión o al salir de la app. El siguiente [obtener] crea uno nuevo.
  static Future<void> liberar() async {
    final reproductor = _instancia;

    _instancia = null;
    await reproductor?.liberar();
  }

  @visibleForTesting
  static void reiniciar() {
    _instancia = null;
    fabrica = ReproductorJustAudio.new;
  }
}
