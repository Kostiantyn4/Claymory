import 'dart:io';

import 'package:craft_presentation/l10n/generated/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('кількість виробів має правильні українські форми', () {
    final l10n = lookupAppLocalizations(const Locale('uk'));

    expect(l10n.shelfPieceCount(1), '1 виріб');
    expect(l10n.shelfPieceCount(2), '2 вироби');
    expect(l10n.shelfPieceCount(5), '5 виробів');
    expect(l10n.shelfPieceCount(11), '11 виробів');
    expect(l10n.shelfPieceCount(21), '21 виріб');
    expect(l10n.shelfPieceCount(22), '22 вироби');
  });

  test('у коді екранів немає вшитого українського тексту', () {
    final cyrillic = RegExp('[А-Яа-яІіЇїЄєҐґ]');
    final offenders = <String>[];

    final files = Directory('lib/src')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));

    for (final file in files) {
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final isComment = lines[i].trimLeft().startsWith('//');
        if (!isComment && cyrillic.hasMatch(lines[i])) {
          offenders.add('${file.path}:${i + 1}');
        }
      }
    }

    expect(offenders, isEmpty, reason: 'Перенесіть текст у app_uk.arb');
  });
}
