import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('uk')];

  /// Назва застосунку в системі
  ///
  /// In uk, this message translates to:
  /// **'Claymory'**
  String get appTitle;

  /// Порожня вкладка «Полиця»
  ///
  /// In uk, this message translates to:
  /// **'Полиця чекає на перший виріб'**
  String get shelfEmptyTitle;

  /// Кількість виробів на полиці
  ///
  /// In uk, this message translates to:
  /// **'{count, plural, one{{count} виріб} few{{count} вироби} many{{count} виробів} other{{count} виробу}}'**
  String shelfPieceCount(int count);

  /// Вкладка з готовими виробами
  ///
  /// In uk, this message translates to:
  /// **'Полиця'**
  String get tabShelf;

  /// Вкладка з виробами, які ще роблять
  ///
  /// In uk, this message translates to:
  /// **'Робота'**
  String get tabWork;

  /// Вкладка із замовленнями клієнтів
  ///
  /// In uk, this message translates to:
  /// **'Замовлення'**
  String get tabOrders;

  /// Вкладка з ідеями, скринею перемог і налаштуваннями
  ///
  /// In uk, this message translates to:
  /// **'Ще'**
  String get tabMore;

  /// Назва кнопки «+» для екранного читача
  ///
  /// In uk, this message translates to:
  /// **'Додати'**
  String get addButtonLabel;

  /// Заголовок меню «+»
  ///
  /// In uk, this message translates to:
  /// **'Що додамо?'**
  String get addMenuTitle;

  /// Пункт меню «+»
  ///
  /// In uk, this message translates to:
  /// **'Виріб'**
  String get addMenuPieceTitle;

  /// Пояснення пункту «Виріб»
  ///
  /// In uk, this message translates to:
  /// **'Зберегти те, що створено'**
  String get addMenuPieceHint;

  /// Пункт меню «+»
  ///
  /// In uk, this message translates to:
  /// **'Замовлення'**
  String get addMenuOrderTitle;

  /// Пояснення пункту «Замовлення»
  ///
  /// In uk, this message translates to:
  /// **'Записати домовленість із клієнтом'**
  String get addMenuOrderHint;

  /// Пункт меню «+»
  ///
  /// In uk, this message translates to:
  /// **'Ідея'**
  String get addMenuIdeaTitle;

  /// Пояснення пункту «Ідея»
  ///
  /// In uk, this message translates to:
  /// **'Зберегти натхнення на потім'**
  String get addMenuIdeaHint;

  /// Кнопка, що закриває меню «+»
  ///
  /// In uk, this message translates to:
  /// **'Закрити'**
  String get addMenuClose;

  /// Тимчасове повідомлення для дій, яких ще немає
  ///
  /// In uk, this message translates to:
  /// **'Ця дія ще готується'**
  String get actionComingSoon;

  /// Порожня вкладка «Робота»
  ///
  /// In uk, this message translates to:
  /// **'Тут буде все, що ти зараз робиш'**
  String get workEmptyTitle;

  /// Порожня вкладка «Замовлення»
  ///
  /// In uk, this message translates to:
  /// **'Тут буде, кому що обіцяно'**
  String get ordersEmptyTitle;

  /// Пояснення на порожній вкладці «Замовлення»
  ///
  /// In uk, this message translates to:
  /// **'Поділися скріншотом переписки, і замовлення з’явиться саме.'**
  String get ordersEmptyMessage;

  /// Розділ у вкладці «Ще»
  ///
  /// In uk, this message translates to:
  /// **'Ідеї'**
  String get moreIdeasTitle;

  /// Пояснення розділу «Ідеї»
  ///
  /// In uk, this message translates to:
  /// **'Усе, що хочеться колись створити'**
  String get moreIdeasHint;

  /// Розділ у вкладці «Ще»
  ///
  /// In uk, this message translates to:
  /// **'Скриня перемог'**
  String get moreWinsTitle;

  /// Пояснення розділу «Скриня перемог»
  ///
  /// In uk, this message translates to:
  /// **'Те, що вже вдалося створити'**
  String get moreWinsHint;

  /// Розділ у вкладці «Ще»
  ///
  /// In uk, this message translates to:
  /// **'Налаштування'**
  String get moreSettingsTitle;

  /// Пояснення розділу «Налаштування»
  ///
  /// In uk, this message translates to:
  /// **'Твій простір, твої правила'**
  String get moreSettingsHint;

  /// Порожній розділ «Ідеї»
  ///
  /// In uk, this message translates to:
  /// **'Тут житимуть твої ідеї'**
  String get ideasEmptyTitle;

  /// Порожній розділ «Скриня перемог»
  ///
  /// In uk, this message translates to:
  /// **'Тут збереться все, що вдалося'**
  String get winsEmptyTitle;

  /// Тимчасовий текст розділу «Налаштування»
  ///
  /// In uk, this message translates to:
  /// **'Тут будуть відпочинок, нагадування й резервна копія'**
  String get settingsEmptyTitle;

  /// Назва кнопки, що закриває екран зйомки
  ///
  /// In uk, this message translates to:
  /// **'Закрити камеру'**
  String get captureClose;

  /// Назва затвора для екранного читача
  ///
  /// In uk, this message translates to:
  /// **'Сфотографувати'**
  String get captureShutter;

  /// Зберегти виріб без фото
  ///
  /// In uk, this message translates to:
  /// **'Без фото'**
  String get captureWithoutPhoto;

  /// Заголовок після збереження
  ///
  /// In uk, this message translates to:
  /// **'Виріб збережено'**
  String get captureSavedTitle;

  /// Короткий код нового виробу
  ///
  /// In uk, this message translates to:
  /// **'Код {code}'**
  String captureSavedCode(String code);

  /// Закриває екран після збереження
  ///
  /// In uk, this message translates to:
  /// **'Готово'**
  String get captureDone;

  /// Немає дозволу на камеру
  ///
  /// In uk, this message translates to:
  /// **'Камера поки вимкнена'**
  String get captureDeniedTitle;

  /// Пояснення, коли немає дозволу на камеру
  ///
  /// In uk, this message translates to:
  /// **'Дозволь її в налаштуваннях телефона або візьми готове фото.'**
  String get captureDeniedMessage;

  /// Веде до налаштувань телефона
  ///
  /// In uk, this message translates to:
  /// **'Відкрити Налаштування'**
  String get captureOpenSettings;

  /// Камери немає або вона зайнята
  ///
  /// In uk, this message translates to:
  /// **'Камера зараз недоступна'**
  String get captureUnavailableTitle;

  /// Пояснення, коли камера недоступна
  ///
  /// In uk, this message translates to:
  /// **'Візьми готове фото або збережи виріб без нього.'**
  String get captureUnavailableMessage;

  /// Повідомлення після невдалого знімка
  ///
  /// In uk, this message translates to:
  /// **'Фото не збереглося. Спробуй ще раз.'**
  String get capturePhotoFailed;

  /// Повідомлення після невдалого збереження без фото
  ///
  /// In uk, this message translates to:
  /// **'Виріб не зберігся. Спробуй ще раз.'**
  String get capturePieceFailed;

  /// Фото записано, а виріб ні
  ///
  /// In uk, this message translates to:
  /// **'Фото в безпеці, виріб ще ні'**
  String get capturePhotoKeptTitle;

  /// Пояснення, коли фото записано, а виріб ні
  ///
  /// In uk, this message translates to:
  /// **'Спробуй ще раз. Або закрий, і виріб з’явиться сам під час наступного запуску.'**
  String get capturePhotoKeptMessage;

  /// Повторює збереження
  ///
  /// In uk, this message translates to:
  /// **'Спробувати ще раз'**
  String get captureRetry;

  /// Кнопка біля затвора: взяти готове фото
  ///
  /// In uk, this message translates to:
  /// **'Галерея'**
  String get captureGallery;

  /// Замість камери взяти готове фото
  ///
  /// In uk, this message translates to:
  /// **'Взяти фото з галереї'**
  String get capturePickPhoto;

  /// Пояснення над необов'язковими полями
  ///
  /// In uk, this message translates to:
  /// **'Цього вже досить. Решта за бажанням.'**
  String get captureSavedHint;

  /// Хрестик на екрані збереженого виробу
  ///
  /// In uk, this message translates to:
  /// **'Закрити'**
  String get captureSavedClose;

  /// Опис фото для екранного читача
  ///
  /// In uk, this message translates to:
  /// **'Фото виробу'**
  String get capturePhotoLabel;

  /// Не вдалося зберегти етап, назву чи ціну
  ///
  /// In uk, this message translates to:
  /// **'Зміни не збереглися. Спробуй ще раз.'**
  String get captureDetailsFailed;

  /// Поле з етапом виробу
  ///
  /// In uk, this message translates to:
  /// **'Етап'**
  String get pieceStage;

  /// Заголовок вибору етапу
  ///
  /// In uk, this message translates to:
  /// **'На якому етапі виріб?'**
  String get pieceStagePickerTitle;

  /// Поле з назвою виробу
  ///
  /// In uk, this message translates to:
  /// **'Назва'**
  String get pieceTitle;

  /// Поле з ціною виробу
  ///
  /// In uk, this message translates to:
  /// **'Ціна, ₴'**
  String get piecePrice;

  /// Кількість однакових виробів між кнопками «−» і «+»
  ///
  /// In uk, this message translates to:
  /// **'{count} шт'**
  String pieceCount(int count);

  /// Кількість однакових виробів для екранного читача
  ///
  /// In uk, this message translates to:
  /// **'Кількість виробів: {count}'**
  String pieceCountLabel(int count);

  /// Кнопка «−» біля кількості
  ///
  /// In uk, this message translates to:
  /// **'Менше'**
  String get pieceCountLess;

  /// Кнопка «+» біля кількості
  ///
  /// In uk, this message translates to:
  /// **'Більше'**
  String get pieceCountMore;

  /// Не вдалося створити однакові вироби
  ///
  /// In uk, this message translates to:
  /// **'Серія не збереглася. Спробуй ще раз.'**
  String get captureSeriesFailed;

  /// Етап виробу
  ///
  /// In uk, this message translates to:
  /// **'Ліпка'**
  String get stageForming;

  /// Етап виробу
  ///
  /// In uk, this message translates to:
  /// **'Сушка'**
  String get stageDrying;

  /// Етап виробу
  ///
  /// In uk, this message translates to:
  /// **'Перший випал'**
  String get stageBisqueFiring;

  /// Етап виробу
  ///
  /// In uk, this message translates to:
  /// **'Глазурування'**
  String get stageGlazing;

  /// Етап виробу
  ///
  /// In uk, this message translates to:
  /// **'Другий випал'**
  String get stageGlazeFiring;

  /// Етап виробу
  ///
  /// In uk, this message translates to:
  /// **'Готово'**
  String get stageFinished;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
