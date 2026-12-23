import 'package:craft_domain/craft_domain.dart';

import 'capture_camera.dart';

/// Що не вдалося, коли нічого ще не збережено.
enum CaptureError { photoNotSaved, pieceNotSaved }

sealed class CaptureState {
  const CaptureState();
}

/// Камера відкривається або її ненадовго звільнено.
final class CaptureStarting extends CaptureState {
  const CaptureStarting();
}

/// Можна знімати. [error] показується один раз після невдалої спроби.
final class CaptureReady extends CaptureState {
  const CaptureReady({this.error});

  final CaptureError? error;
}

/// Камери немає, але виріб можна зберегти без фото.
final class CaptureWithoutCamera extends CaptureState {
  const CaptureWithoutCamera(this.issue, {this.error});

  final CameraIssue issue;
  final CaptureError? error;
}

/// Виріб зберігається. Екран у цей час не закривається.
final class CaptureSaving extends CaptureState {
  const CaptureSaving({required this.showsPreview});

  /// Видошукач лишається на місці, щоб екран не блимав.
  final bool showsPreview;
}

/// Фото вже в безпеці, а база виробу не прийняла.
final class CapturePhotoKept extends CaptureState {
  const CapturePhotoKept(this.photo);

  final PendingPhoto photo;
}

final class CaptureSaved extends CaptureState {
  const CaptureSaved(this.piece);

  final Piece piece;
}
