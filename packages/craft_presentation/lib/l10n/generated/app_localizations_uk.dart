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

  @override
  String get captureClose => 'Закрити камеру';

  @override
  String get captureShutter => 'Сфотографувати';

  @override
  String get captureWithoutPhoto => 'Без фото';

  @override
  String get captureSavedTitle => 'Виріб збережено';

  @override
  String captureSavedCode(String code) {
    return 'Код $code';
  }

  @override
  String get captureDone => 'Готово';

  @override
  String get captureDeniedTitle => 'Камера поки вимкнена';

  @override
  String get captureDeniedMessage =>
      'Дозволь її в налаштуваннях телефона або візьми готове фото.';

  @override
  String get captureOpenSettings => 'Відкрити Налаштування';

  @override
  String get captureUnavailableTitle => 'Камера зараз недоступна';

  @override
  String get captureUnavailableMessage =>
      'Візьми готове фото або збережи виріб без нього.';

  @override
  String get capturePhotoFailed => 'Фото не збереглося. Спробуй ще раз.';

  @override
  String get capturePieceFailed => 'Виріб не зберігся. Спробуй ще раз.';

  @override
  String get capturePhotoKeptTitle => 'Фото в безпеці, виріб ще ні';

  @override
  String get capturePhotoKeptMessage =>
      'Спробуй ще раз. Або закрий, і виріб з’явиться сам під час наступного запуску.';

  @override
  String get captureRetry => 'Спробувати ще раз';

  @override
  String get captureGallery => 'Галерея';

  @override
  String get capturePickPhoto => 'Взяти фото з галереї';

  @override
  String get captureSavedHint => 'Цього вже досить. Решта за бажанням.';

  @override
  String get captureSavedClose => 'Закрити';

  @override
  String get capturePhotoLabel => 'Фото виробу';

  @override
  String get captureDetailsFailed => 'Зміни не збереглися. Спробуй ще раз.';

  @override
  String get pieceStage => 'Етап';

  @override
  String get pieceStagePickerTitle => 'На якому етапі виріб?';

  @override
  String get pieceTitle => 'Назва';

  @override
  String get piecePrice => 'Ціна, ₴';

  @override
  String pieceCount(int count) {
    return '$count шт';
  }

  @override
  String pieceCountLabel(int count) {
    return 'Кількість виробів: $count';
  }

  @override
  String get pieceCountLess => 'Менше';

  @override
  String get pieceCountMore => 'Більше';

  @override
  String get captureSeriesFailed => 'Серія не збереглася. Спробуй ще раз.';

  @override
  String get stageForming => 'Ліпка';

  @override
  String get stageDrying => 'Сушка';

  @override
  String get stageBisqueFiring => 'Перший випал';

  @override
  String get stageGlazing => 'Глазурування';

  @override
  String get stageGlazeFiring => 'Другий випал';

  @override
  String get stageFinished => 'Готово';
}
