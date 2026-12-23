import 'dart:io';
import 'dart:typed_data';

import 'package:craft_data/craft_data.dart';
import 'package:test/test.dart';

void main() {
  late Directory folder;
  late StudioThumbnails thumbnails;
  late List<String> encoded;
  var fails = false;

  setUp(() async {
    folder = await Directory.systemTemp.createTemp('claymory_test');
    encoded = [];
    fails = false;
    thumbnails = StudioThumbnails(
      folder,
      files: StudioPhotoFiles(folder),
      encodeJpeg: (path, {required maxSide}) async {
        if (fails) throw Exception('Зіпсоване фото');
        encoded.add(path);
        return Uint8List.fromList([maxSide ~/ 100]);
      },
    );
  });

  tearDown(() => folder.delete(recursive: true));

  test('мініатюра створюється один раз', () async {
    final paths = await Future.wait([
      thumbnails.pathOf('a.jpg'),
      thumbnails.pathOf('a.jpg'),
    ]);
    await thumbnails.pathOf('a.jpg');

    expect(paths.toSet(), {'${folder.path}/thumbnails/a.jpg'});
    expect(encoded, ['${folder.path}/photos/a.jpg']);
    expect(await File(paths.first).readAsBytes(), [4]);
  });

  test('стерта мініатюра з’являється знову', () async {
    await File(await thumbnails.pathOf('a.jpg')).delete();

    expect(await File(await thumbnails.pathOf('a.jpg')).exists(), isTrue);
    expect(encoded, hasLength(2));
  });

  test('після помилки можна спробувати ще раз', () async {
    fails = true;
    await expectLater(thumbnails.pathOf('a.jpg'), throwsA(isA<Exception>()));

    fails = false;
    expect(await File(await thumbnails.pathOf('a.jpg')).exists(), isTrue);
  });
}
