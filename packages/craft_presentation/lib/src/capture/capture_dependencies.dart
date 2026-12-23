import 'package:craft_domain/craft_domain.dart';

import 'capture_camera.dart';

/// Усе, що екран зйомки отримує від `app`.
final class CaptureDependencies {
  const CaptureDependencies({
    required this.capturePiece,
    required this.createCamera,
    required this.openAppSettings,
  });

  final CapturePiece capturePiece;

  /// Кожен екран зйомки має власну камеру й сам її звільняє.
  final CaptureCamera Function() createCamera;

  /// Відкриває сторінку Claymory в налаштуваннях телефона.
  final Future<void> Function() openAppSettings;
}
