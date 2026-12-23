import 'package:craft_domain/craft_domain.dart';
import 'package:drift/drift.dart';

import 'calendar_day_converter.dart';
import 'tables.dart';

part 'studio_database.g.dart';

/// База майстерні.
///
/// Після випуску будь-яка зміна таблиць потребує нової [schemaVersion],
/// міграції та її тесту. Порядок дій описано в README.
@DriftDatabase(
  tables: [
    Designs,
    Pieces,
    StageTransitions,
    Orders,
    OrderItems,
    Photos,
    Ideas,
    Reminders,
  ],
)
class StudioDatabase extends _$StudioDatabase {
  StudioDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    // SQLite перевіряє зовнішні ключі лише після цього дозволу.
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );
}
