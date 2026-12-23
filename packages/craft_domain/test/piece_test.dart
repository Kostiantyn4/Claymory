import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

Matcher _violates(DomainRule rule) => throwsA(
  isA<DomainRuleViolation>().having((error) => error.rule, 'rule', rule),
);

void main() {
  final now = DateTime.utc(2026, 12, 23, 10);

  Piece piece({PieceStage stage = PieceStage.finished, int? priceMinor}) =>
      Piece(
        id: 'piece-1',
        shortCode: '2312-01',
        createdAt: now,
        stage: stage,
        priceMinor: priceMinor,
      );

  group('доступність', () {
    test('готовий цілий виріб доступний', () {
      expect(piece().isAvailable(isReserved: false), isTrue);
    });

    test('заброньований виріб недоступний', () {
      expect(piece().isAvailable(isReserved: true), isFalse);
    });

    test('проданий виріб недоступний', () {
      expect(piece().markSold(now).isAvailable(isReserved: false), isFalse);
    });

    test('тріснутий виріб недоступний', () {
      expect(piece().markBroken().isAvailable(isReserved: false), isFalse);
    });

    test('незавершений виріб недоступний на кожному етапі', () {
      final unfinished = PieceStage.values.where(
        (stage) => stage != PieceStage.finished,
      );
      for (final stage in unfinished) {
        expect(
          piece(stage: stage).isAvailable(isReserved: false),
          isFalse,
          reason: stage.name,
        );
      }
    });
  });

  group('етапи', () {
    test('ідуть у порядку виробництва й закінчуються готовим виробом', () {
      final visited = <PieceStage>[];
      PieceStage? stage = PieceStage.forming;
      while (stage != null) {
        visited.add(stage);
        stage = stage.next;
      }

      expect(visited, const [
        PieceStage.forming,
        PieceStage.drying,
        PieceStage.bisqueFiring,
        PieceStage.decorating,
        PieceStage.glazeFiring,
        PieceStage.finished,
      ]);
    });

    test('можна пропустити або повернути назад', () {
      final skipped = piece(stage: PieceStage.drying)
          .moveTo(PieceStage.glazeFiring);
      expect(skipped.stage, PieceStage.glazeFiring);
      expect(skipped.moveTo(PieceStage.drying).stage, PieceStage.drying);
    });

    test('проданий і тріснутий вироби більше не змінюються', () {
      for (final closed in [piece().markSold(now), piece().markBroken()]) {
        expect(
          () => closed.moveTo(PieceStage.drying),
          _violates(DomainRule.pieceIsClosed),
        );
      }
    });
  });

  test('виріб існує без назви й ціни та починає з формування', () {
    final fresh = Piece(id: 'piece-1', shortCode: '2312-01', createdAt: now);

    expect(fresh.title, isNull);
    expect(fresh.priceMinor, isNull);
    expect(fresh.stage, PieceStage.forming);
  });

  test('зміна етапу зберігає решту даних', () {
    final moved = piece(priceMinor: 45000).moveTo(PieceStage.decorating);

    expect(moved.id, 'piece-1');
    expect(moved.shortCode, '2312-01');
    expect(moved.priceMinor, 45000);
  });

  test('незавершений виріб не можна продати', () {
    expect(
      () => piece(stage: PieceStage.drying).markSold(now),
      _violates(DomainRule.pieceIsNotFinished),
    );
  });

  test("від'ємну ціну відхилено", () {
    expect(() => piece(priceMinor: -1), throwsArgumentError);
  });
}
