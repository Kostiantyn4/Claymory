import '../entities/calendar_day.dart';
import '../entities/photo.dart';
import '../entities/piece.dart';
import '../ports/photo_files.dart';
import '../ports/studio_store.dart';
import '../ports/system_values.dart';
import '../rules/short_code.dart';

/// Фото збережено, але база не прийняла виріб.
///
/// Нічого не втрачено: виріб створить [CapturePiece.finish] або
/// [CapturePiece.recover] під час наступного запуску.
final class PieceNotSavedYet implements Exception {
  const PieceNotSavedYet(this.photo);

  final PendingPhoto photo;
}

/// Створює виріб одразу після фото або без нього.
///
/// Файл записується раніше за базу, тому збій між ними не губить знімка.
final class CapturePiece {
  const CapturePiece({
    required StudioStore store,
    required PhotoFiles files,
    required NewId newId,
    required Now now,
  }) : _store = store,
       _files = files,
       _newId = newId,
       _now = now;

  final StudioStore _store;
  final PhotoFiles _files;
  final NewId _newId;
  final Now _now;

  /// Створює виріб на етапі [stage]. [photoPath] є шляхом до свіжого знімка.
  ///
  /// Кидає [PieceNotSavedYet], якщо знімок уже в безпеці, а виробу ще немає.
  Future<Piece> call({required PieceStage stage, String? photoPath}) async {
    final pieceId = _newId();
    final now = _now();
    if (photoPath == null) {
      return _register(id: pieceId, createdAt: now, stage: stage);
    }

    final photo = PendingPhoto(
      photoId: _newId(),
      pieceId: pieceId,
      stage: stage,
      takenAt: now,
    );
    await _files.addPending(photo, photoPath);
    return finish(photo);
  }

  /// Довершує збереження знімка. Повторний виклик не створює другого виробу.
  Future<Piece> finish(PendingPhoto photo) async {
    final Piece piece;
    try {
      piece = await _register(
        id: photo.pieceId,
        createdAt: photo.takenAt,
        stage: photo.stage,
        photo: photo,
      );
    } on Exception {
      throw PieceNotSavedYet(photo);
    }

    try {
      await _files.publish(photo);
    } on Exception {
      // Виріб уже є, а файл перенесе recover під час наступного запуску.
    }
    return piece;
  }

  /// Довершує знімки, які перервав збій. Повертає кількість довершених.
  ///
  /// Невдалий знімок лишається на диску до наступної спроби.
  Future<int> recover() async {
    final List<PendingPhoto> photos;
    try {
      photos = await _files.pending();
    } on Exception {
      return 0;
    }

    var finished = 0;
    for (final photo in photos) {
      try {
        await finish(photo);
        finished++;
      } on PieceNotSavedYet {
        // Решта знімків від цього не залежить.
      }
    }
    return finished;
  }

  Future<Piece> _register({
    required String id,
    required DateTime createdAt,
    required PieceStage stage,
    PendingPhoto? photo,
  }) => _store.transaction((transaction) async {
    final existing = await transaction.piecesByIds({id});
    if (existing.isNotEmpty) return existing.single;

    final day = CalendarDay.fromDateTime(createdAt);
    final lastNumber = await transaction.lastShortCodeNumber(
      shortCodePrefix(day),
    );
    final piece = Piece(
      id: id,
      shortCode: nextShortCode(day, lastNumber: lastNumber),
      createdAt: createdAt,
      stage: stage,
    );
    await transaction.savePieces([piece]);
    if (photo != null) {
      await transaction.addPhoto(
        Photo(
          id: photo.photoId,
          fileName: photo.fileName,
          createdAt: createdAt,
          pieceId: id,
          stage: stage,
        ),
      );
    }
    return piece;
  });
}
