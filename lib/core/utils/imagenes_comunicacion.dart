import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';

import 'selector_ficheros.dart';

/// Una imagen lista para adjuntar a una comunicación: ya reducida y como máximo de 8 MB. Solo vive en memoria hasta
/// enviarla.
class ImagenAdjunta {
  final String nombre;
  final Uint8List bytes;

  const ImagenAdjunta({required this.nombre, required this.bytes});
}

/// La imagen no se puede leer (no es una imagen, está estropeada o el móvil no sabe decodificar ese formato).
class ImagenNoLegibleException implements Exception {
  const ImagenNoLegibleException();
}

/// La imagen sigue pesando más de [ProcesadorImagenes.maxBytes] después de reducirla.
class ImagenDemasiadoGrandeException implements Exception {
  const ImagenDemasiadoGrandeException();
}

/// Elegir imágenes de la galería. Detrás de una interfaz para poder sustituirlo en los tests.
abstract class SelectorImagenes {
  /// Abre el selector de imágenes del sistema. Lista vacía si el usuario cancela.
  Future<List<FicheroElegido>> elegir();
}

/// El selector del sistema: en iOS el de fotos (PHPicker) y en Android el selector de fotos / documentos. Ninguno de
/// los dos pide permiso de galería, así que no hace falta nada en Info.plist ni en AndroidManifest.
class SelectorImagenesSistema implements SelectorImagenes {
  const SelectorImagenesSistema();

  @override
  Future<List<FicheroElegido>> elegir() async {
    final ficheros = await FilePicker.pickFiles(type: FileType.image);

    return [
      for (final fichero in ficheros)
        FicheroElegido(
          nombre: fichero.name,
          bytes: await fichero.readAsBytes(),
        ),
    ];
  }
}

/// Reducir y preparar una imagen elegida antes de enviarla.
abstract class ProcesadorImagenes {
  /// Máximo de bytes de una imagen ya reducida (el servidor rechaza más de 8 MB).
  static const int maxBytes = 8 * 1024 * 1024;

  /// Lado mayor, en píxeles, al que se reducen las imágenes (el servidor también las deja en 1600).
  static const int ladoMaximo = 1600;

  /// Lanza [ImagenNoLegibleException] o [ImagenDemasiadoGrandeException].
  Future<ImagenAdjunta> preparar(FicheroElegido fichero);
}

/// Lo hace en memoria con dart:ui, sin dependencias nuevas. dart:ui decodifica JPEG, PNG, WebP y, en el móvil, HEIC,
/// pero **no sabe codificar JPEG** (solo PNG): una imagen que ya es JPEG o PNG y cabe en 1600 px y 8 MB se envía tal
/// cual (el servidor le quita el EXIF y la deja en JPEG), y las demás (HEIC del iPhone, WebP, las demasiado grandes) se
/// reducen y se envían como PNG; el servidor las convierte a JPEG.
class ProcesadorImagenesSistema implements ProcesadorImagenes {
  const ProcesadorImagenesSistema();

  /// Si el PNG sale de más de 8 MB, se reintenta más pequeño.
  static const List<int> _lados = [ProcesadorImagenes.ladoMaximo, 1200, 900];

  @override
  Future<ImagenAdjunta> preparar(FicheroElegido fichero) async {
    final bytes = fichero.bytes;

    ui.ImageDescriptor descriptor;

    try {
      final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);

      try {
        descriptor = await ui.ImageDescriptor.encoded(buffer);
      } finally {
        buffer.dispose();
      }
    } catch (_) {
      throw const ImagenNoLegibleException();
    }

    try {
      final ancho = descriptor.width;
      final alto = descriptor.height;
      final lado = ancho > alto ? ancho : alto;

      if (ancho <= 0 || alto <= 0) {
        throw const ImagenNoLegibleException();
      }

      final jpeg = _esJpeg(bytes);

      if ((jpeg || _esPng(bytes)) &&
          lado <= ProcesadorImagenes.ladoMaximo &&
          bytes.length <= ProcesadorImagenes.maxBytes) {
        return ImagenAdjunta(
          nombre: _nombre(fichero.nombre, jpeg ? 'jpg' : 'png'),
          bytes: bytes,
        );
      }

      for (final ladoDeseado in _lados) {
        final png = await _reducirAPng(descriptor, ancho, alto, ladoDeseado);

        if (png.length <= ProcesadorImagenes.maxBytes) {
          return ImagenAdjunta(
            nombre: _nombre(fichero.nombre, 'png'),
            bytes: png,
          );
        }
      }

      throw const ImagenDemasiadoGrandeException();
    } on ImagenNoLegibleException {
      rethrow;
    } on ImagenDemasiadoGrandeException {
      rethrow;
    } catch (_) {
      throw const ImagenNoLegibleException();
    } finally {
      descriptor.dispose();
    }
  }

  Future<Uint8List> _reducirAPng(
    ui.ImageDescriptor descriptor,
    int ancho,
    int alto,
    int ladoDeseado,
  ) async {
    final mayor = ancho > alto ? ancho : alto;
    final reducir = mayor > ladoDeseado;

    final codec = await descriptor.instantiateCodec(
      targetWidth: reducir && ancho >= alto ? ladoDeseado : null,
      targetHeight: reducir && alto > ancho ? ladoDeseado : null,
    );

    try {
      final fotograma = await codec.getNextFrame();

      try {
        final datos = await fotograma.image.toByteData(
          format: ui.ImageByteFormat.png,
        );

        if (datos == null) {
          throw const ImagenNoLegibleException();
        }

        return datos.buffer.asUint8List(
          datos.offsetInBytes,
          datos.lengthInBytes,
        );
      } finally {
        fotograma.image.dispose();
      }
    } finally {
      codec.dispose();
    }
  }

  static bool _esJpeg(Uint8List b) =>
      b.length > 3 && b[0] == 0xFF && b[1] == 0xD8 && b[2] == 0xFF;

  static bool _esPng(Uint8List b) =>
      b.length > 8 &&
      b[0] == 0x89 &&
      b[1] == 0x50 &&
      b[2] == 0x4E &&
      b[3] == 0x47;

  /// El nombre del fichero con la extensión de lo que se envía.
  static String _nombre(String original, String extension) {
    final punto = original.lastIndexOf('.');
    final base = punto > 0 ? original.substring(0, punto) : original;

    return '${base.isEmpty ? 'imagen' : base}.$extension';
  }
}
