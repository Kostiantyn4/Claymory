import '../domain_rule_violation.dart';
import 'calendar_day.dart';

/// Частина дня замість точної години.
enum ReminderWindow { afternoon, evening }

enum ReminderState { scheduled, done }

/// Нагадування про замовлення.
///
/// Зберігає конкретний день, а не слово «завтра»: інакше наступного дня воно
/// означало б уже іншу дату.
final class Reminder {
  const Reminder({
    required this.id,
    required this.orderId,
    required this.day,
    required this.window,
    this.state = ReminderState.scheduled,
  });

  final String id;
  final String orderId;
  final CalendarDay day;
  final ReminderWindow window;
  final ReminderState state;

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
    day: day ?? this.day,
    window: window ?? this.window,
    state: state ?? this.state,
  );
}
