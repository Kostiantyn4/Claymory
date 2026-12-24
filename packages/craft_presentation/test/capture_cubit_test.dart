import 'package:craft_domain/craft_domain.dart';
import 'package:craft_presentation/craft_presentation.dart';
import 'package:craft_presentation/src/capture/capture_cubit.dart';
import 'package:craft_presentation/src/capture/capture_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_capture.dart';

void main() {
  late FakeCapture fake;
  late CaptureCubit cubit;

  setUp(() {
    fake = FakeCapture();
    cubit = CaptureCubit(
      capturePiece: fake.capturePiece,
      describeNewPiece: fake.dependencies.describeNewPiece,
      makeSeries: fake.dependencies.makeSeries,
      piecePhotos: fake.dependencies.piecePhotos,
      pickGalleryPhoto: fake.dependencies.pickGalleryPhoto,
      camera: fake.camera,
      stage: PieceStage.forming,
    );
    addTearDown(cubit.close);
  });

  test('подвійний дотик до затвора створює один виріб', () async {
    await cubit.open();

    await Future.wait([cubit.takePhoto(), cubit.takePhoto()]);

    expect(cubit.state, isA<CaptureSaved>());
    expect(fake.store.pieces, hasLength(1));
    expect(fake.camera.photoCount, 1);
    expect(fake.camera.isRunning, isFalse);
  });

  test('невдалий знімок лишає камеру готовою до нової спроби', () async {
    await cubit.open();
    fake.camera.failOnTakePhoto = true;

    await cubit.takePhoto();

    expect(
      cubit.state,
      isA<CaptureReady>().having(
        (state) => state.error,
        'error',
        CaptureError.photoNotSaved,
      ),
    );
    expect(fake.store.pieces, isEmpty);
  });

  test('після збою бази повтор зберігає той самий знімок', () async {
    await cubit.open();
    fake.store.failOnSave = true;
    await cubit.takePhoto();
    expect(cubit.state, isA<CapturePhotoKept>());

    fake.store.failOnSave = false;
    await cubit.retry();

    expect(cubit.state, isA<CaptureSaved>());
    expect(fake.store.pieces, hasLength(1));
    expect(fake.camera.photoCount, 1);
    expect(fake.files.pendingPhotos, isEmpty);
  });

  test('перед камерою довершуються знімки після збою', () async {
    fake.files.pendingPhotos.add(
      PendingPhoto(
        photoId: 'photo',
        pieceId: 'piece',
        stage: PieceStage.finished,
        takenAt: DateTime(2026, 12, 22),
      ),
    );

    await cubit.open();

    expect(fake.store.pieces.single.id, 'piece');
    expect(cubit.state, isA<CaptureReady>());
  });

  test('схований застосунок віддає камеру й забирає її назад', () async {
    await cubit.open();

    await cubit.pause();
    expect(fake.camera.isRunning, isFalse);

    await cubit.resume();
    expect(cubit.state, isA<CaptureReady>());
    expect(fake.camera.isRunning, isTrue);
  });

  test('без дозволу камера просить його знову лише після налаштувань', () async {
    fake.camera.issue = CameraIssue.denied;
    await cubit.open();

    await cubit.resume();
    expect(fake.camera.startCount, 1);

    cubit.willOpenSettings();
    fake.camera.issue = null;
    await cubit.resume();
    expect(fake.camera.startCount, 2);
    expect(cubit.state, isA<CaptureReady>());
  });

  test('камера, що відкрилася після закриття екрана, звільняється', () async {
    final opening = cubit.open();
    await cubit.close();
    await opening;

    expect(fake.camera.isRunning, isFalse);
  });
}
