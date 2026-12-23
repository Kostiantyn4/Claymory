/// День календаря без часу й часового поясу.
///
/// Обіцяний день не має зсуватися через переїзд або переведення годинника,
/// тому [DateTime] для нього не підходить.
final class CalendarDay implements Comparable<CalendarDay> {
  factory CalendarDay(int year, int month, int day) {
    final normalized = DateTime.utc(year, month, day);
    if (normalized.year != year ||
        normalized.month != month ||
        normalized.day != day) {
      throw ArgumentError('Такого дня немає: $year-$month-$day');
    }
    return CalendarDay._(year, month, day);
  }

  /// Бере дату в тому поясі, у якому записано [moment].
  factory CalendarDay.fromDateTime(DateTime moment) =>
      CalendarDay._(moment.year, moment.month, moment.day);

  const CalendarDay._(this.year, this.month, this.day);

  final int year;
  final int month;
  final int day;

  @override
  int compareTo(CalendarDay other) => _ordinal.compareTo(other._ordinal);

  int get _ordinal => year * 10000 + month * 100 + day;

  @override
  bool operator ==(Object other) =>
      other is CalendarDay && other._ordinal == _ordinal;

  @override
  int get hashCode => _ordinal.hashCode;

  @override
  String toString() =>
      '${year.toString().padLeft(4, '0')}-'
      '${month.toString().padLeft(2, '0')}-'
      '${day.toString().padLeft(2, '0')}';
}
