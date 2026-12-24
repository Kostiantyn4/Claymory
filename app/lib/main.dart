import 'dart:async';
import 'dart:io';

import 'package:craft_data/craft_data.dart';
import 'package:craft_domain/craft_domain.dart';
import 'package:craft_presentation/craft_presentation.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';

import 'app_settings.dart';
import 'gallery_photo.dart';
import 'jpeg_encoder.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final studioFolder = await _openStudioFolder();
  final store = DriftStudioStore.open(
    File('${studioFolder.path}/studio.sqlite'),
  );
  final files = StudioPhotoFiles(studioFolder);
  final capturePiece = CapturePiece(
    store: store,
    files: files,
    newId: newUuid,
    now: DateTime.now,
  );
  // Перший екран на це не чекає.
  unawaited(capturePiece.recover());

  runApp(
    ClaymoryApp(
      capture: CaptureDependencies(
        capturePiece: capturePiece,
        describeNewPiece: DescribeNewPiece(store: store),
        makeSeries: MakeSeries(store: store, newId: newUuid),
        piecePhotos: PiecePhotos(
          store: store,
          files: files,
          thumbnails: StudioThumbnails(
            studioFolder,
            files: files,
            encodeJpeg: encodeJpeg,
          ),
        ),
        createCamera: DeviceCamera.new,
        pickGalleryPhoto: pickGalleryPhoto,
        openAppSettings: openAppSettings,
      ),
    ),
  );
}

/// Єдина папка з даними. На iPhone її вже створив і виключив з iCloud
/// AppDelegate.swift, на Android вона з'являється тут.
Future<Directory> _openStudioFolder() async {
  final support = await getApplicationSupportDirectory();
  return Directory('${support.path}/studio').create(recursive: true);
}
