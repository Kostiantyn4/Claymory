import 'package:craft_domain/craft_domain.dart';

/// Заміна бази для тестів: після помилки повертає попередній стан.
final class InMemoryStudioStore implements StudioStore {
  InMemoryStudioStore(Iterable<Piece> pieces)
    : _pieces = {for (final piece in pieces) piece.id: piece};

  Map<String, Piece> _pieces;
  List<StageTransition> _transitions = [];

  /// Імітує збій бази під час запису в журнал.
  bool failOnAddTransitions = false;

  List<StageTransition> get transitions => List.unmodifiable(_transitions);

  Piece piece(String id) => _pieces[id]!;

  /// Змінює виріб в обхід сценаріїв, наприклад продає його.
  void replacePiece(Piece piece) => _pieces[piece.id] = piece;

  @override
  Future<T> transaction<T>(
    Future<T> Function(StudioTransaction transaction) action,
  ) async {
    final piecesBefore = Map.of(_pieces);
    final transitionsBefore = List.of(_transitions);
    try {
      return await action(_InMemoryTransaction(this));
    } on Object {
      _pieces = piecesBefore;
      _transitions = transitionsBefore;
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
