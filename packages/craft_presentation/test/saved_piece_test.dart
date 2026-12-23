import 'package:craft_domain/craft_domain.dart';
import 'package:craft_presentation/craft_presentation.dart';
import 'package:craft_presentation/src/capture/capture_screen.dart';
import 'package:craft_presentation/src/widgets/action_buttons.dart';
import 'package:craft_presentation/src/widgets/claymory_icon.dart';
import 'package:craft_presentation/src/widgets/labeled_field.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_capture.dart';

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Finder _field(String label) => find.descendant(
  of: find.widgetWithText(LabeledField, label),
  matching: find.byType(TextField),
);

Finder get _done => find.widgetWithText(PrimaryButton, 'Готово');

Finder get _close => find.byWidgetPredicate(
  (widget) => widget is ClaymoryIcon && widget.icon == ClaymoryIcons.close,
);

Future<void> _openCamera(WidgetTester tester, FakeCapture fake) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(390, 844);
  addTearDown(tester.view.reset);

  await tester.pumpWidget(ClaymoryApp(capture: fake.dependencies));
  await tester.pumpAndSettle();
  final navigator = tester.state<NavigatorState>(find.byType(Navigator));
  navigator
      .push(
        MaterialPageRoute<void>(
          builder: (_) => CaptureScreen(
            dependencies: fake.dependencies,
            stage: PieceStage.forming,
          ),
        ),
      )
      .ignore();
  await tester.pumpAndSettle();
}

Future<FakeCapture> _savePiece(WidgetTester tester) async {
  final fake = FakeCapture();
  await _openCamera(tester, fake);
  await _tap(tester, find.text('Без фото'));
  expect(find.text('Виріб збережено'), findsOneWidget);
  return fake;
}

void main() {
  testWidgets('назва, ціна й етап зберігаються разом із «Готово»', (
    tester,
  ) async {
    final fake = await _savePiece(tester);

    await _tap(tester, find.text('Етап'));
    await _tap(tester, find.text('Глазурування'));
    expect(fake.store.pieces.single.stage, PieceStage.glazing);

    await tester.enterText(_field('Назва'), ' Свічник ');
    await tester.enterText(_field('Ціна, ₴'), '320,5');
    await _tap(tester, _done);

    final piece = fake.store.pieces.single;
    expect(piece.title, 'Свічник');
    expect(piece.priceMinor, 32050);
    expect(piece.stage, PieceStage.glazing);
    expect(find.byType(CaptureScreen), findsNothing);
  });

  testWidgets('хрестик теж зберігає введене', (tester) async {
    final fake = await _savePiece(tester);

    await tester.enterText(_field('Назва'), 'Чашка');
    await _tap(tester, _close);

    expect(fake.store.pieces.single.title, 'Чашка');
    expect(find.byType(CaptureScreen), findsNothing);
  });

  testWidgets('схований застосунок зберігає введене', (tester) async {
    final fake = await _savePiece(tester);
    await tester.enterText(_field('Назва'), 'Чашка');

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed)
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();

    expect(fake.store.pieces.single.title, 'Чашка');
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });

  testWidgets('у ціні можна набрати лише число', (tester) async {
    await _savePiece(tester);

    await tester.enterText(_field('Ціна, ₴'), '12,345 грн');

    expect(find.text('12,34'), findsOneWidget);
  });

  testWidgets('помилка запису лишає введене на екрані', (tester) async {
    final fake = await _savePiece(tester);
    await tester.enterText(_field('Назва'), 'Чашка');
    fake.store.failOnSave = true;

    await tester.tap(_done);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Зміни не збереглися. Спробуй ще раз.'), findsOneWidget);
    expect(find.text('Чашка'), findsOneWidget);

    fake.store.failOnSave = false;
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await _tap(tester, _done);
    expect(fake.store.pieces.single.title, 'Чашка');
  });

  testWidgets('фото з галереї стає виробом і отримує мініатюру', (
    tester,
  ) async {
    final fake = FakeCapture()
      ..pickGalleryPhoto = (() async => 'gallery.jpg');
    await _openCamera(tester, fake);

    await _tap(tester, find.text('Галерея'));

    expect(find.text('Виріб збережено'), findsOneWidget);
    final photo = fake.store.photos.single;
    expect(photo.pieceId, fake.store.pieces.single.id);
    expect(fake.thumbnails.requested, [photo.fileName]);
    expect(fake.camera.isRunning, isFalse);
  });

  testWidgets('якщо в галереї передумали, камера повертається', (tester) async {
    final fake = FakeCapture();
    await _openCamera(tester, fake);

    await _tap(tester, find.text('Галерея'));

    expect(find.byKey(FakeCamera.previewKey), findsOneWidget);
    expect(fake.camera.startCount, 2);
    expect(fake.store.pieces, isEmpty);
  });

  testWidgets('галерея працює без дозволу на камеру й не просить його знову', (
    tester,
  ) async {
    final fake = FakeCapture()..camera.issue = CameraIssue.denied;
    await _openCamera(tester, fake);

    await _tap(tester, find.text('Взяти фото з галереї'));
    expect(find.text('Камера поки вимкнена'), findsOneWidget);
    expect(fake.camera.startCount, 1);

    fake.pickGalleryPhoto = () async => 'gallery.jpg';
    await _tap(tester, find.text('Взяти фото з галереї'));
    expect(fake.store.photos, hasLength(1));
  });
}
