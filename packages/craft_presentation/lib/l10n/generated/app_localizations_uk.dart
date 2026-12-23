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

  @override
  String get tabShelf => 'Полиця';

  @override
  String get tabWork => 'Робота';

  @override
  String get tabOrders => 'Замовлення';

  @override
  String get tabMore => 'Ще';

  @override
  String get addButtonLabel => 'Додати';

  @override
  String get addMenuTitle => 'Що додамо?';

  @override
  String get addMenuPieceTitle => 'Виріб';

  @override
  String get addMenuPieceHint => 'Зберегти те, що створено';

  @override
  String get addMenuOrderTitle => 'Замовлення';

  @override
  String get addMenuOrderHint => 'Записати домовленість із клієнтом';

  @override
  String get addMenuIdeaTitle => 'Ідея';

  @override
  String get addMenuIdeaHint => 'Зберегти натхнення на потім';

  @override
  String get addMenuClose => 'Закрити';

  @override
  String get actionComingSoon => 'Ця дія ще готується';

  @override
  String get workEmptyTitle => 'Тут буде все, що ти зараз робиш';

  @override
  String get ordersEmptyTitle => 'Тут буде, кому що обіцяно';

  @override
  String get ordersEmptyMessage =>
      'Поділися скріншотом переписки, і замовлення з’явиться саме.';

  @override
  String get moreIdeasTitle => 'Ідеї';

  @override
  String get moreIdeasHint => 'Усе, що хочеться колись створити';

  @override
  String get moreWinsTitle => 'Скриня перемог';

  @override
  String get moreWinsHint => 'Те, що вже вдалося створити';

  @override
  String get moreSettingsTitle => 'Налаштування';

  @override
  String get moreSettingsHint => 'Твій простір, твої правила';

  @override
  String get ideasEmptyTitle => 'Тут житимуть твої ідеї';

  @override
  String get winsEmptyTitle => 'Тут збереться все, що вдалося';

  @override
  String get settingsEmptyTitle =>
      'Тут будуть відпочинок, нагадування й резервна копія';
}
