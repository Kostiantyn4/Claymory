import 'dart:io';

import 'package:image_picker/image_picker.dart';

import 'jpeg_encoder.dart';

/// Такий самий розмір, як у знімків із камери застосунку.
const _maxSide = 1920;

/// Дає вибрати одне фото й повертає шлях до копії без метаданих.
///
/// Системне вікно вибору не потребує доступу до всієї галереї. Оригінал
/// лишається там, де був.
Future<String?> pickGalleryPhoto() async {
  final picked = await ImagePicker().pickImage(
    source: ImageSource.gallery,
    requestFullMetadata: false,
  );
  if (picked == null) return null;

  // Пакет уже зробив тимчасову копію, у якій ще є місце зйомки.
  final copy = File(picked.path);
  try {
    final bytes = await encodeJpeg(copy.path, maxSide: _maxSide);
    return (await File('${copy.path}.clean.jpg').writeAsBytes(bytes)).path;
  } finally {
    try {
      await copy.delete();
    } on FileSystemException {
      // Тимчасову папку згодом очистить система.
    }
  }
}
