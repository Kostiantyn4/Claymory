import 'package:craft_domain/craft_domain.dart';
import 'package:craft_presentation/craft_presentation.dart';
import 'package:craft_presentation/src/capture/capture_screen.dart';
import 'package:craft_presentation/src/capture/viewfinder.dart';
import 'package:craft_presentation/src/shell/add_menu.dart';
import 'package:craft_presentation/src/shell/shell_navigation_bar.dart';
import 'package:craft_presentation/src/widgets/action_buttons.dart';
import 'package:craft_presentation/src/widgets/claymory_icon.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_capture.dart';

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Finder _iconButton(ClaymoryIcons icon) => find.byWidgetPredicate(
  (widget) => widget is ClaymoryIcon && widget.icon == icon,
);

Finder get _shutter => find.byType(ShutterButton);

/// Відкриває камеру так, як це робить людина: вкладка, «+», «Виріб».
Future<void> _openCamera(
  WidgetTester tester,
  FakeCapture fake, {
  String tab = 'Полиця',
  Size size = const Size(390, 844),
}) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(ClaymoryApp(capture: fake.dependencies));
  await tester.pumpAndSettle();
  await _tap(
    tester,
    find.descendant(
      of: find.byType(ShellNavigationBar),
      matching: find.text(tab),
    ),
  );
  await _tap(tester, _iconButton(ClaymoryIcons.add));
  await _tap(
    tester,
    find.descendant(of: find.byType(AddMenu), matching: find.text('Виріб')),
  );
}

void main() {
  for (final (tab, stage) in [
    ('Полиця', PieceStage.finished),
    ('Робота', PieceStage.forming),
  ]) {
    testWidgets('фото з вкладки «$tab» створює виріб на етапі $stage', (
      tester,
    ) async {
      final fake = FakeCapture();
      await _openCamera(tester, fake, tab: tab);
      expect(find.byKey(FakeCamera.previewKey), findsOneWidget);

      await _tap(tester, _shutter);

      expect(fake.store.pieces.single.stage, stage);
      expect(fake.store.photos.single.stage, stage);
      expect(find.text('Виріб збережено'), findsOneWidget);
      expect(find.text('Код 2312-01'), findsOneWidget);

      await _tap(tester, find.widgetWithText(PrimaryButton, 'Готово'));
      expect(find.byType(CaptureScreen), findsNothing);
      expect(fake.store.pieces, hasLength(1));
    });
  }

  testWidgets('виріб можна зберегти без фото', (tester) async {
    final fake = FakeCapture();
    await _openCamera(tester, fake);

    await _tap(tester, find.text('Без фото'));

    expect(fake.store.pieces, hasLength(1));
    expect(fake.store.photos, isEmpty);
    expect(find.text('Виріб збережено'), findsOneWidget);
  });

  testWidgets('закрита камера нічого не створює', (tester) async {
    final fake = FakeCapture();
    await _openCamera(tester, fake);

    await _tap(tester, _iconButton(ClaymoryIcons.close));

    expect(find.byType(CaptureScreen), findsNothing);
    expect(fake.store.pieces, isEmpty);
    expect(fake.camera.isRunning, isFalse);
  });

  testWidgets('без дозволу є шлях до налаштувань і збереження без фото', (
    tester,
  ) async {
    final fake = FakeCapture()..camera.issue = CameraIssue.denied;
    await _openCamera(tester, fake);
    expect(find.text('Камера поки вимкнена'), findsOneWidget);

    await _tap(tester, find.text('Відкрити Налаштування'));
    expect(fake.settingsOpened, 1);

    await _tap(tester, find.text('Без фото'));
    expect(fake.store.pieces, hasLength(1));
  });

  testWidgets('без камери виріб усе одно можна зберегти', (tester) async {
    final fake = FakeCapture()..camera.issue = CameraIssue.unavailable;
    await _openCamera(tester, fake);
    expect(find.text('Камера зараз недоступна'), findsOneWidget);

    await _tap(tester, find.text('Без фото'));

    expect(find.text('Виріб збережено'), findsOneWidget);
  });

  testWidgets('помилка бази не губить фото, повтор зберігає виріб', (
    tester,
  ) async {
    final fake = FakeCapture()..store.failOnSave = true;
    await _openCamera(tester, fake);

    await _tap(tester, _shutter);
    expect(find.text('Фото в безпеці, виріб ще ні'), findsOneWidget);

    fake.store.failOnSave = false;
    await _tap(tester, find.text('Спробувати ще раз'));

    expect(find.text('Виріб збережено'), findsOneWidget);
    expect(fake.store.pieces, hasLength(1));
  });

  testWidgets('невдалий знімок пояснюється, камера лишається', (tester) async {
    final fake = FakeCapture()..camera.failOnTakePhoto = true;
    await _openCamera(tester, fake);

    await tester.tap(_shutter);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Фото не збереглося. Спробуй ще раз.'), findsOneWidget);
    expect(find.byKey(FakeCamera.previewKey), findsOneWidget);
  });

  testWidgets('схований застосунок звільняє камеру', (tester) async {
    final fake = FakeCapture();
    await _openCamera(tester, fake);

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed)
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();
    expect(fake.camera.isRunning, isFalse);
    expect(find.byKey(FakeCamera.previewKey), findsNothing);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.byKey(FakeCamera.previewKey), findsOneWidget);
  });

  testWidgets('найбільший текст на малому екрані вміщується', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final fake = FakeCapture();
    await _openCamera(tester, fake, size: const Size(320, 568));

    // Якщо щось не вміщується, Flutter сам повідомляє про помилку в тесті.
    await _tap(tester, _shutter);

    expect(find.text('Виріб збережено'), findsOneWidget);
  });

  testWidgets('кнопки камери мають підписи й достатній розмір', (tester) async {
    final semantics = tester.ensureSemantics();
    await _openCamera(tester, FakeCapture());

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

    semantics.dispose();
  });
}
