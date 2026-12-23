import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

import 'support/in_memory_studio_store.dart';

void main() {
  final now = DateTime.utc(2026, 12, 23, 10);

  Piece piece(String id, {PieceStage stage = PieceStage.forming}) =>
      Piece(id: id, shortCode: '2312-$id', createdAt: now, stage: stage);

  late InMemoryStudioStore store;
  late MovePieces movePieces;
  late UndoMove undoMove;

  void setUpStudio(List<Piece> pieces) {
    var lastId = 0;
    store = InMemoryStudioStore(pieces);
    movePieces = MovePieces(
      store: store,
      newId: () => 'id-${++lastId}',
      now: () => now,
    );
    undoMove = UndoMove(store: store);
  }

  group('перехід', () {
    test('стрибок із ліпки в готово створює один запис', () async {
      setUpStudio([piece('01')]);

      final move = await movePieces(['01'], PieceStage.finished);

      expect(move!.movedCount, 1);
      expect(store.piece('01').stage, PieceStage.finished);
      final record = store.transitions.single;
      expect(record.pieceId, '01');
      expect(record.from, PieceStage.forming);
      expect(record.to, PieceStage.finished);
      expect(record.changedAt, now);
      expect(record.batchId, move.batchId);
    });

    test('на той самий етап нічого не записує', () async {
      setUpStudio([piece('01', stage: PieceStage.drying)]);

      expect(await movePieces(['01'], PieceStage.drying), isNull);
      expect(store.transitions, isEmpty);
    });

    test('уся піч переходить однією дією', () async {
      setUpStudio([
        piece('01', stage: PieceStage.drying),
        piece('02', stage: PieceStage.drying),
        piece('03'),
      ]);

      final move = await movePieces([
        '01',
        '02',
        '03',
        '01',
      ], PieceStage.bisqueFiring);

      expect(move!.movedCount, 3);
      expect(store.transitions, hasLength(3));
      expect(
        store.transitions.map((item) => item.batchId),
        everyElement(move.batchId),
      );
    });

    test('проданий і тріснутий вироби пропускає', () async {
      setUpStudio([
        piece('01', stage: PieceStage.finished).markSold(now),
        piece('02', stage: PieceStage.drying).markBroken(),
        piece('03', stage: PieceStage.drying),
      ]);

      final move = await movePieces([
        '01',
        '02',
        '03',
      ], PieceStage.bisqueFiring);

      expect(move!.movedCount, 1);
      expect(store.piece('01').stage, PieceStage.finished);
      expect(store.piece('02').stage, PieceStage.drying);
      expect(store.piece('03').stage, PieceStage.bisqueFiring);
    });

    test('після помилки не змінюється жоден виріб', () async {
      setUpStudio([piece('01'), piece('02')]);
      store.failOnAddTransitions = true;

      await expectLater(
        movePieces(['01', '02'], PieceStage.drying),
        throwsStateError,
      );

      expect(store.piece('01').stage, PieceStage.forming);
      expect(store.piece('02').stage, PieceStage.forming);
      expect(store.transitions, isEmpty);
    });
  });

  group('скасування', () {
    test('повертає кожному виробу його власний попередній етап', () async {
      setUpStudio([piece('01'), piece('02', stage: PieceStage.drying)]);
      final move = await movePieces(['01', '02'], PieceStage.bisqueFiring);

      expect(await undoMove(move!.batchId), 2);

      expect(store.piece('01').stage, PieceStage.forming);
      expect(store.piece('02').stage, PieceStage.drying);
      expect(store.transitions, isEmpty);
    });

    test('не чіпає виріб, який відтоді змінили', () async {
      setUpStudio([piece('01'), piece('02')]);
      final first = await movePieces(['01', '02'], PieceStage.drying);
      // Виріб знову на тому самому етапі, але це вже інші переходи.
      await movePieces(['01'], PieceStage.bisqueFiring);
      await movePieces(['01'], PieceStage.drying);

      expect(await undoMove(first!.batchId), 1);

      expect(store.piece('01').stage, PieceStage.drying);
      expect(store.piece('02').stage, PieceStage.forming);
      expect(store.transitions.map((item) => item.pieceId), everyElement('01'));
      expect(store.transitions, hasLength(3));
    });

    test('не чіпає виріб, який відтоді продали', () async {
      setUpStudio([piece('01')]);
      final move = await movePieces(['01'], PieceStage.finished);
      store.replacePiece(store.piece('01').markSold(now));

      expect(await undoMove(move!.batchId), 0);

      expect(store.piece('01').stage, PieceStage.finished);
      expect(store.transitions, hasLength(1));
    });

    test('повторне скасування нічого не робить', () async {
      setUpStudio([piece('01')]);
      final move = await movePieces(['01'], PieceStage.drying);
      await undoMove(move!.batchId);

      expect(await undoMove(move.batchId), 0);
      expect(store.piece('01').stage, PieceStage.forming);
    });
  });

  test('запис без зміни етапу відхилено', () {
    expect(
      () => StageTransition(
        id: 'id-1',
        pieceId: '01',
        from: PieceStage.drying,
        to: PieceStage.drying,
        changedAt: now,
        batchId: 'batch-1',
      ),
      throwsArgumentError,
    );
  });
}
