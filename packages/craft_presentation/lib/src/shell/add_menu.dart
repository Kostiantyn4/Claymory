import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/design_tokens.dart';
import '../theme/motion.dart';
import '../widgets/claymory_icon.dart';
import '../widgets/menu_card.dart';

/// Що людина вирішила додати через «+».
enum AddAction { piece, order, idea }

/// Відкриває меню «+». Повертає null, якщо його закрили без вибору.
Future<AddAction?> showAddMenu(BuildContext context) {
  final colors = Theme.of(context).colorScheme;

  return showModalBottomSheet<AddAction>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: colors.surface,
    barrierColor: colors.scrim,
    elevation: 0,
    clipBehavior: Clip.antiAlias,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(Corners.sheet)),
    ),
    sheetAnimationStyle: AnimationStyle(
      duration: Motion.durationOf(context),
      reverseDuration: Motion.durationOf(context),
      curve: Motion.curve,
    ),
    builder: (_) => const AddMenu(),
  );
}

class AddMenu extends StatelessWidget {
  const AddMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          Spacing.lg,
          Spacing.xl,
          Spacing.lg,
          Spacing.sm,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Spacing.md,
          children: [
            Semantics(
              header: true,
              child: Text(l10n.addMenuTitle, style: theme.textTheme.titleMedium),
            ),
            MenuCard(
              icon: ClaymoryIcons.piece,
              title: l10n.addMenuPieceTitle,
              hint: l10n.addMenuPieceHint,
              onTap: () => Navigator.pop(context, AddAction.piece),
            ),
            MenuCard(
              icon: ClaymoryIcons.box,
              title: l10n.addMenuOrderTitle,
              hint: l10n.addMenuOrderHint,
              onTap: () => Navigator.pop(context, AddAction.order),
            ),
            MenuCard(
              icon: ClaymoryIcons.idea,
              title: l10n.addMenuIdeaTitle,
              hint: l10n.addMenuIdeaHint,
              onTap: () => Navigator.pop(context, AddAction.idea),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.secondary,
                minimumSize: const Size.fromHeight(Sizes.touchTarget),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Corners.control),
                ),
                textStyle: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: Text(l10n.addMenuClose),
            ),
          ],
        ),
      ),
    );
  }
}
