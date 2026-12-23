import 'dart:io';
import 'dart:typed_data';

import 'package:craft_domain/craft_domain.dart';

/// Повертає зменшену копію зображення [path] у JPEG.
///
/// Реалізацію дає `app`: розпізнавати знімки вміє рушій Flutter, а цей пакет
/// від нього не залежить.
typedef EncodeJpeg = Future<Uint8List> Function(
  String path, {
  required int maxSide,
});

/// Мініатюри в папці `thumbnails`. Їх можна будь-коли стерти: вони
/// створюються знову з повних фото.
final class StudioThumbnails implements Thumbnails {
  StudioThumbnails(
    Directory studioFolder, {
    required PhotoFiles files,
    required EncodeJpeg encodeJpeg,
  }) : _folder = Directory('${studioFolder.path}/thumbnails'),
       _files = files,
       _encodeJpeg = encodeJpeg;

  /// Вистачає для картки у дві колонки на щільному екрані.
  static const _maxSide = 400;

  final Directory _folder;
  final PhotoFiles _files;
  final EncodeJpeg _encodeJpeg;

  /// Мініатюри, які створюються зараз: два запити не роблять роботу двічі.
  final Map<String, Future<String>> _inProgress = {};

  @override
  Future<String> pathOf(String photoFileName) async {
    final target = '${_folder.path}/$photoFileName';
    if (await File(target).exists()) return target;
    return _inProgress[photoFileName] ??= _create(photoFileName, target);
  }

  Future<String> _create(String photoFileName, String target) async {
    try {
      final bytes = await _encodeJpeg(
        _files.pathOf(photoFileName),
        maxSide: _maxSide,
      );
      await _folder.create(recursive: true);
      final partial = await File('$target.part').writeAsBytes(bytes);
      await partial.rename(target);
      return target;
    } finally {
      _inProgress.remove(photoFileName);
    }
  }
}
