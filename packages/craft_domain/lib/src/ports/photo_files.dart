import '../entities/piece.dart';

/// Фото виробу, яке вже лежить на диску, але ще може не мати запису в базі.
///
/// Містить усе, щоб після збою створити той самий виріб, а не ще один.
final class PendingPhoto {
  const PendingPhoto({
    required this.photoId,
    required this.pieceId,
    required this.stage,
    required this.takenAt,
  });

  final String photoId;
  final String pieceId;
  final PieceStage stage;
  final DateTime takenAt;

  /// Ім'я файлу після завершення. Саме його зберігає база.
  String get fileName => '$photoId.jpg';
}

/// Файли фото в закритій папці застосунку.
abstract interface class PhotoFiles {
  /// Переносить знімок із [sourcePath] до незавершених.
  Future<void> addPending(PendingPhoto photo, String sourcePath);

  /// Знімки, які не встигли завершити.
  Future<List<PendingPhoto>> pending();

  /// Переносить знімок до постійних. Повторний виклик нічого не змінює.
  Future<void> publish(PendingPhoto photo);

  /// Повний шлях до постійного файлу. У базі його немає, бо iPhone змінює
  /// адресу папки застосунку після оновлення.
  String pathOf(String fileName);
}
