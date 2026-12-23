import 'package:camera/camera.dart';
import 'package:flutter/widgets.dart';

import 'capture_camera.dart';

/// Справжня камера телефона.
final class DeviceCamera implements CaptureCamera {
  CameraController? _controller;

  /// Нова камера не відкривається, доки не звільнено попередню.
  Future<void> _released = Future.value();

  @override
  Future<CameraIssue?> start() async {
    await _released;

    final CameraController controller;
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return CameraIssue.unavailable;
      controller = CameraController(
        cameras.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.back,
          orElse: () => cameras.first,
        ),
        // Довша сторона до 1920 пікселів: досить для телефона й месенджера.
        ResolutionPreset.veryHigh,
        // Без звуку застосунок не просить доступу до мікрофона.
        enableAudio: false,
      );
    } on CameraException {
      return CameraIssue.unavailable;
    }

    _controller = controller;
    try {
      await controller.initialize();
      return null;
    } on CameraException catch (error) {
      await stop();
      return switch (error.code) {
        'CameraAccessDenied' ||
        'CameraAccessDeniedWithoutPrompt' => CameraIssue.denied,
        _ => CameraIssue.unavailable,
      };
    }
  }

  @override
  Future<String> takePhoto() async {
    final controller = _controller;
    if (controller == null) throw StateError('Camera is not started');
    return (await controller.takePicture()).path;
  }

  @override
  Widget buildPreview() {
    final controller = _controller;
    return controller == null
        ? const SizedBox.shrink()
        : CameraPreview(controller);
  }

  @override
  Future<void> stop() {
    final controller = _controller;
    if (controller == null) return _released;
    _controller = null;
    return _released = _release(controller);
  }

  Future<void> _release(CameraController controller) async {
    try {
      await controller.dispose();
    } on Exception {
      // Камеру вже закрила система, звільняти нічого.
    }
  }
}
