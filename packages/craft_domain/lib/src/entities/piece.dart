import '../domain_rule_violation.dart';
import 'calendar_day.dart';

/// Етапи виробництва за порядком. Будь-який можна пропустити.
enum PieceStage {
  forming,
  drying,
  bisqueFiring,
  glazing,
  glazeFiring,
  finished;

  /// Наступний етап або null, якщо виріб уже готовий.
  PieceStage? get next => this == finished ? null : values[index + 1];
}

enum PieceQuality { sellable, broken }

/// Один фізичний виріб.
final class Piece {
  Piece({
    required this.id,
    required this.shortCode,
    required this.createdAt,
    this.stage = PieceStage.forming,
    this.quality = PieceQuality.sellable,
    this.designId,
    this.title,
    this.priceMinor,
    this.soldAt,
    this.focusDay,
    this.notes,
  }) {
    final price = priceMinor;
    if (price != null && price < 0) {
      throw ArgumentError.value(price, 'priceMinor', "Ціна не може бути від'ємною");
    }
  }

  final String id;
  final String shortCode;
  final DateTime createdAt;
  final PieceStage stage;
  final PieceQuality quality;

  /// Спільний дизайн серії.
  final String? designId;
  final String? title;

  /// Ціна в копійках.
  final int? priceMinor;
  final DateTime? soldAt;

  /// День, на який виріб вибрано у фокус.
  final CalendarDay? focusDay;
  final String? notes;

  bool get isClosed => soldAt != null || quality == PieceQuality.broken;

  /// Чи показувати виріб як готовий до продажу («Є зараз»).
  ///
  /// Бронь зберігається лише в рядку замовлення, тому виріб про неї не знає
  /// й отримує відповідь ззовні.
  bool isAvailable({required bool isReserved}) =>
      stage == PieceStage.finished && canBeReserved(isReserved: isReserved);

  /// Чи можна пообіцяти виріб клієнтові. Етап не важливий: річ під замовлення
  /// часто ще в роботі.
  bool canBeReserved({required bool isReserved}) => !isClosed && !isReserved;

  /// Переводить на будь-який етап: уперед, назад або з пропуском.
  Piece moveTo(PieceStage newStage) {
    _ensureOpen();
    return _copyWith(stage: newStage);
  }

  /// Те, що людина розповіла про щойно доданий виріб. Null означає «порожньо».
  Piece describe({
    required PieceStage stage,
    required String? title,
    required int? priceMinor,
  }) {
    _ensureOpen();
    return Piece(
      id: id,
      shortCode: shortCode,
      createdAt: createdAt,
      stage: stage,
      quality: quality,
      designId: designId,
      title: title,
      priceMinor: priceMinor,
      soldAt: soldAt,
      focusDay: focusDay,
      notes: notes,
    );
  }

  /// Додає виріб до серії зі спільним дизайном [designId].
  Piece joinSeries(String designId) {
    _ensureOpen();
    return _copyWith(designId: designId);
  }

  /// Ще один такий самий фізичний виріб із власним кодом.
  Piece copyAs({required String id, required String shortCode}) {
    _ensureOpen();
    return _copyWith(id: id, shortCode: shortCode);
  }

  Piece markBroken() {
    _ensureOpen();
    return _copyWith(quality: PieceQuality.broken);
  }

  Piece markSold(DateTime at) {
    _ensureOpen();
    if (stage != PieceStage.finished) {
      throw const DomainRuleViolation(DomainRule.pieceIsNotFinished);
    }
    return _copyWith(soldAt: at);
  }

  void _ensureOpen() {
    if (isClosed) {
      throw const DomainRuleViolation(DomainRule.pieceIsClosed);
    }
  }

  Piece _copyWith({
    String? id,
    String? shortCode,
    PieceStage? stage,
    PieceQuality? quality,
    String? designId,
    DateTime? soldAt,
  }) =>
      Piece(
        id: id ?? this.id,
        shortCode: shortCode ?? this.shortCode,
        createdAt: createdAt,
        stage: stage ?? this.stage,
        quality: quality ?? this.quality,
        designId: designId ?? this.designId,
        title: title,
        priceMinor: priceMinor,
        soldAt: soldAt ?? this.soldAt,
        focusDay: focusDay,
        notes: notes,
      );
}
