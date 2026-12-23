import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Не дає непомітно повернути хмарні копії, інтернет або збір статистики.
void main() {
  String read(String path) => File(path).readAsStringSync();

  test('Android не копіює дані в Google Drive', () {
    final manifest = read('android/app/src/main/AndroidManifest.xml');

    expect(manifest, contains('android:allowBackup="false"'));
  });

  test('робоча збірка Android не має дозволу на інтернет', () {
    final main = read('android/app/src/main/AndroidManifest.xml');
    final release = read('android/app/src/release/AndroidManifest.xml');

    expect(main, isNot(contains('android.permission.INTERNET')));
    expect(
      release,
      contains('"android.permission.INTERNET" tools:node="remove"'),
    );
  });

  test('iPhone виключає папку майстерні з iCloud', () {
    final delegate = read('ios/Runner/AppDelegate.swift');

    expect(delegate, contains('try prepareStudioFolder()'));
    expect(delegate, contains('isExcludedFromBackup = true'));
  });

  test('серед пакетів немає аналітики та звітів про збої', () {
    final packages = RegExp(
      r'^  (\w+):$',
      multiLine: true,
    ).allMatches(read('../pubspec.lock')).map((match) => match.group(1)!);
    final forbidden = RegExp(
      'firebase|analytics|crashlytics|sentry|bugsnag|datadog|mixpanel|'
      'amplitude|appsflyer|posthog',
    );

    expect(packages, isNotEmpty);
    expect(packages.where(forbidden.hasMatch), isEmpty);
  });
}
