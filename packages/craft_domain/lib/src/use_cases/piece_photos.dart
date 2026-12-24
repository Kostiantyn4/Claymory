import '../ports/photo_files.dart';
import '../ports/studio_store.dart';
import '../ports/thumbnails.dart';

/// Знаходить на диску найновіше фото виробу.
///
/// Виріб без власного фото показує спільне фото своєї серії.
final class PiecePhotos {
  const PiecePhotos({
    required StudioStore store,
    required PhotoFiles files,
    required Thumbnails thumbnails,
  }) : _store = store,
       _files = files,
       _thumbnails = thumbnails;

  final StudioStore _store;
  final PhotoFiles _files;
  final Thumbnails _thumbnails;

  /// Повне фото або null, якщо виріб без фото.
  Future<String?> photoPath(String pieceId) async {
    final fileName = await _latestFileName(pieceId);
    return fileName == null ? null : _files.pathOf(fileName);
  }

  /// Мініатюра або null, якщо виріб без фото.
  Future<String?> thumbnailPath(String pieceId) async {
    final fileName = await _latestFileName(pieceId);
    return fileName == null ? null : _thumbnails.pathOf(fileName);
  }

  Future<String?> _latestFileName(String pieceId) =>
      _store.transaction((transaction) async {
        final photos = await transaction.photosOfPiece(pieceId);
        final photo =
            photos.firstOrNull ?? await transaction.seriesPhotoOf(pieceId);
        return photo?.fileName;
      });
}
