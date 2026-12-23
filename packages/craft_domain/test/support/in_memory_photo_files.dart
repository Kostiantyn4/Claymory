import 'package:craft_domain/craft_domain.dart';

/// Заміна папок із фото для тестів.
final class InMemoryPhotoFiles implements PhotoFiles {
  final Map<String, PendingPhoto> _pending = {};
  final Set<String> published = {};

  bool failOnAddPending = false;
  bool failOnPublish = false;

  int get pendingCount => _pending.length;

  @override
  Future<void> addPending(PendingPhoto photo, String sourcePath) async {
    if (failOnAddPending) throw Exception('Немає місця');
    _pending[photo.photoId] = photo;
  }

  @override
  String pathOf(String fileName) => 'photos/$fileName';

  @override
  Future<List<PendingPhoto>> pending() async => List.of(_pending.values);

  @override
  Future<void> publish(PendingPhoto photo) async {
    if (failOnPublish) throw Exception('Файл не перенесено');
    if (_pending.remove(photo.photoId) != null) published.add(photo.fileName);
  }
}
