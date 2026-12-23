import 'package:craft_domain/craft_domain.dart';
import 'package:drift/drift.dart';

/// Зберігає день як текст 2026-12-23: без часу й часового поясу.
class CalendarDayConverter extends TypeConverter<CalendarDay, String> {
  const CalendarDayConverter();

  @override
  CalendarDay fromSql(String fromDb) {
    final parts = fromDb.split('-').map(int.parse).toList();
    return CalendarDay(parts[0], parts[1], parts[2]);
  }

  @override
  String toSql(CalendarDay value) => value.toString();
}
