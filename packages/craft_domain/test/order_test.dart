import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 23, 10);

  Order order({OrderState state = OrderState.created, List<OrderItem>? items}) =>
      Order(id: 'order-1', createdAt: now, state: state, items: items ?? []);

  test('замовлення може існувати без рядків', () {
    expect(order().items, isEmpty);
    expect(order().state, OrderState.created);
  });

  test('скасування знімає бронь і зберігає побажання', () {
    final cancelled = order(
      items: [
        OrderItem(id: 'item-1', pieceId: 'piece-1'),
        OrderItem(id: 'item-2', pieceId: 'piece-2', wish: 'синя чашка'),
        OrderItem(id: 'item-3', wish: 'велика миска'),
      ],
    ).moveTo(OrderState.cancelled);

    expect(cancelled.state, OrderState.cancelled);
    expect(cancelled.items.map((item) => item.pieceId), everyElement(isNull));
    expect(cancelled.items.map((item) => item.wish), [
      'синя чашка',
      'велика миска',
    ]);
  });

  test('відправлене замовлення зберігає зв’язок із виробом', () {
    final sent = order(
      state: OrderState.toPack,
      items: [OrderItem(id: 'item-1', pieceId: 'piece-1')],
    ).moveTo(OrderState.sent);

    expect(sent.items.single.pieceId, 'piece-1');
  });

  test('закрите замовлення не змінюється', () {
    for (final state in [OrderState.sent, OrderState.cancelled]) {
      expect(
        () => order(state: state).moveTo(OrderState.toPack),
        throwsA(
          isA<DomainRuleViolation>().having(
            (error) => error.rule,
            'rule',
            DomainRule.orderIsClosed,
          ),
        ),
        reason: state.name,
      );
    }
  });

  test('рядок без виробу й побажання відхилено', () {
    expect(() => OrderItem(id: 'item-1', wish: ' '), throwsArgumentError);
  });
}
