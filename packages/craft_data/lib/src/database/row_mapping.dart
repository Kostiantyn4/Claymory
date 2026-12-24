import 'package:craft_domain/craft_domain.dart';
import 'package:drift/drift.dart';

import 'studio_database.dart';

// Час зберігається в UTC, щоб записи з різних поясів мали один порядок.

extension PieceRowMapping on PieceRow {
  Piece toDomain() => Piece(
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

extension PieceMapping on Piece {
  /// Містить і порожні поля: інакше стерта назва лишилася б у базі.
  PiecesCompanion toCompanion() => PiecesCompanion(
    id: Value(id),
    shortCode: Value(shortCode),
    createdAt: Value(createdAt.toUtc()),
    stage: Value(stage),
    quality: Value(quality),
    designId: Value(designId),
    title: Value(title),
    priceMinor: Value(priceMinor),
    soldAt: Value(soldAt?.toUtc()),
    focusDay: Value(focusDay),
    notes: Value(notes),
  );
}

extension DesignMapping on Design {
  DesignsCompanion toCompanion() => DesignsCompanion.insert(
    id: id,
    name: Value(name),
    referencePhotoId: Value(referencePhotoId),
  );
}

extension PhotoRowMapping on PhotoRow {
  Photo toDomain() => Photo(
    id: id,
    fileName: fileName,
    createdAt: createdAt,
    pieceId: pieceId,
    orderId: orderId,
    stage: stage,
  );
}

extension PhotoMapping on Photo {
  PhotosCompanion toCompanion() => PhotosCompanion.insert(
    id: id,
    fileName: fileName,
    createdAt: createdAt.toUtc(),
    pieceId: Value(pieceId),
    orderId: Value(orderId),
    stage: Value(stage),
  );
}

extension StageTransitionRowMapping on StageTransitionRow {
  StageTransition toDomain() => StageTransition(
    id: id,
    pieceId: pieceId,
    from: fromStage,
    to: toStage,
    changedAt: changedAt,
    batchId: batchId,
  );
}

extension StageTransitionMapping on StageTransition {
  StageTransitionsCompanion toCompanion() => StageTransitionsCompanion.insert(
    id: id,
    pieceId: pieceId,
    fromStage: from,
    toStage: to,
    changedAt: changedAt.toUtc(),
    batchId: batchId,
  );
}
