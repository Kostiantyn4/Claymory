import 'package:craft_data/src/database/drift_studio_store.dart';
import 'package:craft_data/src/database/studio_database.dart';
import 'package:craft_domain/craft_domain.dart';
import 'package:drift/native.dart';
import 'package:test/test.dart';

/// Перевіряє запити до фото на справжній базі.
void main() {
  final now = DateTime.utc(2026, 12, 23, 10);

  late DriftStudioStore store;

  setUp(() async {
    store = DriftStudioStore(StudioDatabase(NativeDatabase.memory()));
    await store.transaction((transaction) async {
      await transaction.savePieces([
        for (final id in ['1', '2'])
          Piece(id: id, shortCode: '2312-0$id', createdAt: now),
      ]);
      for (final (id, pieceId, day) in [
        ('old', '1', 1),
        ('new', '1', 2),
        ('other', '2', 3),
      ]) {
        await transaction.addPhoto(
          Photo(
            id: id,
            fileName: '$id.jpg',
            createdAt: now.add(Duration(days: day)),
            pieceId: pieceId,
            stage: PieceStage.forming,
          ),
        );
      }
    });
  });

  tearDown(() => store.close());

  Future<List<Photo>> photosOf(String pieceId) => store.transaction(
    (transaction) => transaction.photosOfPiece(pieceId),
  );

  test('фото виробу йдуть від найновішого', () async {
    expect((await photosOf('1')).map((photo) => photo.id), ['new', 'old']);
  });

  test('новий етап отримують лише фото цього виробу', () async {
    await DescribeNewPiece(store: store)(
      '1',
      stage: PieceStage.finished,
      title: 'Чашка',
      priceMinor: 45000,
    );

    expect(
      (await photosOf('1')).map((photo) => photo.stage),
      everyElement(PieceStage.finished),
    );
    expect((await photosOf('2')).single.stage, PieceStage.forming);
  });
}
