import 'package:craft_domain/craft_domain.dart';
import 'package:drift/drift.dart';

import 'calendar_day_converter.dart';

// Переліки зберігаються назвами, а не номерами: новий етап посередині не
// змінить старих записів. Перейменування значення потребує міграції.

@DataClassName('DesignRow')
class Designs extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().nullable()();

  /// Без зовнішнього ключа: інакше дизайн, виріб і фото посилалися б по колу.
  TextColumn get referencePhotoId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('PieceRow')
@TableIndex(name: 'pieces_stage', columns: {#stage})
@TableIndex(name: 'pieces_design', columns: {#designId})
class Pieces extends Table {
  TextColumn get id => text()();
  TextColumn get shortCode => text().unique()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get stage => textEnum<PieceStage>()();
  TextColumn get quality => textEnum<PieceQuality>()();
  TextColumn get designId => text().nullable().references(Designs, #id)();
  TextColumn get title => text().nullable()();
  IntColumn get priceMinor => integer().nullable()();
  DateTimeColumn get soldAt => dateTime().nullable()();
  TextColumn get focusDay =>
      text().map(const CalendarDayConverter()).nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Журнал переходів між етапами.
@DataClassName('StageTransitionRow')
@TableIndex(name: 'stage_transitions_batch', columns: {#batchId})
@TableIndex(name: 'stage_transitions_piece', columns: {#pieceId})
class StageTransitions extends Table {
  /// Порядок запису. Не залежить від годинника телефона, який можуть
  /// перевести назад.
  IntColumn get sequence => integer().autoIncrement()();
  TextColumn get id => text().unique()();
  TextColumn get pieceId => text().references(Pieces, #id)();
  TextColumn get fromStage => textEnum<PieceStage>()();
  TextColumn get toStage => textEnum<PieceStage>()();
  DateTimeColumn get changedAt => dateTime()();
  TextColumn get batchId => text()();
}

@DataClassName('OrderRow')
@TableIndex(name: 'orders_state', columns: {#state})
class Orders extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get state => textEnum<OrderState>()();
  TextColumn get customerName => text().nullable()();
  TextColumn get promisedDay =>
      text().map(const CalendarDayConverter()).nullable()();
  TextColumn get shippingText => text().nullable()();
  BoolColumn get shippingConfirmed =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('OrderItemRow')
@TableIndex(name: 'order_items_order', columns: {#orderId})
class OrderItems extends Table {
  TextColumn get id => text()();
  TextColumn get orderId => text().references(Orders, #id)();

  /// Рядок із виробом і є бронню, тому один виріб не може бути у двох рядках.
  TextColumn get pieceId =>
      text().nullable().unique().references(Pieces, #id)();
  TextColumn get wish => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('PhotoRow')
@TableIndex(name: 'photos_piece', columns: {#pieceId})
@TableIndex(name: 'photos_order', columns: {#orderId})
class Photos extends Table {
  TextColumn get id => text()();
  TextColumn get fileName => text().unique()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get pieceId => text().nullable().references(Pieces, #id)();
  TextColumn get orderId => text().nullable().references(Orders, #id)();
  TextColumn get stage => textEnum<PieceStage>().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('IdeaRow')
class Ideas extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();

  /// Текст ідеї. Назва `text` зайнята методом [Table.text].
  TextColumn get content => text().nullable()();
  TextColumn get audioFileName => text().nullable()();
  TextColumn get photoId => text().nullable().references(Photos, #id)();
  TextColumn get promotedPieceId => text().nullable().references(Pieces, #id)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('ReminderRow')
@TableIndex(name: 'reminders_order', columns: {#orderId})
@TableIndex(name: 'reminders_piece', columns: {#pieceId})
class Reminders extends Table {
  TextColumn get id => text()();
  TextColumn get orderId => text().nullable().references(Orders, #id)();
  TextColumn get pieceId => text().nullable().references(Pieces, #id)();
  TextColumn get stage => textEnum<PieceStage>().nullable()();
  TextColumn get day => text().map(const CalendarDayConverter())();
  TextColumn get window => textEnum<ReminderWindow>()();
  TextColumn get state => textEnum<ReminderState>()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
