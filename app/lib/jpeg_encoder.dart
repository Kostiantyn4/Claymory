import 'dart:isolate';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:image/image.dart' as image;

/// Зменшує зображення до [maxSide] пікселів і зберігає в JPEG.
///
/// Рушій Flutter читає всі формати телефона, зокрема HEIC, і сам повертає
/// знімок як треба. У новий файл потрапляють лише пікселі: без місця зйомки
/// та інших метаданих.
Future<Uint8List> encodeJpeg(String path, {required int maxSide}) async {
  final buffer = await ui.ImmutableBuffer.fromFilePath(path);
  final codec = await ui.instantiateImageCodecWithSize(
    buffer,
    // Досить однієї сторони, другу рушій обчислює сам.
    getTargetSize: (width, height) {
      if (width <= maxSide && height <= maxSide) {
        return const ui.TargetImageSize();
      }
      return width >= height
          ? ui.TargetImageSize(width: maxSide)
          : ui.TargetImageSize(height: maxSide);
    },
  );
  try {
    final picture = (await codec.getNextFrame()).image;
    try {
      final pixels = await picture.toByteData();
      if (pixels == null) throw Exception('Не вдалося прочитати зображення');
      return await _compress(pixels, picture.width, picture.height);
    } finally {
      picture.dispose();
    }
  } finally {
    codec.dispose();
  }
}

/// Стискання триває довше за кадр, тому йде окремим потоком.
Future<Uint8List> _compress(ByteData pixels, int width, int height) =>
    Isolate.run(
      () => image.encodeJpg(
        image.Image.fromBytes(
          width: width,
          height: height,
          bytes: pixels.buffer,
          numChannels: 4,
        ),
        quality: 88,
        chroma: image.JpegChroma.yuv420,
      ),
    );
