/// Рядок замовлення. Рядок із виробом і є бронню цього виробу.
final class OrderItem {
  OrderItem({required this.id, this.pieceId, this.wish}) {
    if (pieceId == null && !_hasWish) {
      throw ArgumentError('Рядок має містити виріб або побажання');
    }
  }

  final String id;
  final String? pieceId;

  /// Опис бажаної речі, поки виробу ще немає.
  final String? wish;

  bool get _hasWish => wish?.trim().isNotEmpty ?? false;

  /// Рядок без броні або null, якщо без виробу в ньому нічого не лишається.
  OrderItem? withoutPiece() => _hasWish ? OrderItem(id: id, wish: wish) : null;
}
