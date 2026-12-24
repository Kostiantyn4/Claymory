import 'dart:async';

import 'package:craft_domain/craft_domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'capture_camera.dart';
import 'capture_dependencies.dart';
import 'capture_state.dart';

/// Керує зйомкою одного виробу: камера, галерея, збереження й деталі.
class CaptureCubit extends Cubit<CaptureState> {
  CaptureCubit({
    required CapturePiece capturePiece,
    required DescribeNewPiece describeNewPiece,
    required MakeSeries makeSeries,
    required PiecePhotos piecePhotos,
    required PickPhoto pickGalleryPhoto,
    required CaptureCamera camera,
    required PieceStage stage,
  }) : _capturePiece = capturePiece,
       _describeNewPiece = describeNewPiece,
       _makeSeries = makeSeries,
       _piecePhotos = piecePhotos,
       _pickGalleryPhoto = pickGalleryPhoto,
       _camera = camera,
       _stage = stage,
       super(const CaptureStarting());

  final CapturePiece _capturePiece;
  final DescribeNewPiece _describeNewPiece;
  final MakeSeries _makeSeries;
  final PiecePhotos _piecePhotos;
  final PickPhoto _pickGalleryPhoto;
  final CaptureCamera _camera;
  final PieceStage _stage;

  bool _isPaused = false;
  bool _wentToSettings = false;

  /// Спершу довершує знімки, які перервав збій, потім відкриває камеру.
  Future<void> open() async {
    await _capturePiece.recover();
    await _startCamera();
  }

  Future<void> takePhoto() async {
    if (state is! CaptureReady) return;
    _emit(const CaptureSaving(showsPreview: true));

    final String path;
    try {
      path = await _camera.takePhoto();
    } on Exception {
      _emit(const CaptureReady(error: CaptureError.photoNotSaved));
      return;
    }
    await _save(
      () => _capturePiece(stage: _stage, photoPath: path),
      onFailure: () =>
          _emit(const CaptureReady(error: CaptureError.photoNotSaved)),
    );
  }

  /// Бере готове фото замість знімка.
  Future<void> pickFromGallery() async {
    final before = state;
    if (before is! CaptureReady && before is! CaptureWithoutCamera) return;
    // Галерея ховає застосунок, тому камеру віддаємо самі, а не через pause.
    _emit(const CapturePicking());
    await _camera.stop();

    final String? path;
    try {
      path = await _pickGalleryPhoto();
    } on Exception {
      return _reopen(before, error: CaptureError.photoNotSaved);
    }
    if (path == null) return _reopen(before);

    _emit(const CaptureSaving(showsPreview: false));
    await _save(
      () => _capturePiece(stage: _stage, photoPath: path),
      onFailure: () => _reopen(before, error: CaptureError.photoNotSaved),
    );
  }

  Future<void> saveWithoutPhoto() async {
    final onFailure = switch (state) {
      CaptureReady() => const CaptureReady(error: CaptureError.pieceNotSaved),
      CaptureWithoutCamera(:final issue) => CaptureWithoutCamera(
        issue,
        error: CaptureError.pieceNotSaved,
      ),
      _ => null,
    };
    if (onFailure == null) return;

    _emit(CaptureSaving(showsPreview: onFailure is CaptureReady));
    await _save(
      () => _capturePiece(stage: _stage),
      onFailure: () => _emit(onFailure),
    );
  }

  /// Пробує ще раз зберегти виріб для знімка, який уже на диску.
  Future<void> retry() async {
    final current = state;
    if (current is! CapturePhotoKept) return;
    _emit(const CaptureSaving(showsPreview: false));
    await _save(
      () => _capturePiece.finish(current.photo),
      onFailure: () => _emit(current),
    );
  }

