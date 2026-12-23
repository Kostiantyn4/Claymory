import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../widgets/empty_state.dart';
import '../widgets/screen_layout.dart';

/// Порожня «Полиця».
class EmptyShelfScreen extends StatelessWidget {
  const EmptyShelfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ScreenLayout(
      title: l10n.tabShelf,
      child: EmptyState(title: l10n.shelfEmptyTitle),
    );
  }
}
