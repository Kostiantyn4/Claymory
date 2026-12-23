/// Зменшені копії фото для списків.
abstract interface class Thumbnails {
  /// Шлях до мініатюри. Якщо її ще немає, спершу створює.
  Future<String> pathOf(String photoFileName);
}
