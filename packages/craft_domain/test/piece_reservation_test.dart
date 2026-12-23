import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 23, 10);

  Piece piece({PieceStage stage = PieceStage.finished}) =>
      Piece(id: 'piece-1', shortCode: '2312-01', createdAt: now, stage: stage);

  test('цілий виріб можна забронювати на будь-якому етапі', () {
    for (final stage in PieceStage.values) {
      expect(
        piece(stage: stage).canBeReserved(isReserved: false),
        isTrue,
        reason: stage.name,
      );
    }
  });

  test('заброньований, проданий і тріснутий вироби бронювати не можна', () {
    expect(piece().canBeReserved(isReserved: true), isFalse);
    expect(piece().markSold(now).canBeReserved(isReserved: false), isFalse);
    expect(piece().markBroken().canBeReserved(isReserved: false), isFalse);
  });

  test('заброньований під час роботи виріб після завершення недоступний', () {
    final finished = piece(stage: PieceStage.drying).moveTo(PieceStage.finished);

    expect(finished.isAvailable(isReserved: true), isFalse);
  });
}
