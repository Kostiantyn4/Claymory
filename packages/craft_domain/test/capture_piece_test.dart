import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

import 'support/in_memory_photo_files.dart';
import 'support/in_memory_studio_store.dart';

void main() {
  final now = DateTime(2026, 12, 23, 10, 15);

  late InMemoryStudioStore store;
  late InMemoryPhotoFiles files;
  late CapturePiece capturePiece;

  void setUpStudio([List<Piece> pieces = const []]) {
    var lastId = 0;
    store = InMemoryStudioStore(pieces);
    files = InMemoryPhotoFiles();
    capturePiece = CapturePiece(
      store: store,
      files: files,
      newId: () => 'id-${++lastId}',
      now: () => now,
    );
  }

  setUp(setUpStudio);

  test('фото одразу стає виробом без назви й ціни', () async {
    final piece = await capturePiece(
      stage: PieceStage.finished,
      photoPath: 'shot.jpg',
    );

    expect(store.piece(piece.id).stage, PieceStage.finished);
    expect(piece.shortCode, '2312-01');
    expect(piece.createdAt, now);
    expect(piece.title, isNull);
    expect(piece.priceMinor, isNull);

    final photo = store.photos.single;
    expect(photo.pieceId, piece.id);
    expect(photo.stage, PieceStage.finished);
    expect(files.published, {photo.fileName});
    expect(files.pendingCount, 0);
  });

  test('виріб можна створити без фото', () async {
    final piece = await capturePiece(stage: PieceStage.forming);

    expect(store.piece(piece.id).stage, PieceStage.forming);
    expect(store.photos, isEmpty);
    expect(files.published, isEmpty);
  });

  test('код продовжує найбільший номер цього дня', () async {
    setUpStudio([
      Piece(id: 'a', shortCode: '2312-09', createdAt: now),
      Piece(id: 'b', shortCode: '2312-100', createdAt: now),
      Piece(id: 'c', shortCode: '2212-300', createdAt: now),
    ]);

    final piece = await capturePiece(stage: PieceStage.forming);

    expect(piece.shortCode, '2312-101');
  });

  test('якщо файл не записався, виробу теж немає', () async {
    files.failOnAddPending = true;

    await expectLater(
      capturePiece(stage: PieceStage.forming, photoPath: 'shot.jpg'),
      throwsA(isA<Exception>()),
    );

    expect(store.pieces, isEmpty);
  });

  test('після збою бази знімок лишається, а повтор створює виріб', () async {
    store.failOnAddPhoto = true;
    PieceNotSavedYet? failure;
    try {
      await capturePiece(stage: PieceStage.drying, photoPath: 'shot.jpg');
    } on PieceNotSavedYet catch (error) {
      failure = error;
    }
    expect(failure, isNotNull);
    expect(store.pieces, isEmpty);
    expect(files.pendingCount, 1);

    store.failOnAddPhoto = false;
    final piece = await capturePiece.finish(failure!.photo);

    expect(piece.stage, PieceStage.drying);
    expect(store.photos, hasLength(1));
    expect(files.pendingCount, 0);
  });

  test('відновлення створює виріб із тими самими даними один раз', () async {
    store.failOnAddPhoto = true;
    await expectLater(
      capturePiece(stage: PieceStage.finished, photoPath: 'shot.jpg'),
      throwsA(isA<PieceNotSavedYet>()),
    );
    expect(await capturePiece.recover(), 0);
    expect(files.pendingCount, 1);

    store.failOnAddPhoto = false;
    expect(await capturePiece.recover(), 1);
    expect(await capturePiece.recover(), 0);

    final piece = store.pieces.single;
    expect(piece.stage, PieceStage.finished);
    expect(piece.createdAt, now);
    expect(store.photos.single.pieceId, piece.id);
  });

  test('якщо не перенісся лише файл, другого виробу не буде', () async {
    files.failOnPublish = true;
    await capturePiece(stage: PieceStage.forming, photoPath: 'shot.jpg');
    expect(files.pendingCount, 1);

    files.failOnPublish = false;
    expect(await capturePiece.recover(), 1);

    expect(store.pieces, hasLength(1));
    expect(store.photos, hasLength(1));
    expect(files.published, {store.photos.single.fileName});
  });
}
