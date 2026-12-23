import 'package:craft_presentation/craft_presentation.dart';
import 'package:craft_presentation/src/shell/add_menu.dart';
import 'package:craft_presentation/src/shell/shell_navigation_bar.dart';
import 'package:craft_presentation/src/widgets/claymory_icon.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_capture.dart';

const _shelfText = 'Полиця чекає на перший виріб';
const _workText = 'Тут буде все, що ти зараз робиш';
const _ordersText = 'Тут буде, кому що обіцяно';

Finder _tab(String label) => find.descendant(
  of: find.byType(ShellNavigationBar),
  matching: find.text(label),
);

Finder _menuItem(String label) =>
    find.descendant(of: find.byType(AddMenu), matching: find.text(label));

Future<void> _openApp(WidgetTester tester) async {
  await tester.pumpWidget(ClaymoryApp(capture: FakeCapture().dependencies));
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Finder get _addButton => find.byWidgetPredicate(
  (widget) => widget is ClaymoryIcon && widget.icon == ClaymoryIcons.add,
  description: 'кнопка «+»',
);

/// Екран розміром з узгоджений макет.
void _usePhoneScreen(WidgetTester tester, Size size) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('відкривається Полиця, вкладки перемикаються', (tester) async {
    _usePhoneScreen(tester, const Size(390, 844));
    await _openApp(tester);
    expect(find.text(_shelfText), findsOneWidget);

    await _tap(tester, _tab('Робота'));
    expect(find.text(_workText), findsOneWidget);
    expect(find.text(_shelfText), findsNothing);

    await _tap(tester, _tab('Замовлення'));
    expect(find.text(_ordersText), findsOneWidget);

    await _tap(tester, _tab('Ще'));
    expect(find.text('Скриня перемог'), findsOneWidget);

    await _tap(tester, _tab('Полиця'));
    expect(find.text(_shelfText), findsOneWidget);
  });

  testWidgets('«+» на кожній вкладці відкриває меню з трьома діями', (
    tester,
  ) async {
    _usePhoneScreen(tester, const Size(390, 844));
    await _openApp(tester);

    for (final label in ['Полиця', 'Робота', 'Замовлення', 'Ще']) {
      await _tap(tester, _tab(label));
      await _tap(tester, _addButton);

      for (final item in ['Виріб', 'Замовлення', 'Ідея']) {
        expect(_menuItem(item), findsOneWidget, reason: '$label: $item');
      }

      await _tap(tester, _menuItem('Закрити'));
      expect(find.byType(AddMenu), findsNothing);
    }
  });

  testWidgets('вибір у меню закриває його й відповідає повідомленням', (
    tester,
  ) async {
    _usePhoneScreen(tester, const Size(390, 844));
    await _openApp(tester);

    await _tap(tester, _addButton);
    await tester.tap(_menuItem('Замовлення'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(AddMenu), findsNothing);
    expect(find.text('Ця дія ще готується'), findsOneWidget);
  });

  testWidgets('розділи вкладки «Ще» відкриваються й повертають назад', (
    tester,
  ) async {
    _usePhoneScreen(tester, const Size(390, 844));
    await _openApp(tester);
    await _tap(tester, _tab('Ще'));

    const sections = {
      'Ідеї': 'Тут житимуть твої ідеї',
      'Скриня перемог': 'Тут збереться все, що вдалося',
      'Налаштування': 'Тут будуть відпочинок, нагадування й резервна копія',
    };

    for (final MapEntry(key: title, value: emptyText) in sections.entries) {
      await _tap(tester, find.text(title));
      expect(find.text(emptyText), findsOneWidget);

      await _tap(tester, find.byType(IconButton));
      expect(find.text(emptyText), findsNothing);
    }
  });

  testWidgets('найбільший текст на малому екрані ніде не виходить за межі', (
    tester,
  ) async {
    _usePhoneScreen(tester, const Size(320, 568));
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _openApp(tester);

    // Якщо щось не вміщується, Flutter сам повідомляє про помилку в тесті.
    for (final label in ['Робота', 'Замовлення', 'Ще', 'Полиця']) {
      await _tap(tester, _tab(label));
    }
    await _tap(tester, _addButton);

    expect(find.byType(AddMenu), findsOneWidget);
  });

  testWidgets('кнопки мають підписи й достатній розмір для дотику', (
    tester,
  ) async {
    _usePhoneScreen(tester, const Size(390, 844));
    final semantics = tester.ensureSemantics();
    await _openApp(tester);

    for (final label in ['Полиця', 'Ще']) {
      await _tap(tester, _tab(label));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    }

    semantics.dispose();
  });
}
