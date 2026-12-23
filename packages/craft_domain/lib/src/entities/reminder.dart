import '../domain_rule_violation.dart';
import 'calendar_day.dart';
import 'piece.dart';

/// Частина дня замість точної години.
enum ReminderWindow { afternoon, evening }

enum ReminderState { scheduled, done }

/// Нагадування про замовлення або про виріб на певному етапі.
///
/// Зберігає конкретний день, а не слово «завтра»: інакше наступного дня воно
/// означало б уже іншу дату.
final class Reminder {
  Reminder({
    required this.id,
    this.orderId,
    this.pieceId,
    this.stage,
    required this.day,
    required this.window,
    this.state = ReminderState.scheduled,
  }) {
    final aboutOrder = orderId != null && pieceId == null && stage == null;
    final aboutPiece = orderId == null && pieceId != null && stage != null;
    if (!aboutOrder && !aboutPiece) {
      throw ArgumentError(
        'Нагадування стосується або замовлення, або виробу на певному етапі',
      );
    }
  }

  final String id;
  final String? orderId;
  final String? pieceId;

  /// Етап, на якому виріб чекає. Після переходу нагадування вже не діє.
  final PieceStage? stage;
  final CalendarDay day;
  final ReminderWindow window;
  final ReminderState state;

  /// Чи варто ще нагадувати про [piece].
  ///
  /// Відповідь обчислюється, тому перехід нічого не видаляє, а його скасування
  /// повертає нагадування саме.
  bool appliesTo(Piece piece) =>
      state == ReminderState.scheduled &&
      piece.id == pieceId &&
      piece.stage == stage &&
      !piece.isClosed;

  /// Кнопка «Готово».
  Reminder complete() {
    _ensureScheduled();
    return _copyWith(state: ReminderState.done);
  }

  /// Кнопка «Пізніше».
  Reminder postponeTo(CalendarDay newDay, ReminderWindow newWindow) {
    _ensureScheduled();
    return _copyWith(day: newDay, window: newWindow);
  }

  void _ensureScheduled() {
    if (state == ReminderState.done) {
      throw const DomainRuleViolation(DomainRule.reminderIsDone);
    }
  }

  Reminder _copyWith({
    CalendarDay? day,
    ReminderWindow? window,
    ReminderState? state,
  }) => Reminder(
    id: id,
    orderId: orderId,
    pieceId: pieceId,
    stage: stage,
    day: day ?? this.day,
    window: window ?? this.window,
    state: state ?? this.state,
  );
}
