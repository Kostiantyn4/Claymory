import '../domain_rule_violation.dart';
import 'calendar_day.dart';
import 'order_item.dart';

enum OrderState {
  created,
  waitingForPiece,
  toPack,
  sent,
  cancelled;

  bool get isClosed => this == sent || this == cancelled;
}

/// Замовлення клієнта. Рядків може не бути: досить самого скріншота.
final class Order {
  Order({
    required this.id,
    required this.createdAt,
    this.state = OrderState.created,
    List<OrderItem> items = const [],
    this.customerName,
    this.promisedDay,
    this.shippingText,
    this.shippingConfirmed = false,
  }) : items = List.unmodifiable(items);

  final String id;
  final DateTime createdAt;
  final OrderState state;
  final List<OrderItem> items;
  final String? customerName;
  final CalendarDay? promisedDay;
  final String? shippingText;

  /// Людина перевірила дані доставки.
  final bool shippingConfirmed;

  /// Змінює стан відкритого замовлення.
  ///
  /// Скасування знімає бронь з усіх виробів, а побажання зберігає.
  Order moveTo(OrderState newState) {
    if (state.isClosed) {
      throw const DomainRuleViolation(DomainRule.orderIsClosed);
    }
    return Order(
      id: id,
      createdAt: createdAt,
      state: newState,
      items: newState == OrderState.cancelled
          ? items.map((item) => item.withoutPiece()).nonNulls.toList()
          : items,
      customerName: customerName,
      promisedDay: promisedDay,
      shippingText: shippingText,
      shippingConfirmed: shippingConfirmed,
    );
  }
}
