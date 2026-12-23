import 'dart:io';

import 'package:craft_data/src/database/drift_studio_store.dart';
import 'package:craft_data/src/database/studio_database.dart';
import 'package:craft_data/src/media/studio_photo_files.dart';
import 'package:craft_data/src/system/new_uuid.dart';
import 'package:craft_domain/craft_domain.dart';
import 'package:drift/native.dart';
import 'package:test/test.dart';

/// Перевіряє справжню базу разом зі справжніми файлами.
void main() {
  final takenAt = DateTime(2026, 12, 23, 10, 15, 30, 123, 456);

  late Directory folder;
  late Directory studioFolder;
  late StudioDatabase database;
  late DriftStudioStore store;
  late StudioPhotoFiles files;
  late CapturePiece capturePiece;

  setUp(() async {
    folder = await Directory.systemTemp.createTemp('claymory_test');
    studioFolder = Directory('${folder.path}/studio');
    database = StudioDatabase(NativeDatabase.memory());
    store = DriftStudioStore(database);
    files = StudioPhotoFiles(studioFolder);
    capturePiece = CapturePiece(
      store: store,
      files: files,
      newId: newUuid,
      now: () => takenAt,
    );
  });

  tearDown(() async {
    await store.close();
    await folder.delete(recursive: true);
  });

  Future<File> takeShot([String name = 'shot.jpg']) =>
      File('${folder.path}/$name').writeAsString('знімок');

  PendingPhoto pendingPhoto({String photoId = 'photo-1'}) => PendingPhoto(
    photoId: photoId,
    pieceId: 'piece-1',
    stage: PieceStage.bisqueFiring,
    takenAt: takenAt,
  );

  test('знімок стає виробом, рядком у базі та файлом у photos', () async {
    final shot = await takeShot();

    final piece = await capturePiece(
      stage: PieceStage.finished,
      photoPath: shot.path,
    );

    final row = await database.select(database.photos).getSingle();
    expect(row.pieceId, piece.id);
    expect(row.stage, PieceStage.finished);
    expect(row.fileName, isNot(contains('/')));
    final saved = File('${studioFolder.path}/photos/${row.fileName}');
    expect(await saved.readAsString(), 'знімок');
    expect(await files.pending(), isEmpty);
    expect(await shot.exists(), isFalse);
  });

  test('після закриття між файлом і базою виріб з’являється сам', () async {
    final shot = await takeShot();
    await files.addPending(pendingPhoto(), shot.path);

    expect(await capturePiece.recover(), 1);
    expect(await capturePiece.recover(), 0);

    final piece = await database.select(database.pieces).getSingle();
    expect(piece.id, 'piece-1');
    expect(piece.stage, PieceStage.bisqueFiring);
    expect(piece.shortCode, '2312-01');
    expect(piece.createdAt.isAtSameMomentAs(takenAt), isTrue);
    expect(
      await File('${studioFolder.path}/photos/photo-1.jpg').exists(),
      isTrue,
    );
  });

  test('помилка запису фото скасовує і створення виробу', () async {
    await capturePiece(
      stage: PieceStage.forming,
      photoPath: (await takeShot()).path,
    );
    final photoId = (await database.select(database.photos).getSingle()).id;
    final duplicate = pendingPhoto(photoId: photoId);
    await files.addPending(duplicate, (await takeShot('second.jpg')).path);

    await expectLater(
      capturePiece.finish(duplicate),
      throwsA(isA<PieceNotSavedYet>()),
    );

    expect(await database.select(database.pieces).get(), hasLength(1));
    expect(await files.pending(), hasLength(1));
  });

  test('номер коду рахується як число, а не як текст', () async {
    await store.transaction(
      (transaction) => transaction.savePieces([
        for (final code in ['2312-09', '2312-99', '2312-100', '2412-500'])
          Piece(id: code, shortCode: code, createdAt: takenAt),
      ]),
    );

    final piece = await capturePiece(stage: PieceStage.forming);

    expect(piece.shortCode, '2312-101');
  });

  test('сторонні й недописані файли пропускаються', () async {
    final pending = Directory('${studioFolder.path}/pending');
    await pending.create(recursive: true);
    for (final name in [
      '.DS_Store',
      'piece_a_b_forming_1.jpg.part',
      'piece_a_b_unknown_1.jpg',
      'piece_a_b_forming.jpg',
    ]) {
      await File('${pending.path}/$name').writeAsString('');
    }

    expect(await files.pending(), isEmpty);
  });

  test('без папки майстерні відновлювати нічого', () async {
    expect(await capturePiece.recover(), 0);
  });
}
