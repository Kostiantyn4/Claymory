import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../widgets/empty_state.dart';
import '../widgets/screen_layout.dart';

/// Порожні «Замовлення».
class EmptyOrdersScreen extends StatelessWidget {
  const EmptyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ScreenLayout(
      title: l10n.tabOrders,
      child: EmptyState(
        title: l10n.ordersEmptyTitle,
        message: l10n.ordersEmptyMessage,
      ),
    );
  }
}
