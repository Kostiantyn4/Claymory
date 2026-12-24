import '../entities/design.dart';
import '../entities/photo.dart';
import '../entities/piece.dart';
import '../entities/stage_transition.dart';

/// Єдиний шлях до змін у даних майстерні.
abstract interface class StudioStore {
  /// Виконує [action] повністю або не змінює нічого.
  ///
  /// Якщо [action] завершується помилкою, усі зміни відкочуються, а помилка
  /// передається далі.
  Future<T> transaction<T>(
    Future<T> Function(StudioTransaction transaction) action,
  );
}

/// Читання й запис у межах однієї транзакції.
abstract interface class StudioTransaction {
  /// Вироби з указаними [ids]. Відсутні просто не потрапляють у відповідь.
  Future<List<Piece>> piecesByIds(Set<String> ids);

  Future<void> savePieces(List<Piece> pieces);

  /// Найбільший номер серед коротких кодів, що починаються з [prefix], або 0.
  Future<int> lastShortCodeNumber(String prefix);

  Future<void> addPhoto(Photo photo);

  /// Фото виробу, найновіші спочатку.
  Future<List<Photo>> photosOfPiece(String pieceId);

  Future<void> addDesign(Design design);

  /// Спільне фото серії, до якої належить виріб, або null.
  Future<Photo?> seriesPhotoOf(String pieceId);

  /// Виправляє етап зйомки в усіх фото виробу.
  Future<void> setPhotosStage(String pieceId, PieceStage stage);

  Future<void> addTransitions(List<StageTransition> transitions);

  Future<List<StageTransition>> transitionsByBatch(String batchId);

  /// Останній записаний перехід кожного виробу, ключем є id виробу.
  ///
  /// Якщо час збігається, останнім є той, що доданий пізніше.
  Future<Map<String, StageTransition>> latestTransitions(Set<String> pieceIds);

  Future<void> removeTransitions(Set<String> transitionIds);
}
