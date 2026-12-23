import 'package:craft_presentation/craft_presentation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('застосунок запускається українською', (tester) async {
    await tester.pumpWidget(const ClaymoryApp());
    await tester.pumpAndSettle();

    expect(find.text('Полиця чекає на перший виріб'), findsOneWidget);
  });
}
