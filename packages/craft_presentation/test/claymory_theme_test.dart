import 'package:craft_presentation/craft_presentation.dart';
import 'package:craft_presentation/src/shell/app_shell.dart';
import 'package:craft_presentation/src/theme/claymory_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_capture.dart';

const _navy = Color(0xFF1B2670);

void main() {
  for (final (brightness, background) in [
    (Brightness.dark, const Color(0xFF070C2B)),
    (Brightness.light, const Color(0xFFEEEFF9)),
  ]) {
    testWidgets('тема телефона $brightness задає тему застосунку', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(
        ClaymoryApp(capture: FakeCapture().dependencies),
      );
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(AppShell)));
      expect(theme.brightness, brightness);
      expect(theme.scaffoldBackgroundColor, background);
    });
  }

  test('у світлій темі кнопки мають темно-синій контур, у темній ні', () {
    final light = ClaymoryTheme.light(TargetPlatform.iOS).colorScheme;
    final dark = ClaymoryTheme.dark(TargetPlatform.iOS).colorScheme;

    expect(ClaymoryTheme.controlOutline(light).color, _navy);
    expect(ClaymoryTheme.controlOutline(dark).color.a, 0);
  });

  test('на Android працює вбудований Inter, на iPhone системний шрифт', () {
    String? fontOn(TargetPlatform platform) =>
        ClaymoryTheme.light(platform).textTheme.bodyLarge?.fontFamily;

    expect(fontOn(TargetPlatform.android), 'packages/craft_presentation/Inter');
    expect(fontOn(TargetPlatform.iOS), isNot(contains('Inter')));
  });
}
