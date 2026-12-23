// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Claymory';

  @override
  String get shelfEmptyTitle => 'Полиця чекає на перший виріб';

  @override
  String shelfPieceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count виробу',
      many: '$count виробів',
      few: '$count вироби',
      one: '$count виріб',
    );
    return '$_temp0';
  }
}
