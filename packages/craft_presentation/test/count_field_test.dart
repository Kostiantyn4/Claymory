import 'package:craft_domain/craft_domain.dart';
import 'package:craft_presentation/craft_presentation.dart';
import 'package:craft_presentation/l10n/generated/app_localizations.dart';
import 'package:craft_presentation/src/capture/capture_screen.dart';
import 'package:craft_presentation/src/widgets/action_buttons.dart';
import 'package:craft_presentation/src/widgets/claymory_icon.dart';
import 'package:craft_presentation/src/widgets/count_field.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_capture.dart';

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// Зберігає виріб без фото й лишає відкритими його деталі.
Future<FakeCapture> _openDetails(
  WidgetTester tester, {
  Size size = const Size(390, 844),
}) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.reset);

  final fake = FakeCapture();
  await tester.pumpWidget(ClaymoryApp(capture: fake.dependencies));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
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
  await _tap(tester, find.text('Без фото'));
  return fake;
}

Finder get _more => find.byTooltip('Більше');
Finder get _less => find.byTooltip('Менше');
Finder get _done => find.widgetWithText(PrimaryButton, 'Готово');

void main() {
  testWidgets('«Готово» створює стільки виробів, скільки вибрано', (
    tester,
  ) async {
    final fake = await _openDetails(tester);
    expect(find.text('1 шт'), findsOneWidget);

    await _tap(tester, _more);
    await _tap(tester, _more);
    await _tap(tester, _more);
    await _tap(tester, _less);
    expect(find.text('3 шт'), findsOneWidget);
    expect(fake.store.pieces, hasLength(1));

    await _tap(tester, _done);

    expect(fake.store.pieces, hasLength(3));
    expect(
      fake.store.pieces.map((piece) => piece.designId).toSet(),
      {fake.store.designs.single.id},
    );
    expect(find.byType(CaptureScreen), findsNothing);
  });

  testWidgets('хрестик теж створює вибрану кількість', (tester) async {
    final fake = await _openDetails(tester);
    await _tap(tester, _more);

    await _tap(
      tester,
      find.byWidgetPredicate(
        (widget) => widget is ClaymoryIcon && widget.icon == ClaymoryIcons.close,
      ),
    );

    expect(fake.store.pieces, hasLength(2));
  });

  testWidgets('схований застосунок копій ще не створює', (tester) async {
    final fake = await _openDetails(tester);
    await _tap(tester, _more);

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed)
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();

    expect(fake.store.pieces, hasLength(1));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('2 шт'), findsOneWidget);
  });

  testWidgets('помилка лишає вибрану кількість на екрані', (tester) async {
    final fake = await _openDetails(tester);
    await _tap(tester, _more);
    fake.store.failOnSave = true;

    await tester.tap(_done);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Серія не збереглася. Спробуй ще раз.'), findsOneWidget);
    expect(find.text('2 шт'), findsOneWidget);
    expect(fake.store.pieces, hasLength(1));

    // Повідомлення має зникнути, поки тест ще триває.
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('кількість не виходить за межі', (tester) async {
    final changes = <int>[];
    Future<void> show(int count) => tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Center(
            child: CountField(count: count, max: 3, onChanged: changes.add),
          ),
        ),
      ),
    );

    await show(1);
    await tester.tap(_less);
    await show(3);
    await tester.tap(_more);
    expect(changes, isEmpty);

    await tester.tap(_less);
    expect(changes, [2]);
  });

  testWidgets('найбільший текст на малому екрані вміщується', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await _openDetails(tester, size: const Size(320, 568));
    await tester.ensureVisible(_more);
    await tester.pumpAndSettle();

    expect(find.byType(CountField), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
