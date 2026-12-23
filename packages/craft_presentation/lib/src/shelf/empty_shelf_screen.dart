import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// Порожня «Полиця». Вкладки й кнопка «+» з'являться в задачі T201.
class EmptyShelfScreen extends StatelessWidget {
  const EmptyShelfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              AppLocalizations.of(context).shelfEmptyTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
      ),
    );
  }
}
