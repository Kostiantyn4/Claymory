import 'piece.dart';

/// Запис про файл фото. Сам файл лежить у закритій папці застосунку.
final class Photo {
  Photo({
    required this.id,
    required this.fileName,
    required this.createdAt,
    this.pieceId,
    this.orderId,
    this.stage,
  }) {
    if (pieceId != null && orderId != null) {
      throw ArgumentError('Фото належить або виробу, або замовленню');
    }
  }

  final String id;
  final String fileName;
  final DateTime createdAt;
  final String? pieceId;
  final String? orderId;

  /// Етап виробу в момент зйомки.
  final PieceStage? stage;
}
