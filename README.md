# Claymory

Застосунок для майстрині з кераміки: що є в наявності, що в роботі та які клієнти чекають. Flutter, Android та iPhone, дані лише на телефоні.

Будова й правила меж описані в [ARCHITECTURE.md](ARCHITECTURE.md), зміни в [CHANGELOG.md](CHANGELOG.md).

## Перший запуск

Потрібен Flutter 3.50 або новіший. Команди виконувати з кореня репозиторію.

```sh
# Вимкнути збір статистики самими інструментами
flutter --disable-analytics
dart --disable-analytics

# Створити папки android та ios. Наявні файли команда не перезаписує
flutter create --no-pub --platforms android,ios --org com.claymory --project-name claymory app

flutter pub get
(cd packages/craft_presentation && flutter gen-l10n)
(cd packages/craft_data && dart run build_runner build)
```

## Перевірка

```sh
flutter analyze
(cd packages/craft_domain && dart test)
(cd packages/craft_data && dart test)
(cd packages/craft_presentation && flutter test)
(cd app && flutter test)
```

## Запуск

```sh
cd app && flutter run
```

Після зміни `app_uk.arb` знову виконати `flutter gen-l10n` у `packages/craft_presentation`.

## Зміна таблиць бази

У `packages/craft_data`:

1. Змінити `tables.dart` і збільшити `schemaVersion`.
2. Виконати `dart run build_runner build`, потім `dart run drift_dev make-migrations`.
3. Описати міграцію та запустити `dart test`: тести міграцій створює друга команда.

Файли `*.g.dart` і `drift_schemas/` зберігаються в git.
