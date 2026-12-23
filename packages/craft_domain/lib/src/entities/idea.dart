/// Ідея на потім: текст, аудіо або фото.
final class Idea {
  Idea({
    required this.id,
    required this.createdAt,
    this.text,
    this.audioFileName,
    this.photoId,
    this.promotedPieceId,
  }) {
    final hasText = text?.trim().isNotEmpty ?? false;
    if (!hasText && audioFileName == null && photoId == null) {
      throw ArgumentError('Ідея має містити текст, аудіо або фото');
    }
  }

  final String id;
  final DateTime createdAt;
  final String? text;
  final String? audioFileName;
  final String? photoId;

  /// Виріб, на який перетворилася ідея.
  final String? promotedPieceId;
}
