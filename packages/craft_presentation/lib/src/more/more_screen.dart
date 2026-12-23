import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/design_tokens.dart';
import '../widgets/claymory_icon.dart';
import '../widgets/menu_card.dart';
import '../widgets/screen_layout.dart';
import 'empty_section_screen.dart';

/// Вкладка «Ще»: ідеї, скриня перемог і налаштування, без лічильників.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  static const double _cardHeight = 88;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ScreenLayout(
      title: l10n.tabMore,
      child: Column(
        spacing: Spacing.md,
        children: [
          MenuCard(
            icon: ClaymoryIcons.idea,
            title: l10n.moreIdeasTitle,
            hint: l10n.moreIdeasHint,
            minHeight: _cardHeight,
            showChevron: true,
            onTap: () =>
                _open(context, l10n.moreIdeasTitle, l10n.ideasEmptyTitle),
          ),
          MenuCard(
            icon: ClaymoryIcons.box,
            title: l10n.moreWinsTitle,
            hint: l10n.moreWinsHint,
            minHeight: _cardHeight,
            showChevron: true,
            onTap: () =>
                _open(context, l10n.moreWinsTitle, l10n.winsEmptyTitle),
          ),
          MenuCard(
            icon: ClaymoryIcons.settings,
            title: l10n.moreSettingsTitle,
            hint: l10n.moreSettingsHint,
            minHeight: _cardHeight,
            showChevron: true,
            onTap: () =>
                _open(context, l10n.moreSettingsTitle, l10n.settingsEmptyTitle),
          ),
        ],
      ),
    );
  }

  void _open(BuildContext context, String title, String emptyTitle) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EmptySectionScreen(title: title, emptyTitle: emptyTitle),
      ),
    );
  }
}
