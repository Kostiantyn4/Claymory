import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';
import 'shelf/empty_shelf_screen.dart';

/// Корінь інтерфейсу: локалізація та стартовий екран.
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
      home: const EmptyShelfScreen(),
    );
  }
}
