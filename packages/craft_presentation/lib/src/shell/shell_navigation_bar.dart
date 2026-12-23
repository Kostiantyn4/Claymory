import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/design_tokens.dart';
import '../theme/motion.dart';
import '../widgets/claymory_icon.dart';

/// Вкладки в порядку показу. Перша відкривається під час запуску.
enum ShellTab { shelf, work, orders, more }

/// Нижня панель: чотири вкладки й піднята кнопка «+» посередині.
class ShellNavigationBar extends StatelessWidget {
  const ShellNavigationBar({
    required this.selected,
    required this.onSelected,
    required this.onAdd,
    super.key,
  });

  final ShellTab selected;
  final ValueChanged<ShellTab> onSelected;
  final VoidCallback onAdd;

  /// На скільки «+» виступає над панеллю.
  static const double _addButtonRise = 9;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(Spacing.lg, 0, Spacing.lg, Spacing.lg),
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: TextScaleLimits.navBar,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
              height: Sizes.navBar,
              margin: const EdgeInsets.only(top: _addButtonRise),
              padding: const EdgeInsets.all(Spacing.xs),
              decoration: BoxDecoration(
                color: colors.surfaceContainer,
                borderRadius: BorderRadius.circular(Corners.navBar),
                border: Border.all(
                  color: colors.outlineVariant,
                  width: Sizes.controlOutline,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Ширини 100/100 і 115/85 дають місце довгому слову
                  // «Замовлення» й лишають «+» рівно посередині.
                  _tab(ShellTab.shelf, ClaymoryIcons.shelf, l10n.tabShelf, 100),
                  _tab(ShellTab.work, ClaymoryIcons.work, l10n.tabWork, 100),
                  const SizedBox(width: Sizes.addButton),
                  _tab(ShellTab.orders, ClaymoryIcons.box, l10n.tabOrders, 115),
                  _tab(ShellTab.more, ClaymoryIcons.more, l10n.tabMore, 85),
                ],
              ),
            ),
            _AddButton(label: l10n.addButtonLabel, onPressed: onAdd),
          ],
        ),
      ),
    );
  }

  Widget _tab(ShellTab tab, ClaymoryIcons icon, String label, int flex) {
    return Expanded(
      flex: flex,
      child: _TabButton(
        icon: icon,
        label: label,
        isSelected: tab == selected,
        onTap: () => onSelected(tab),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final ClaymoryIcons icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final color = isSelected ? colors.secondary : colors.onSurface;
    final borderRadius = BorderRadius.circular(Corners.navBar - Spacing.xs);

    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: isSelected,
        child: AnimatedContainer(
          duration: Motion.durationOf(context),
          curve: Motion.curve,
          decoration: BoxDecoration(
            color: isSelected
                ? colors.secondaryContainer
                : colors.secondaryContainer.withValues(alpha: 0),
            borderRadius: borderRadius,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: borderRadius,
              onTap: onTap,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClaymoryIcon(icon, color: color),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: color,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return MergeSemantics(
      child: Semantics(
        button: true,
        label: label,
        child: SizedBox.square(
          dimension: Sizes.addButton,
          child: Material(
            color: colors.primary,
            // Обідок кольору тла відділяє «+» від панелі.
            shape: CircleBorder(side: BorderSide(color: colors.surface, width: 4)),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onPressed,
              child: Center(
                child: ClaymoryIcon(
                  ClaymoryIcons.add,
                  color: colors.onPrimary,
                  size: 32,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
