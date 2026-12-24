import 'dart:io';

import 'package:craft_domain/craft_domain.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import 'row_mapping.dart';
import 'studio_database.dart';

/// [StudioStore] на SQLite.
final class DriftStudioStore implements StudioStore {
  DriftStudioStore(this._database);

  /// Відкриває базу у файлі [file] в окремому ізоляті, щоб не гальмувати екран.
  DriftStudioStore.open(File file)
    : this(StudioDatabase(NativeDatabase.createInBackground(file)));

  final StudioDatabase _database;

  @override
  Future<T> transaction<T>(
    Future<T> Function(StudioTransaction transaction) action,
  ) => _database.transaction(() => action(_DriftTransaction(_database)));

  Future<void> close() => _database.close();
}

/// Діє лише всередині [DriftStudioStore.transaction]: Drift сам спрямовує
/// запити в поточну транзакцію.
final class _DriftTransaction implements StudioTransaction {
  const _DriftTransaction(this._database);

  final StudioDatabase _database;

  @override
  Future<List<Piece>> piecesByIds(Set<String> ids) async {
    final rows = await (_database.select(
      _database.pieces,
    )..where((table) => table.id.isIn(ids))).get();
    return [for (final row in rows) row.toDomain()];
  }

  @override
  Future<void> savePieces(List<Piece> pieces) => _database.batch(
    (batch) => batch.insertAllOnConflictUpdate(_database.pieces, [
      for (final piece in pieces) piece.toCompanion(),
    ]),
  );

  @override
  Future<int> lastShortCodeNumber(String prefix) async {
    final code = _database.pieces.shortCode;
    // Числом, а не текстом: інакше після 99 найбільшим лишався б 99.
    final lastNumber = code.substr(prefix.length + 2).cast<int>().max();
    // Межі замість LIKE, щоб SQLite шукав за індексом. Крапка в таблиці
    // символів стоїть одразу після дефіса.
    final query = _database.selectOnly(_database.pieces)
      ..addColumns([lastNumber])
      ..where(
        code.isBiggerOrEqualValue('$prefix-') &
            code.isSmallerThanValue('$prefix.'),
      );
    final row = await query.getSingle();
    return row.read(lastNumber) ?? 0;
  }

  @override
  Future<void> addPhoto(Photo photo) =>
      _database.into(_database.photos).insert(photo.toCompanion());

  @override
  Future<List<Photo>> photosOfPiece(String pieceId) async {
    final rows =
        await (_database.select(_database.photos)
              ..where((table) => table.pieceId.equals(pieceId))
              ..orderBy([(table) => OrderingTerm.desc(table.createdAt)]))
            .get();
    return [for (final row in rows) row.toDomain()];
  }

  @override
  Future<void> addDesign(Design design) =>
      _database.into(_database.designs).insert(design.toCompanion());

  @override
  Future<Photo?> seriesPhotoOf(String pieceId) async {
    final photos = _database.photos;
    final designs = _database.designs;
    final pieces = _database.pieces;
    final query = _database.select(photos).join([
      innerJoin(
        designs,
        designs.referencePhotoId.equalsExp(photos.id),
        useColumns: false,
      ),
      innerJoin(
        pieces,
        pieces.designId.equalsExp(designs.id),
        useColumns: false,
      ),
    ])..where(pieces.id.equals(pieceId));
    final row = await query.getSingleOrNull();
    return row?.readTable(photos).toDomain();
  }

  @override
  Future<void> setPhotosStage(String pieceId, PieceStage stage) =>
      (_database.update(_database.photos)
            ..where((table) => table.pieceId.equals(pieceId)))
          .write(PhotosCompanion(stage: Value(stage)));

  @override
  Future<void> addTransitions(List<StageTransition> transitions) =>
      _database.batch(
        (batch) => batch.insertAll(_database.stageTransitions, [
          for (final transition in transitions) transition.toCompanion(),
        ]),
      );

  @override
  Future<List<StageTransition>> transitionsByBatch(String batchId) async {
    final rows =
        await (_database.select(_database.stageTransitions)
              ..where((table) => table.batchId.equals(batchId))
              ..orderBy([(table) => OrderingTerm.asc(table.sequence)]))
            .get();
    return [for (final row in rows) row.toDomain()];
  }

  @override
  Future<Map<String, StageTransition>> latestTransitions(
    Set<String> pieceIds,
  ) async {
    final journal = _database.stageTransitions;
    final latestSequences = _database.selectOnly(journal)
      ..addColumns([journal.sequence.max()])
      ..where(journal.pieceId.isIn(pieceIds))
      ..groupBy([journal.pieceId]);
    final rows = await (_database.select(
      journal,
    )..where((table) => table.sequence.isInQuery(latestSequences))).get();
    return {for (final row in rows) row.pieceId: row.toDomain()};
  }

  @override
  Future<void> removeTransitions(Set<String> transitionIds) =>
      (_database.delete(
        _database.stageTransitions,
      )..where((table) => table.id.isIn(transitionIds))).go();
}
