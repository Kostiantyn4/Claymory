import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

void main() {
  final reminder = Reminder(
    id: 'reminder-1',
    orderId: 'order-1',
    day: CalendarDay(2026, 12, 24),
    window: ReminderWindow.afternoon,
  );

  test('«Пізніше» переносить на конкретний день і вікно', () {
    final postponed = reminder.postponeTo(
      CalendarDay(2026, 12, 25),
      ReminderWindow.evening,
    );

    expect(postponed.id, 'reminder-1');
    expect(postponed.orderId, 'order-1');
    expect(postponed.day, CalendarDay(2026, 12, 25));
    expect(postponed.window, ReminderWindow.evening);
    expect(postponed.state, ReminderState.scheduled);
  });

  test('виконане нагадування більше не змінюється', () {
    final done = reminder.complete();
    final violatesRule = throwsA(
      isA<DomainRuleViolation>().having(
        (error) => error.rule,
        'rule',
        DomainRule.reminderIsDone,
      ),
    );

    expect(done.state, ReminderState.done);
    expect(done.complete, violatesRule);
    expect(
      () => done.postponeTo(CalendarDay(2026, 12, 25), ReminderWindow.evening),
      violatesRule,
    );
  });
}
