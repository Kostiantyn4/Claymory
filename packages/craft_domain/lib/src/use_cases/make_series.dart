import '../entities/calendar_day.dart';
import '../entities/design.dart';
import '../ports/studio_store.dart';
import '../ports/system_values.dart';
import '../rules/short_code.dart';

/// Найбільша серія, яку можна створити за раз.
const maxSeriesSize = 50;

/// Робить з одного виробу серію однакових.
///
/// Кожен виріб лишається окремим записом із власним кодом, бо один може
/// тріснути, а інший продатися. Фото в серії одне, спільне.
final class MakeSeries {
  const MakeSeries({required StudioStore store, required NewId newId})
    : _store = store,
      _newId = newId;

  final StudioStore _store;
  final NewId _newId;

  /// Доповнює виріб [pieceId] копіями, щоб разом їх було [size].
  ///
  /// Виріб, який уже в серії, лишається як є: повторний виклик не подвоює її.
  Future<void> call(String pieceId, {required int size}) async {
    RangeError.checkValueInInterval(size, 1, maxSeriesSize, 'size');
    if (size == 1) return;

    await _store.transaction((transaction) async {
      final piece = (await transaction.piecesByIds({pieceId})).single;
      if (piece.designId != null) return;

      final photos = await transaction.photosOfPiece(pieceId);
      final design = Design(
        id: _newId(),
        referencePhotoId: photos.firstOrNull?.id,
      );
      await transaction.addDesign(design);

      final day = CalendarDay.fromDateTime(piece.createdAt);
      final lastNumber = await transaction.lastShortCodeNumber(
        shortCodePrefix(day),
      );
      final first = piece.joinSeries(design.id);
      await transaction.savePieces([
        first,
        for (var index = 0; index < size - 1; index++)
          first.copyAs(
            id: _newId(),
            shortCode: nextShortCode(day, lastNumber: lastNumber + index),
          ),
      ]);
    });
  }
}
