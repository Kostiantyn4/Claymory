import 'package:craft_domain/craft_domain.dart';
import 'package:craft_presentation/craft_presentation.dart';
import 'package:flutter/widgets.dart';

/// Зйомка без телефона: камера, файли й база живуть у пам'яті.
final class FakeCapture {
  final camera = FakeCamera();
  final files = FakePhotoFiles();
  final store = FakeStudioStore();
  final thumbnails = FakeThumbnails();
  int settingsOpened = 0;

  /// Відповідь галереї. Null означає, що людина передумала.
  Future<String?> Function() pickGalleryPhoto = () async => null;

  late final capturePiece = CapturePiece(
    store: store,
    files: files,
    newId: () => 'id-${++_lastId}',
    now: () => DateTime(2026, 12, 23, 10),
  );

  late final dependencies = CaptureDependencies(
    capturePiece: capturePiece,
    describeNewPiece: DescribeNewPiece(store: store),
    makeSeries: MakeSeries(store: store, newId: () => 'id-${++_lastId}'),
    piecePhotos: PiecePhotos(
      store: store,
      files: files,
      thumbnails: thumbnails,
    ),
    createCamera: () => camera,
    pickGalleryPhoto: () => pickGalleryPhoto(),
    openAppSettings: () async => settingsOpened++,
  );

  int _lastId = 0;
}

final class FakeCamera implements CaptureCamera {
  static const previewKey = Key('preview');

  CameraIssue? issue;
  bool failOnTakePhoto = false;
  int startCount = 0;
  int photoCount = 0;
  bool isRunning = false;

  @override
  Future<CameraIssue?> start() async {
    startCount++;
    isRunning = issue == null;
    return issue;
  }

  @override
  Future<String> takePhoto() async {
    if (failOnTakePhoto) throw Exception('Камера не відповіла');
    return 'shot-${++photoCount}.jpg';
  }

  @override
  Widget buildPreview() => const SizedBox.expand(key: previewKey);

  @override
  Future<void> stop() async => isRunning = false;
}

final class FakeThumbnails implements Thumbnails {
  final List<String> requested = [];

  @override
  Future<String> pathOf(String photoFileName) async {
    requested.add(photoFileName);
    return 'thumbnails/$photoFileName';
  }
}

final class FakePhotoFiles implements PhotoFiles {
  final List<PendingPhoto> pendingPhotos = [];

  @override
  Future<void> addPending(PendingPhoto photo, String sourcePath) async =>
      pendingPhotos.add(photo);

  @override
  String pathOf(String fileName) => 'photos/$fileName';

  @override
  Future<List<PendingPhoto>> pending() async => List.of(pendingPhotos);

  @override
  Future<void> publish(PendingPhoto photo) async =>
      pendingPhotos.removeWhere((item) => item.photoId == photo.photoId);
}

/// Уміє лише те, що потрібне зйомці.
final class FakeStudioStore implements StudioStore, StudioTransaction {
  final List<Piece> pieces = [];
  final List<Photo> photos = [];
  final List<Design> designs = [];
  bool failOnSave = false;

  @override
  Future<T> transaction<T>(
    Future<T> Function(StudioTransaction transaction) action,
  ) => action(this);

  @override
  Future<List<Piece>> piecesByIds(Set<String> ids) async => [
    for (final piece in pieces)
      if (ids.contains(piece.id)) piece,
  ];

  @override
  Future<int> lastShortCodeNumber(String prefix) async => pieces.length;

  @override
  Future<void> savePieces(List<Piece> pieces) async {
    if (failOnSave) throw Exception('База не відповіла');
    for (final piece in pieces) {
      this.pieces
        ..removeWhere((item) => item.id == piece.id)
        ..add(piece);
    }
  }

  @override
  Future<void> addPhoto(Photo photo) async => photos.add(photo);

  @override
  Future<List<Photo>> photosOfPiece(String pieceId) async => [
    for (final photo in photos)
      if (photo.pieceId == pieceId) photo,
  ];

  @override
  Future<void> addDesign(Design design) async => designs.add(design);

  /// Спільне фото серії перевіряють тести домену й бази.
  @override
  Future<Photo?> seriesPhotoOf(String pieceId) async => null;

  /// Етап у фото перевіряють тести домену й бази.
  @override
  Future<void> setPhotosStage(String pieceId, PieceStage stage) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}
