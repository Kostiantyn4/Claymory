import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 23, 10);

  Piece piece({String id = 'piece-1', PieceStage stage = PieceStage.drying}) =>
      Piece(id: id, shortCode: '2312-01', createdAt: now, stage: stage);

  Reminder reminder({String? orderId, String? pieceId, PieceStage? stage}) =>
      Reminder(
        id: 'reminder-1',
        orderId: orderId,
        pieceId: pieceId,
        stage: stage,
        day: CalendarDay(2026, 12, 26),
        window: ReminderWindow.afternoon,
      );

  final aboutDrying = reminder(pieceId: 'piece-1', stage: PieceStage.drying);

  test('нагадування про сушку діє, доки виріб сушиться', () {
    expect(aboutDrying.appliesTo(piece()), isTrue);
    expect(aboutDrying.appliesTo(piece(id: 'piece-2')), isFalse);
  });

  test('нагадування зникає після переходу й повертається після скасування', () {
    final moved = piece().moveTo(PieceStage.bisqueFiring);

    expect(aboutDrying.appliesTo(moved), isFalse);
    expect(aboutDrying.appliesTo(moved.moveTo(PieceStage.drying)), isTrue);
  });

  test('виконане нагадування і тріснутий виріб не турбують', () {
    expect(aboutDrying.complete().appliesTo(piece()), isFalse);
    expect(aboutDrying.appliesTo(piece().markBroken()), isFalse);
  });

  test('«Пізніше» зберігає виріб і етап', () {
    final postponed = aboutDrying.postponeTo(
      CalendarDay(2026, 12, 27),
      ReminderWindow.evening,
    );

    expect(postponed.pieceId, 'piece-1');
    expect(postponed.stage, PieceStage.drying);
    expect(postponed.orderId, isNull);
  });

  test('належить або замовленню, або виробу на певному етапі', () {
    expect(reminder, throwsArgumentError);
    expect(() => reminder(pieceId: 'piece-1'), throwsArgumentError);
    expect(
      () => reminder(orderId: 'order-1', stage: PieceStage.drying),
      throwsArgumentError,
    );
    expect(
      () => reminder(
        orderId: 'order-1',
        pieceId: 'piece-1',
        stage: PieceStage.drying,
      ),
      throwsArgumentError,
    );
  });
}
