import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 23, 10);

  group('CalendarDay', () {
    test('порівнюється за значенням', () {
      expect(CalendarDay(2026, 12, 22), CalendarDay.fromDateTime(DateTime(2026, 12, 22, 23, 59)));
      expect(CalendarDay(2026, 12, 22).compareTo(CalendarDay(2027, 1, 1)), isNegative);
    });

    test('відхиляє неіснуючий день', () {
      expect(() => CalendarDay(2026, 2, 30), throwsArgumentError);
    });

    test('записується у форматі РРРР-ММ-ДД', () {
      expect(CalendarDay(2026, 3, 5).toString(), '2026-03-05');
    });
  });

  group('короткий код', () {
    final day = CalendarDay(2026, 12, 22);

    test('починається з дня та місяця', () {
      expect(nextShortCode(day, lastNumber: 0), '2212-01');
      expect(nextShortCode(CalendarDay(2026, 3, 5), lastNumber: 0), '0503-01');
    });

    test('наступного року продовжує нумерацію', () {
      final nextYear = CalendarDay(2027, 12, 22);
      expect(shortCodePrefix(nextYear), shortCodePrefix(day));
      expect(nextShortCode(nextYear, lastNumber: 7), '2212-08');
    });

    test('працює після 99 виробів', () {
      expect(nextShortCode(day, lastNumber: 99), '2212-100');
    });
  });

  test('порожню ідею відхилено, а фото достатньо', () {
    expect(() => Idea(id: 'idea-1', createdAt: now, text: ' '), throwsArgumentError);
    expect(Idea(id: 'idea-1', createdAt: now, photoId: 'photo-1').photoId, 'photo-1');
  });

  test('фото не може належати виробу й замовленню одночасно', () {
    expect(
      () => Photo(
        id: 'photo-1',
        fileName: 'photo-1.jpg',
        createdAt: now,
        pieceId: 'piece-1',
        orderId: 'order-1',
      ),
      throwsArgumentError,
    );
  });
}
