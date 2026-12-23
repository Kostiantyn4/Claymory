import 'package:craft_domain/craft_domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'capture_camera.dart';
import 'capture_state.dart';

/// Керує зйомкою одного виробу: камера, збереження, повтор після збою.
class CaptureCubit extends Cubit<CaptureState> {
  CaptureCubit({
    required CapturePiece capturePiece,
    required CaptureCamera camera,
    required PieceStage stage,
  }) : _capturePiece = capturePiece,
       _camera = camera,
       _stage = stage,
       super(const CaptureStarting());

  final CapturePiece _capturePiece;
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
      onFailure: const CaptureReady(error: CaptureError.photoNotSaved),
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
    await _save(() => _capturePiece(stage: _stage), onFailure: onFailure);
  }

  /// Пробує ще раз зберегти виріб для знімка, який уже на диску.
  Future<void> retry() async {
    final current = state;
    if (current is! CapturePhotoKept) return;
    _emit(const CaptureSaving(showsPreview: false));
    await _save(
      () => _capturePiece.finish(current.photo),
      onFailure: current,
    );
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

  Future<void> _startCamera() async {
    if (isClosed) return;
    final issue = await _camera.start();
    if (isClosed) {
      await _camera.stop();
      return;
    }
    _emit(issue == null ? const CaptureReady() : CaptureWithoutCamera(issue));
  }

  Future<void> _save(
    Future<Piece> Function() save, {
    required CaptureState onFailure,
  }) async {
    try {
      final piece = await save();
      _emit(CaptureSaved(piece));
      await _camera.stop();
    } on PieceNotSavedYet catch (error) {
      _emit(CapturePhotoKept(error.photo));
      await _camera.stop();
    } on Exception {
      _emit(onFailure);
    }
  }

  void _emit(CaptureState state) {
    if (!isClosed) emit(state);
  }
}
