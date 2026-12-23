import '../ports/studio_store.dart';

/// Скасовує перехід: кожен виріб повертається на власний попередній етап.
final class UndoMove {
  const UndoMove({required StudioStore store}) : _store = store;

  final StudioStore _store;

  /// Не чіпає вироби, які після цієї дії перевели ще раз, продали або
  /// позначили тріснутими. Їхні записи лишаються в журналі.
  ///
  /// Повертає кількість виробів, які повернулися.
  Future<int> call(String batchId) {
    return _store.transaction((transaction) async {
      final transitions = await transaction.transitionsByBatch(batchId);
      final pieceIds = {for (final item in transitions) item.pieceId};
      final pieces = {
        for (final piece in await transaction.piecesByIds(pieceIds))
          piece.id: piece,
      };
      final latest = await transaction.latestTransitions(pieceIds);

      final undoable = [
        for (final item in transitions)
          if (latest[item.pieceId]?.id == item.id)
            if (pieces[item.pieceId] case final piece? when !piece.isClosed)
              (piece: piece, transition: item),
      ];
      if (undoable.isEmpty) return 0;

      await transaction.savePieces([
        for (final item in undoable) item.piece.moveTo(item.transition.from),
      ]);
      await transaction.removeTransitions({
        for (final item in undoable) item.transition.id,
      });
      return undoable.length;
    });
  }
}
