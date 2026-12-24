import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/claymory_theme.dart';
import '../theme/design_tokens.dart';
import 'claymory_icon.dart';

/// Кількість виробів із кнопками «−» і «+», від 1 до [max].
class CountField extends StatelessWidget {
  const CountField({
    required this.count,
    required this.max,
    required this.onChanged,
    super.key,
  });

  final int count;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minHeight: Sizes.touchTarget),
      decoration: ShapeDecoration(
        color: theme.colorScheme.surfaceContainer,
        shape: ClaymoryTheme.controlShape(theme.colorScheme),
      ),
      child: Row(
        children: [
          _StepButton(
            icon: ClaymoryIcons.minus,
            label: l10n.pieceCountLess,
            onPressed: count > 1 ? () => onChanged(count - 1) : null,
          ),
          Expanded(
            child: Semantics(
              liveRegion: true,
              label: l10n.pieceCountLabel(count),
              excludeSemantics: true,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  l10n.pieceCount(count),
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ),
          ),
          _StepButton(
            icon: ClaymoryIcons.add,
            label: l10n.pieceCountMore,
            onPressed: count < max ? () => onChanged(count + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  static const double _disabledOpacity = 0.4;

  final ClaymoryIcons icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.secondary;

    return IconButton(
      onPressed: onPressed,
      tooltip: label,
      constraints: const BoxConstraints.tightFor(
        width: Sizes.touchTarget,
        height: Sizes.touchTarget,
      ),
      padding: EdgeInsets.zero,
      icon: ClaymoryIcon(
        icon,
        color: onPressed == null
            ? color.withValues(alpha: _disabledOpacity)
            : color,
        size: 22,
      ),
    );
  }
}
