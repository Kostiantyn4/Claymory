import 'dart:io';

import 'package:claymory/jpeg_encoder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory folder;

  setUp(() async {
    folder = await Directory.systemTemp.createTemp('claymory_test');
  });

  tearDown(() => folder.delete(recursive: true));

  Future<String> save(image.Image picture) async {
    final file = File('${folder.path}/source.jpg');
    await file.writeAsBytes(image.encodeJpg(picture));
    return file.path;
  }

  test('фото зменшується, повертається й лишається без метаданих', () async {
    final source = image.Image(width: 400, height: 200);
    source.exif.imageIfd
      // Телефон тримали вертикально.
      ..orientation = 6
      ..make = 'Phone';
    source.exif.gpsIfd['GPSLatitudeRef'] = 'N';
    final path = await save(source);
    expect(image.decodeJpg(await File(path).readAsBytes())!.exif.isEmpty, isFalse);

    final result = image.decodeJpg(await encodeJpeg(path, maxSide: 100))!;

    expect((result.width, result.height), (50, 100));
    expect(result.exif.isEmpty, isTrue);
  });

  test('маленьке фото не збільшується', () async {
    final path = await save(image.Image(width: 40, height: 20));

    final result = image.decodeJpg(await encodeJpeg(path, maxSide: 100))!;

    expect((result.width, result.height), (40, 20));
  });

  test('зіпсований файл дає помилку, а не порожнє фото', () async {
    final file = File('${folder.path}/broken.jpg');
    await file.writeAsString('це не фото');

    await expectLater(
      encodeJpeg(file.path, maxSide: 100),
      throwsA(isA<Exception>()),
    );
  });
}
