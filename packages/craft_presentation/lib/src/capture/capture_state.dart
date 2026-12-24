import 'package:craft_domain/craft_domain.dart';

import 'capture_camera.dart';

/// Що не вдалося. Екран пояснює це один раз.
enum CaptureError { photoNotSaved, pieceNotSaved, detailsNotSaved, seriesNotSaved }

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

/// Відкрито галерею телефона або готується вибране фото.
final class CapturePicking extends CaptureState {
  const CapturePicking();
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

/// Виріб уже існує, решта деталей за бажанням.
final class CaptureSaved extends CaptureState {
  const CaptureSaved(this.piece, {this.photoPath, this.error});

  final Piece piece;

  /// Null, якщо виріб без фото.
  final String? photoPath;
  final CaptureError? error;
}
