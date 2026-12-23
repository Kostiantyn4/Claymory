import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

import 'support/in_memory_photo_files.dart';
import 'support/in_memory_studio_store.dart';

void main() {
  late InMemoryStudioStore store;
  late DescribeNewPiece describe;
  late Piece piece;

  setUp(() async {
    var lastId = 0;
    store = InMemoryStudioStore(const []);
    describe = DescribeNewPiece(store: store);
    piece = await CapturePiece(
      store: store,
      files: InMemoryPhotoFiles(),
      newId: () => 'id-${++lastId}',
      now: () => DateTime(2026, 12, 23),
    )(stage: PieceStage.finished, photoPath: 'shot.jpg');
  });

  test('етап виправляється у виробі та фото без запису в журнал', () async {
    await describe(
      piece.id,
      stage: PieceStage.glazing,
      title: ' Свічник ',
      priceMinor: 32000,
    );

    final saved = store.piece(piece.id);
    expect(saved.stage, PieceStage.glazing);
    expect(saved.title, 'Свічник');
    expect(saved.priceMinor, 32000);
    expect(saved.shortCode, piece.shortCode);
    expect(store.photos.single.stage, PieceStage.glazing);
    expect(store.transitions, isEmpty);
  });

  test('порожні поля лишаються порожніми', () async {
    await describe(
      piece.id,
      stage: PieceStage.finished,
      title: '  ',
      priceMinor: null,
    );

    expect(store.piece(piece.id).title, isNull);
    expect(store.piece(piece.id).priceMinor, isNull);
  });

  test('проданий виріб змінити не можна', () async {
    store.replacePiece(piece.markSold(DateTime(2026, 12, 24)));

    await expectLater(
      describe(
        piece.id,
        stage: PieceStage.finished,
        title: 'Свічник',
        priceMinor: null,
      ),
      throwsA(isA<DomainRuleViolation>()),
    );
  });
}
