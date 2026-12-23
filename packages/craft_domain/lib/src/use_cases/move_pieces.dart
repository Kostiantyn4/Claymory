import '../entities/piece.dart';
import '../entities/stage_transition.dart';
import '../ports/studio_store.dart';
import '../ports/system_values.dart';

/// Підсумок переходу: за [batchId] його можна скасувати.
final class StageMove {
  const StageMove({required this.batchId, required this.movedCount});

  final String batchId;
  final int movedCount;
}

/// Переводить один або багато виробів на вибраний етап.
///
/// Перехід не потребує фото, назви чи ціни. Пропущені етапи в журнал не
/// дописуються.
final class MovePieces {
  const MovePieces({
    required StudioStore store,
    required NewId newId,
    required Now now,
  }) : _store = store,
       _newId = newId,
       _now = now;

  final StudioStore _store;
  final NewId _newId;
  final Now _now;

  /// Закриті вироби й ті, що вже на етапі [target], пропускає.
  ///
  /// Повертає null, якщо переводити нічого.
  Future<StageMove?> call(Iterable<String> pieceIds, PieceStage target) {
    final ids = pieceIds.toSet();
    return _store.transaction((transaction) async {
      final pieces = await transaction.piecesByIds(ids);
      final movable = [
        for (final piece in pieces)
          if (!piece.isClosed && piece.stage != target) piece,
      ];
      if (movable.isEmpty) return null;

      final batchId = _newId();
      final changedAt = _now();
      await transaction.savePieces([
        for (final piece in movable) piece.moveTo(target),
      ]);
      await transaction.addTransitions([
        for (final piece in movable)
          StageTransition(
            id: _newId(),
            pieceId: piece.id,
            from: piece.stage,
            to: target,
            changedAt: changedAt,
            batchId: batchId,
          ),
      ]);
      return StageMove(batchId: batchId, movedCount: movable.length);
    });
  }
}
