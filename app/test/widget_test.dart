import 'package:craft_domain/craft_domain.dart';
import 'package:craft_presentation/craft_presentation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('застосунок запускається українською', (tester) async {
    await tester.pumpWidget(
      ClaymoryApp(
        capture: CaptureDependencies(
          capturePiece: CapturePiece(
            store: _Unused(),
            files: _Unused(),
            newId: () => '',
            now: DateTime.now,
          ),
          describeNewPiece: DescribeNewPiece(store: _Unused()),
          makeSeries: MakeSeries(store: _Unused(), newId: () => ''),
          piecePhotos: PiecePhotos(
            store: _Unused(),
            files: _Unused(),
            thumbnails: _UnusedThumbnails(),
          ),
          createCamera: DeviceCamera.new,
          pickGalleryPhoto: () async => null,
          openAppSettings: () async {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Полиця чекає на перший виріб'), findsOneWidget);
  });
}

/// Перший екран не звертається ні до бази, ні до файлів.
final class _Unused implements StudioStore, PhotoFiles {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}

/// Окремо, бо pathOf тут асинхронний, а в PhotoFiles ні.
final class _UnusedThumbnails implements Thumbnails {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}
