import 'dart:io';

import 'package:craft_domain/craft_domain.dart';

/// Фото в папці майстерні: `pending` для незавершених, `photos` для решти.
///
/// Усе потрібне для відновлення записано в імені незавершеного файлу, тому
/// окремої таблиці для нього немає.
final class StudioPhotoFiles implements PhotoFiles {
  StudioPhotoFiles(Directory studioFolder)
    : _pendingFolder = Directory('${studioFolder.path}/pending'),
      _photosFolder = Directory('${studioFolder.path}/photos');

  final Directory _pendingFolder;
  final Directory _photosFolder;

  @override
  Future<void> addPending(PendingPhoto photo, String sourcePath) async {
    await _pendingFolder.create(recursive: true);
    final target = _pendingFile(photo).path;
    // Перейменування неподільне: недописаний файл не стане виробом.
    final partial = await File(sourcePath).copy('$target.part');
    await partial.rename(target);

    try {
      await File(sourcePath).delete();
    } on FileSystemException {
      // Знімок лежить у тимчасовій папці, її згодом очистить система.
    }
  }

  @override
  Future<List<PendingPhoto>> pending() async {
    if (!await _pendingFolder.exists()) return const [];
    return [
      await for (final entity in _pendingFolder.list())
        if (entity is File)
          ?_PendingFileName.parse(entity.uri.pathSegments.last),
    ];
  }

  @override
  Future<void> publish(PendingPhoto photo) async {
    final file = _pendingFile(photo);
    if (!await file.exists()) return;
    await _photosFolder.create(recursive: true);
    await file.rename(pathOf(photo.fileName));
  }

  @override
  String pathOf(String fileName) => '${_photosFolder.path}/$fileName';

  File _pendingFile(PendingPhoto photo) =>
      File('${_pendingFolder.path}/${_PendingFileName.format(photo)}');
}

/// Ім'я на зразок `piece_<виріб>_<фото>_<етап>_<мікросекунди>.jpg`.
abstract final class _PendingFileName {
  static const _purpose = 'piece';
  static const _extension = '.jpg';

  static String format(PendingPhoto photo) =>
      '${[
        _purpose,
        photo.pieceId,
        photo.photoId,
        photo.stage.name,
        photo.takenAt.microsecondsSinceEpoch,
      ].join('_')}$_extension';

  /// Повертає null для сторонніх і недописаних файлів.
  static PendingPhoto? parse(String fileName) {
    if (!fileName.endsWith(_extension)) return null;
    final name = fileName.substring(0, fileName.length - _extension.length);
    if (name.split('_') case [
      _purpose,
      final pieceId,
      final photoId,
      final stageName,
      final microseconds,
    ]) {
      final stage = PieceStage.values.asNameMap()[stageName];
      final takenAt = int.tryParse(microseconds);
      if (stage == null || takenAt == null) return null;
      return PendingPhoto(
        photoId: photoId,
        pieceId: pieceId,
        stage: stage,
        takenAt: DateTime.fromMicrosecondsSinceEpoch(takenAt),
      );
    }
    return null;
  }
}
