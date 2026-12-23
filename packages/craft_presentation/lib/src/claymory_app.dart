import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';
import 'capture/capture_dependencies.dart';
import 'shell/app_shell.dart';
import 'theme/claymory_theme.dart';

/// Корінь інтерфейсу: локалізація, теми та оболонка з вкладками.
class ClaymoryApp extends StatelessWidget {
  const ClaymoryApp({required this.capture, super.key});

  final CaptureDependencies capture;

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
      home: AppShell(capture: capture),
    );
  }
}
