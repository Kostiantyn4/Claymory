import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

import 'support/in_memory_photo_files.dart';
import 'support/in_memory_studio_store.dart';

void main() {
  late InMemoryStudioStore store;
  late InMemoryPhotoFiles files;
  late CapturePiece capture;
  late MakeSeries makeSeries;

  setUp(() {
    var lastId = 0;
    String newId() => 'id-${++lastId}';
    store = InMemoryStudioStore(const []);
    files = InMemoryPhotoFiles();
    capture = CapturePiece(
      store: store,
      files: files,
      newId: newId,
      now: () => DateTime(2026, 12, 23),
    );
    makeSeries = MakeSeries(store: store, newId: newId);
  });

  Future<Piece> capturePiece() =>
      capture(stage: PieceStage.finished, photoPath: 'shot.jpg');

  test('серія має окремі вироби з власними кодами й спільним дизайном', () async {
    final piece = await capturePiece();
    await DescribeNewPiece(store: store)(
      piece.id,
      stage: PieceStage.glazing,
      title: 'Чашка',
      priceMinor: 45000,
    );

    await makeSeries(piece.id, size: 3);

    final pieces = store.pieces;
    expect(pieces.map((item) => item.shortCode), [
      '2312-01',
      '2312-02',
      '2312-03',
    ]);
    expect(pieces.map((item) => item.id).toSet(), hasLength(3));
    for (final item in pieces) {
      expect(item.designId, store.designs.single.id);
      expect(item.stage, PieceStage.glazing);
      expect(item.title, 'Чашка');
      expect(item.priceMinor, 45000);
    }
    expect(store.transitions, isEmpty);
  });

  test('коди серії продовжують нумерацію дня', () async {
    final piece = await capturePiece();
    await capturePiece();

    await makeSeries(piece.id, size: 2);

    expect(store.pieces.last.shortCode, '2312-03');
  });

  test('уся серія показує одне фото, а власне фото важливіше', () async {
    final piece = await capturePiece();
    await makeSeries(piece.id, size: 2);
    final copy = store.pieces.last;
    final photos = PiecePhotos(
      store: store,
      files: files,
      thumbnails: _NoThumbnails(),
    );
    final shared = store.photos.single.fileName;

    expect(await photos.photoPath(piece.id), 'photos/$shared');
    expect(await photos.photoPath(copy.id), 'photos/$shared');

    await store.transaction(
      (transaction) => transaction.addPhoto(
        Photo(
          id: 'own',
          fileName: 'own.jpg',
          createdAt: DateTime(2026, 12, 24),
          pieceId: copy.id,
        ),
      ),
    );
    expect(await photos.photoPath(copy.id), 'photos/own.jpg');
    expect(await photos.photoPath(piece.id), 'photos/$shared');
  });

  test('один тріснув, один продано, решта доступна', () async {
    final piece = await capturePiece();
    await makeSeries(piece.id, size: 4);
    final pieces = store.pieces;

    store
      ..replacePiece(pieces[0].markBroken())
      ..replacePiece(pieces[1].markSold(DateTime(2026, 12, 24)));

    expect(
      store.pieces.map((item) => item.isAvailable(isReserved: false)),
      [false, false, true, true],
    );
  });

  test('кількість 1 не створює дизайну', () async {
    final piece = await capturePiece();

    await makeSeries(piece.id, size: 1);

    expect(store.pieces, hasLength(1));
    expect(store.designs, isEmpty);
  });

  test('повторний виклик не подвоює серію', () async {
    final piece = await capturePiece();

    await makeSeries(piece.id, size: 3);
    await makeSeries(piece.id, size: 3);

    expect(store.pieces, hasLength(3));
    expect(store.designs, hasLength(1));
  });

  test('виріб без фото теж стає серією', () async {
    final piece = await capture(stage: PieceStage.forming);

    await makeSeries(piece.id, size: 2);

    expect(store.pieces, hasLength(2));
    expect(store.designs.single.referencePhotoId, isNull);
  });

  test('розмір поза межами відхиляється', () async {
    final piece = await capturePiece();

    for (final size in [0, maxSeriesSize + 1]) {
      await expectLater(makeSeries(piece.id, size: size), throwsRangeError);
    }
    expect(store.pieces, hasLength(1));
  });
}

final class _NoThumbnails implements Thumbnails {
  @override
  Future<String> pathOf(String photoFileName) => throw UnimplementedError();
}