  /// Зберігає деталі вже доданого виробу. Повертає false, якщо не вдалося.
  Future<bool> describe({
    required PieceStage stage,
    required String title,
    required int? priceMinor,
  }) async {
    final current = state;
    if (current is! CaptureSaved) return false;
    try {
      final piece = await _describeNewPiece(
        current.piece.id,
        stage: stage,
        title: title,
        priceMinor: priceMinor,
      );
      _emit(CaptureSaved(piece, photoPath: current.photoPath));
      return true;
    } on Exception {
      _emitSavedWithError(current, CaptureError.detailsNotSaved);
      return false;
    }
  }

  /// Доповнює збережений виріб до серії з [size] однакових.
  ///
  /// Повертає false, якщо не вдалося: тоді не створено жодної копії.
  Future<bool> makeSeries(int size) async {
    final current = state;
    if (current is! CaptureSaved) return false;
    try {
      await _makeSeries(current.piece.id, size: size);
      return true;
    } on Exception {
      _emitSavedWithError(current, CaptureError.seriesNotSaved);
      return false;
    }
  }

  /// Застосунок сховали: камеру треба віддати іншим.
  Future<void> pause() async {
    // Вікно дозволу теж ненадовго ховає застосунок, але камера ще не готова.
    if (state is! CaptureReady) return;
    _isPaused = true;
    _emit(const CaptureStarting());
    await _camera.stop();
  }

  /// Застосунок знову на екрані.
  ///
  /// Без дозволу камера відкривається знову лише після налаштувань: інакше
  /// Android показував би запит по колу.
  Future<void> resume() async {
    final current = state;
    final isBackFromSettings =
        _wentToSettings && current is CaptureWithoutCamera;
    if (!_isPaused && !isBackFromSettings) return;
    _isPaused = false;
    _wentToSettings = false;
    _emit(const CaptureStarting());
    await _startCamera();
  }

  void willOpenSettings() => _wentToSettings = true;

  @override
  Future<void> close() async {
    await super.close();
    await _camera.stop();
  }

  /// Повертає екран до стану перед галереєю.
  Future<void> _reopen(CaptureState before, {CaptureError? error}) async {
    // Повторний запуск камери без дозволу знову показав би запит.
    if (before is CaptureWithoutCamera) {
      _emit(CaptureWithoutCamera(before.issue, error: error));
      return;
    }
    _emit(const CaptureStarting());
    await _startCamera(error: error);
  }

  Future<void> _startCamera({CaptureError? error}) async {
    if (isClosed) return;
    final issue = await _camera.start();
    if (isClosed) {
      await _camera.stop();
      return;
    }
    _emit(
      issue == null
          ? CaptureReady(error: error)
          : CaptureWithoutCamera(issue, error: error),
    );
  }

  Future<void> _save(
    Future<Piece> Function() save, {
    required FutureOr<void> Function() onFailure,
  }) async {
    try {
      final piece = await save();
      _emit(CaptureSaved(piece, photoPath: await _preparePhoto(piece.id)));
      await _camera.stop();
    } on PieceNotSavedYet catch (error) {
      _emit(CapturePhotoKept(error.photo));
      await _camera.stop();
    } on Exception {
      await onFailure();
    }
  }

  /// Знаходить фото для екрана, а мініатюру для списків готує у фоні.
  ///
  /// Виріб уже збережено, тому помилка тут лише прибирає фото з екрана.
  Future<String?> _preparePhoto(String pieceId) async {
    try {
      final path = await _piecePhotos.photoPath(pieceId);
      if (path != null) unawaited(_prepareThumbnail(pieceId));
      return path;
    } on Exception {
      return null;
    }
  }

  Future<void> _prepareThumbnail(String pieceId) async {
    try {
      await _piecePhotos.thumbnailPath(pieceId);
    } on Exception {
      // Мініатюра створиться, коли її попросить список.
    }
  }

  void _emitSavedWithError(CaptureSaved saved, CaptureError error) => _emit(
    CaptureSaved(saved.piece, photoPath: saved.photoPath, error: error),
  );

  void _emit(CaptureState state) {
    if (!isClosed) emit(state);
  }
}
