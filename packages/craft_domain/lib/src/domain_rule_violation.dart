/// Правила майстерні, які може порушити дія користувача.
///
/// Тут лише коди: текст для екрана бере з локалізації craft_presentation.
enum DomainRule {
  /// Проданий або тріснутий виріб більше не змінюється.
  pieceIsClosed,

  /// Продати можна лише готовий виріб.
  pieceIsNotFinished,

  /// Відправлене або скасоване замовлення більше не змінюється.
  orderIsClosed,

  /// Виконане нагадування більше не змінюється.
  reminderIsDone,
}

/// Дія суперечить правилу майстерні.
final class DomainRuleViolation implements Exception {
  const DomainRuleViolation(this.rule);

  final DomainRule rule;

  @override
  String toString() => 'DomainRuleViolation(${rule.name})';
}
