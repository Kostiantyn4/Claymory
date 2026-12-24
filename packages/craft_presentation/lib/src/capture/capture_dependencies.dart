import 'package:craft_domain/craft_domain.dart';

import 'capture_camera.dart';

/// Дає вибрати готове фото й повертає шлях до його підготовленої копії.
///
/// Повертає null, якщо людина передумала.
typedef PickPhoto = Future<String?> Function();

/// Усе, що екран зйомки отримує від `app`.
final class CaptureDependencies {
  const CaptureDependencies({
    required this.capturePiece,
    required this.describeNewPiece,
    required this.makeSeries,
    required this.piecePhotos,
    required this.createCamera,
    required this.pickGalleryPhoto,
    required this.openAppSettings,
  });

  final CapturePiece capturePiece;
  final DescribeNewPiece describeNewPiece;
  final MakeSeries makeSeries;
  final PiecePhotos piecePhotos;

  /// Кожен екран зйомки має власну камеру й сам її звільняє.
  final CaptureCamera Function() createCamera;

  final PickPhoto pickGalleryPhoto;

  /// Відкриває сторінку Claymory в налаштуваннях телефона.
  final Future<void> Function() openAppSettings;
}
