import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import 'shelf/empty_shelf_screen.dart';

/// Корінь інтерфейсу: локалізація та стартовий екран.
class ClaymoryApp extends StatelessWidget {
  const ClaymoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const EmptyShelfScreen(),
    );
  }
}
