import '../entities/calendar_day.dart';

/// Перша частина коду: день і місяць, наприклад 2212.
String shortCodePrefix(CalendarDay day) =>
    '${day.day.toString().padLeft(2, '0')}'
    '${day.month.toString().padLeft(2, '0')}';

/// Наступний код виробу, наприклад 2212-01.
///
/// [lastNumber] є найбільшим номером із таким самим [shortCodePrefix] за всі
/// роки, або 0. Нумерація продовжується наступного року, тому код не
/// повторюється, хоча року в ньому немає.
String nextShortCode(CalendarDay day, {required int lastNumber}) {
  if (lastNumber < 0) {
    throw ArgumentError.value(lastNumber, 'lastNumber');
  }
  final number = (lastNumber + 1).toString().padLeft(2, '0');
  return '${shortCodePrefix(day)}-$number';
}
