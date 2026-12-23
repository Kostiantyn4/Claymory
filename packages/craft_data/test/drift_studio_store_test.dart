import 'dart:io';

import 'package:craft_data/src/database/drift_studio_store.dart';
import 'package:craft_data/src/database/studio_database.dart';
import 'package:craft_data/src/system/new_uuid.dart';
import 'package:craft_domain/craft_domain.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 23, 10, 15, 30, 123);

  Piece piece(String id, {PieceStage stage = PieceStage.forming}) =>
      Piece(id: id, shortCode: '2312-$id', createdAt: now, stage: stage);

  late StudioDatabase database;
  late DriftStudioStore store;

  // Тест із файлом відкриває другу базу навмисно.
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  setUp(() {
    database = StudioDatabase(NativeDatabase.memory());
    store = DriftStudioStore(database);
  });

  tearDown(() => store.close());

  Future<void> save(List<Piece> pieces) =>
      store.transaction((transaction) => transaction.savePieces(pieces));

  Future<Piece> load(String id) => store.transaction(
    (transaction) async => (await transaction.piecesByIds({id})).single,
  );

  Future<int> journalLength() async =>
      (await database.select(database.stageTransitions).get()).length;

  MovePieces movePieces({NewId newId = newUuid}) =>
      MovePieces(store: store, newId: newId, now: () => now);

  test('схема бази відповідає опису таблиць', () async {
    await database.validateDatabaseSchema();
  });

  group('виріб', () {
    test('зберігається й читається з усіма полями', () async {
      await database
          .into(database.designs)
          .insert(DesignsCompanion.insert(id: 'design-1'));
      await save([
        Piece(
          id: '01',
          shortCode: '2312-01',
          createdAt: now,
          stage: PieceStage.finished,
          quality: PieceQuality.broken,
          designId: 'design-1',
          title: 'Синя чашка',
          priceMinor: 45000,
          soldAt: now,
          focusDay: CalendarDay(2026, 12, 24),
          notes: 'Скол на вінцях',
        ),
      ]);

      final loaded = await load('01');

      expect(loaded.shortCode, '2312-01');
      expect(loaded.createdAt, now);
      expect(loaded.stage, PieceStage.finished);
      expect(loaded.quality, PieceQuality.broken);
      expect(loaded.designId, 'design-1');
      expect(loaded.title, 'Синя чашка');
      expect(loaded.priceMinor, 45000);
      expect(loaded.soldAt, now);
      expect(loaded.focusDay, CalendarDay(2026, 12, 24));
      expect(loaded.notes, 'Скол на вінцях');
    });

    test('стерта назва стирається і в базі', () async {
      await save([
        Piece(id: '01', shortCode: '2312-01', createdAt: now, title: 'Чашка'),
      ]);
      await save([piece('01')]);

      expect((await load('01')).title, isNull);
    });

    test('однаковий короткий код відхилено', () async {
      await save([piece('01')]);

      await expectLater(
        save([Piece(id: '02', shortCode: '2312-01', createdAt: now)]),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('перехід', () {
    test('змінює етап і журнал разом', () async {
      await save([piece('01'), piece('02', stage: PieceStage.drying)]);

      final move = await movePieces()(['01', '02'], PieceStage.bisqueFiring);

      expect(move!.movedCount, 2);
      expect((await load('01')).stage, PieceStage.bisqueFiring);
      expect((await load('02')).stage, PieceStage.bisqueFiring);
      final records = await store.transaction(
        (transaction) => transaction.transitionsByBatch(move.batchId),
      );
      expect(records.map((item) => item.from), [
        PieceStage.forming,
        PieceStage.drying,
      ]);
      expect(records.map((item) => item.changedAt), everyElement(now));
    });

    test('після помилки в журналі етап не змінюється', () async {
      await save([piece('01'), piece('02')]);

      // Однаковий id двох записів журналу база відхиляє.
      await expectLater(
        movePieces(newId: () => 'same-id')(['01', '02'], PieceStage.drying),
        throwsA(isA<Exception>()),
      );

      expect((await load('01')).stage, PieceStage.forming);
      expect((await load('02')).stage, PieceStage.forming);
      expect(await journalLength(), 0);
    });

    test('скасування повертає власний етап кожного виробу', () async {
      await save([piece('01'), piece('02', stage: PieceStage.drying)]);
      final move = await movePieces()(['01', '02'], PieceStage.finished);

      expect(await UndoMove(store: store)(move!.batchId), 2);

      expect((await load('01')).stage, PieceStage.forming);
      expect((await load('02')).stage, PieceStage.drying);
      expect(await journalLength(), 0);
    });

    test('скасування не чіпає пізніших переходів з тим самим часом', () async {
      await save([piece('01')]);
      final first = await movePieces()(['01'], PieceStage.drying);
      await movePieces()(['01'], PieceStage.bisqueFiring);
      await movePieces()(['01'], PieceStage.drying);

      expect(await UndoMove(store: store)(first!.batchId), 0);

      expect((await load('01')).stage, PieceStage.drying);
      expect(await journalLength(), 3);
    });
  });

  group('бронь', () {
    setUp(() async {
      await save([piece('01')]);
      for (final id in ['order-1', 'order-2']) {
        await database
            .into(database.orders)
            .insert(
              OrdersCompanion.insert(
                id: id,
                createdAt: now,
                state: OrderState.created,
              ),
            );
      }
    });

    Future<void> addItem(String id, String orderId, {String? pieceId}) =>
        database
            .into(database.orderItems)
            .insert(
              OrderItemsCompanion.insert(
                id: id,
                orderId: orderId,
                pieceId: Value(pieceId),
                wish: const Value('синя чашка'),
              ),
            );

    test('другу бронь того самого виробу відхилено', () async {
      await addItem('item-1', 'order-1', pieceId: '01');

      await expectLater(
        addItem('item-2', 'order-2', pieceId: '01'),
        throwsA(isA<Exception>()),
      );
    });

    test('побажань без виробу може бути кілька', () async {
      await addItem('item-1', 'order-1');
      await addItem('item-2', 'order-1');

      expect(await database.select(database.orderItems).get(), hasLength(2));
    });

    test('бронь неіснуючого виробу відхилено', () async {
      await expectLater(
        addItem('item-1', 'order-1', pieceId: 'missing'),
        throwsA(isA<Exception>()),
      );
    });
  });

  test('дані лишаються після закриття застосунку', () async {
    final folder = await Directory.systemTemp.createTemp('claymory_test');
    addTearDown(() => folder.delete(recursive: true));
    final file = File('${folder.path}/studio.sqlite');

    final before = DriftStudioStore.open(file);
    await before.transaction(
      (transaction) => transaction.savePieces([piece('01')]),
    );
    await before.close();

    final after = DriftStudioStore.open(file);
    final pieces = await after.transaction(
      (transaction) => transaction.piecesByIds({'01'}),
    );
    await after.close();

    expect(pieces.single.shortCode, '2312-01');
  });
}
