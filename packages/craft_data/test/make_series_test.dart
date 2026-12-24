import 'package:craft_data/src/database/drift_studio_store.dart';
import 'package:craft_data/src/database/studio_database.dart';
import 'package:craft_domain/craft_domain.dart';
import 'package:drift/native.dart';
import 'package:test/test.dart';

/// Перевіряє серію на справжній базі.
void main() {
  final now = DateTime.utc(2026, 12, 23, 10);

  late StudioDatabase database;
  late DriftStudioStore store;

  setUp(() async {
    database = StudioDatabase(NativeDatabase.memory());
    store = DriftStudioStore(database);
    await store.transaction((transaction) async {
      await transaction.savePieces([
        Piece(id: 'piece', shortCode: '2312-01', createdAt: now),
      ]);
      await transaction.addPhoto(
        Photo(
          id: 'photo',
          fileName: 'photo.jpg',
          createdAt: now,
          pieceId: 'piece',
        ),
      );
    });
  });

  tearDown(() => store.close());

  Future<Photo?> seriesPhotoOf(String pieceId) => store.transaction(
    (transaction) => transaction.seriesPhotoOf(pieceId),
  );

  test('серія записується, і кожен виріб знаходить спільне фото', () async {
    var lastId = 0;
    expect(await seriesPhotoOf('piece'), isNull);

    await MakeSeries(store: store, newId: () => 'id-${++lastId}')(
      'piece',
      size: 3,
    );

    final rows = await database.select(database.pieces).get();
    expect(rows.map((row) => row.shortCode).toSet(), {
      '2312-01',
      '2312-02',
      '2312-03',
    });
    expect(rows.map((row) => row.designId).toSet(), {'id-1'});
    for (final row in rows) {
      expect((await seriesPhotoOf(row.id))?.id, 'photo');
    }
  });

  test('після збою не лишається ні копій, ні дизайну', () async {
    var calls = 0;
    // Збій стається після запису дизайну, на id другої копії.
    String failingId() =>
        ++calls == 3 ? throw Exception('Збій') : 'id-$calls';

    await expectLater(
      MakeSeries(store: store, newId: failingId)('piece', size: 3),
      throwsException,
    );

    final row = await database.select(database.pieces).getSingle();
    expect(row.designId, isNull);
    expect(await database.select(database.designs).get(), isEmpty);
  });
}
