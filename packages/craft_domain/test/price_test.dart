import 'package:craft_domain/craft_domain.dart';
import 'package:test/test.dart';

void main() {
  for (final (text, expected) in [
    ('320', 32000),
    ('320,5', 32050),
    ('320.05', 32005),
    ('320,', 32000),
    (' 0,99 ', 99),
    ('', null),
    ('багато', null),
    ('1,234', null),
    ('-5', null),
  ]) {
    test('ціна «$text» дає $expected копійок', () {
      expect(priceMinorFromText(text), expected);
    });
  }
}
