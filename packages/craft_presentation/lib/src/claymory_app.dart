import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';
import 'shell/app_shell.dart';
import 'theme/claymory_theme.dart';

/// Корінь інтерфейсу: локалізація, теми та оболонка з вкладками.
class ClaymoryApp extends StatelessWidget {
  const ClaymoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      // Готовий список AppLocalizations до Flutter 3.50.2 містить застарілі
      // делегати, які material_ui не розпізнає.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      // Темна чи світла тема залежить від налаштування телефона.
      theme: ClaymoryTheme.light(defaultTargetPlatform),
      darkTheme: ClaymoryTheme.dark(defaultTargetPlatform),
      home: const AppShell(),
    );
  }
}
