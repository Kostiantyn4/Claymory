import '../entities/piece.dart';
import '../ports/studio_store.dart';

/// Уточнює щойно доданий виріб: етап, назву, ціну.
///
/// Це не перехід між етапами: виріб від початку був на вибраному етапі, тому
/// в журнал нічого не пишеться, а етап зйомки у фото виправляється разом.
final class DescribeNewPiece {
  const DescribeNewPiece({required StudioStore store}) : _store = store;

  final StudioStore _store;

  /// Порожня назва [title] та null у [priceMinor] стирають попередні.
  Future<Piece> call(
    String pieceId, {
    required PieceStage stage,
    required String title,
    required int? priceMinor,
  }) => _store.transaction((transaction) async {
    final piece = (await transaction.piecesByIds({pieceId})).single;
    final trimmedTitle = title.trim();
    final described = piece.describe(
      stage: stage,
      title: trimmedTitle.isEmpty ? null : trimmedTitle,
      priceMinor: priceMinor,
    );
    await transaction.savePieces([described]);
    if (stage != piece.stage) await transaction.setPhotosStage(pieceId, stage);
    return described;
  });
}
