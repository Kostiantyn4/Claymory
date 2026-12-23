import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Застосунок просить лише камеру.
void main() {
  test('Android не отримує мікрофона та спільної пам’яті', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();

    for (final permission in ['RECORD_AUDIO', 'WRITE_EXTERNAL_STORAGE']) {
      expect(
        manifest,
        contains('"android.permission.$permission" tools:node="remove"'),
      );
    }
  });

  test('iPhone пояснює, навіщо камера, і не просить мікрофона', () {
    final info = File('ios/Runner/Info.plist').readAsStringSync();

    expect(info, contains('<key>NSCameraUsageDescription</key>'));
    expect(info, isNot(contains('NSMicrophoneUsageDescription')));
  });
}
