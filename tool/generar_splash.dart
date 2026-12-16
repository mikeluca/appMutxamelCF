// Genera las imagenes de la pantalla de arranque nativa (flutter_native_splash)
// a partir de los assets del club:
//
//   assets/images/splash_escudo.png          escudo a 180 x 220 pt (@4x: 720 x 880)
//   assets/images/splash_patrocinadores.png  3 logos a 328 x 65 pt (@4x: 1312 x 260)
//   assets/images/splash_android12.png       escudo para el circulo de Android 12+
//                                            (lienzo 1152 x 1152, circulo de 768)
//
// Uso (desde la raiz del repo):
//   dart run tool/generar_splash.dart
//   dart run flutter_native_splash:create
//
// Las medidas tienen que coincidir con SplashPage (lib/features/splash).
import 'dart:io';
import 'dart:math' as math;

import 'package:image/image.dart' as img;

const _escala = 4;
const _escudoAncho = 180 * _escala;
const _escudoAlto = 220 * _escala;
const _patrocinadoresAncho = 328 * _escala;
const _patrocinadoresAlto = 65 * _escala;
const _separacion = 10 * _escala;
const _android12Lienzo = 1152;
const _android12Circulo = 768;

void main() {
  final escudo = _cargar('assets/images/escudo.png');
  final recortado = _recortarATransparencia(escudo);

  // Escudo ajustado (contain) y centrado en 720 x 880.
  _guardar(
    'assets/images/splash_escudo.png',
    _ajustar(recortado, _escudoAncho, _escudoAlto),
  );

  // Patrocinadores: tercio del ancho cada uno, 10 pt entre ellos, contain
  // (sin recortar, igual que los pintaba la fila de SplashPage).
  final logos = [
    'assets/images/patrocinador_ud.png',
    'assets/images/patrocinador_frutas.png',
    'assets/images/patrocinador_ayto.png',
  ].map(_cargar).toList();
  final celda = (_patrocinadoresAncho - 2 * _separacion) / 3;
  final fila = img.Image(
    width: _patrocinadoresAncho,
    height: _patrocinadoresAlto,
    numChannels: 4,
  );
  for (var i = 0; i < logos.length; i++) {
    final x0 = i * (celda + _separacion);
    final ajustado = _ajustar(logos[i], celda.round(), _patrocinadoresAlto);
    img.compositeImage(fila, ajustado, dstX: x0.round(), dstY: 0);
  }
  _guardar('assets/images/splash_patrocinadores.png', fila);

  // Android 12+: el sistema recorta el icono con un circulo de 768 px dentro
  // de un lienzo de 1152. Se usa la mayor escala con la que ningun pixel
  // visible del escudo sale del circulo.
  _guardar(
    'assets/images/splash_android12.png',
    _enCirculo(recortado, _android12Lienzo, _android12Circulo),
  );
}

img.Image _cargar(String ruta) {
  final imagen = img.decodePng(File(ruta).readAsBytesSync());
  if (imagen == null) throw StateError('No se puede leer $ruta');
  return imagen.numChannels == 4 ? imagen : imagen.convert(numChannels: 4);
}

void _guardar(String ruta, img.Image imagen) {
  File(ruta).writeAsBytesSync(img.encodePng(imagen));
  stdout.writeln('$ruta  ${imagen.width} x ${imagen.height}');
}

/// Quita el margen transparente (alfa < 8) alrededor del dibujo.
img.Image _recortarATransparencia(img.Image src) {
  var minX = src.width, minY = src.height, maxX = -1, maxY = -1;
  for (final p in src) {
    if (p.a > 8) {
      minX = math.min(minX, p.x);
      maxX = math.max(maxX, p.x);
      minY = math.min(minY, p.y);
      maxY = math.max(maxY, p.y);
    }
  }
  if (maxX < 0) return src;
  return img.copyCrop(
    src,
    x: minX,
    y: minY,
    width: maxX - minX + 1,
    height: maxY - minY + 1,
  );
}

/// Lienzo transparente ancho x alto con [src] ajustado (contain) y centrado.
img.Image _ajustar(img.Image src, int ancho, int alto) {
  final k = math.min(ancho / src.width, alto / src.height);
  final w = (src.width * k).round();
  final h = (src.height * k).round();
  final escalada = img.copyResize(
    src,
    width: w,
    height: h,
    interpolation: img.Interpolation.cubic,
  );
  final lienzo = img.Image(width: ancho, height: alto, numChannels: 4);
  img.compositeImage(
    lienzo,
    escalada,
    dstX: ((ancho - w) / 2).round(),
    dstY: ((alto - h) / 2).round(),
  );
  return lienzo;
}

/// Escudo centrado en un lienzo cuadrado, lo mas grande posible sin salir de un
/// circulo de [diametro] px centrado en el lienzo.
img.Image _enCirculo(img.Image src, int lienzo, int diametro) {
  final cx = src.width / 2, cy = src.height / 2;
  var maxR = 0.0;
  for (final p in src) {
    if (p.a > 8) {
      final dx = p.x + 0.5 - cx, dy = p.y + 0.5 - cy;
      maxR = math.max(maxR, math.sqrt(dx * dx + dy * dy));
    }
  }
  final k = (diametro / 2) / maxR;
  final w = (src.width * k).round();
  final h = (src.height * k).round();
  final escalada = img.copyResize(
    src,
    width: w,
    height: h,
    interpolation: img.Interpolation.cubic,
  );
  final salida = img.Image(width: lienzo, height: lienzo, numChannels: 4);
  img.compositeImage(
    salida,
    escalada,
    dstX: ((lienzo - w) / 2).round(),
    dstY: ((lienzo - h) / 2).round(),
  );
  return salida;
}
