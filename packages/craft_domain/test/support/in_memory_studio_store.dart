import 'dart:math';

import 'package:craft_domain/craft_domain.dart';

/// Заміна бази для тестів: після помилки повертає попередній стан.
final class InMemoryStudioStore implements StudioStore {
  InMemoryStudioStore(Iterable<Piece> pieces)
    : _pieces = {for (final piece in pieces) piece.id: piece};

  Map<String, Piece> _pieces;
  List<StageTransition> _transitions = [];
  List<Photo> _photos = [];
  List<Design> _designs = [];

  /// Імітує збій бази під час запису в журнал.
  bool failOnAddTransitions = false;

  /// Імітує збій бази під час запису фото.
  bool failOnAddPhoto = false;

  List<StageTransition> get transitions => List.unmodifiable(_transitions);

  List<Photo> get photos => List.unmodifiable(_photos);

  List<Design> get designs => List.unmodifiable(_designs);

  List<Piece> get pieces => List.unmodifiable(_pieces.values);

  Piece piece(String id) => _pieces[id]!;

  /// Змінює виріб в обхід сценаріїв, наприклад продає його.
  void replacePiece(Piece piece) => _pieces[piece.id] = piece;

  @override
  Future<T> transaction<T>(
    Future<T> Function(StudioTransaction transaction) action,
  ) async {
    final piecesBefore = Map.of(_pieces);
    final transitionsBefore = List.of(_transitions);
    final photosBefore = List.of(_photos);
    final designsBefore = List.of(_designs);
    try {
      return await action(_InMemoryTransaction(this));
    } on Object {
      _pieces = piecesBefore;
      _transitions = transitionsBefore;
      _photos = photosBefore;
      _designs = designsBefore;
      rethrow;
    }
  }
}

final class _InMemoryTransaction implements StudioTransaction {
  const _InMemoryTransaction(this._store);

  final InMemoryStudioStore _store;

  @override
  Future<List<Piece>> piecesByIds(Set<String> ids) async => [
    for (final id in ids) ?_store._pieces[id],
  ];

  @override
  Future<void> savePieces(List<Piece> pieces) async {
    for (final piece in pieces) {
      _store._pieces[piece.id] = piece;
    }
  }

  @override
  Future<int> lastShortCodeNumber(String prefix) async => [
    0,
    for (final piece in _store._pieces.values)
      if (piece.shortCode.split('-') case [final day, final number]
          when day == prefix)
        int.parse(number),
  ].reduce(max);

  @override
  Future<void> addPhoto(Photo photo) async {
    if (_store.failOnAddPhoto) throw Exception('Збій запису фото');
    _store._photos.add(photo);
  }

  @override
  Future<List<Photo>> photosOfPiece(String pieceId) async => [
    for (final photo in _store._photos)
      if (photo.pieceId == pieceId) photo,
  ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  @override
  Future<void> addDesign(Design design) async => _store._designs.add(design);

  @override
  Future<Photo?> seriesPhotoOf(String pieceId) async {
    final designId = _store._pieces[pieceId]?.designId;
    final photoId = _store._designs
        .where((design) => design.id == designId)
        .firstOrNull
        ?.referencePhotoId;
    return _store._photos.where((photo) => photo.id == photoId).firstOrNull;
  }

  @override
  Future<void> setPhotosStage(String pieceId, PieceStage stage) async {
    _store._photos = [
      for (final photo in _store._photos)
        if (photo.pieceId == pieceId)
          Photo(
            id: photo.id,
            fileName: photo.fileName,
            createdAt: photo.createdAt,
            pieceId: photo.pieceId,
            stage: stage,
          )
        else
          photo,
    ];
  }

  @override
  Future<void> addTransitions(List<StageTransition> transitions) async {
    if (_store.failOnAddTransitions) throw StateError('Збій запису');
    _store._transitions.addAll(transitions);
  }

  @override
  Future<List<StageTransition>> transitionsByBatch(String batchId) async => [
    for (final item in _store._transitions)
      if (item.batchId == batchId) item,
  ];

  @override
  Future<Map<String, StageTransition>> latestTransitions(
    Set<String> pieceIds,
  ) async => {
    // Пізніший запис журналу замінює попередній з тим самим ключем.
    for (final item in _store._transitions)
      if (pieceIds.contains(item.pieceId)) item.pieceId: item,
  };

  @override
  Future<void> removeTransitions(Set<String> transitionIds) async {
    _store._transitions.removeWhere((item) => transitionIds.contains(item.id));
  }
}
