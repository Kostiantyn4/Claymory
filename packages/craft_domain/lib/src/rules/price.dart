final _price = RegExp(r'^(\d{1,7})(?:[.,](\d{0,2}))?$');

/// Перетворює введену ціну в гривнях на копійки, наприклад «320,5» на 32050.
///
/// Повертає null для порожнього або незрозумілого тексту. Рахує цілими
/// числами, тому копійки не губляться на округленні.
int? priceMinorFromText(String text) {
  final match = _price.firstMatch(text.trim());
  if (match == null) return null;
  final kopiykas = (match.group(2) ?? '').padRight(2, '0');
  return int.parse(match.group(1)!) * 100 + int.parse(kopiykas);
}
