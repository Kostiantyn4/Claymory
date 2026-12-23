import 'piece.dart';

/// Запис журналу: один виріб перейшов з етапу на етап.
///
/// Поточний етап зберігає [Piece.stage]. Журнал потрібен для історії виробу
/// та для скасування.
final class StageTransition {
  StageTransition({
    required this.id,
    required this.pieceId,
    required this.from,
    required this.to,
    required this.changedAt,
    required this.batchId,
  }) {
    if (from == to) {
      throw ArgumentError.value(to, 'to', 'Етап не змінився');
    }
  }

  final String id;
  final String pieceId;
  final PieceStage from;
  final PieceStage to;
  final DateTime changedAt;

  /// Спільний для всіх виробів, переведених однією дією.
  final String batchId;
}
