import 'package:material_ui/material_ui.dart';

import '../theme/claymory_theme.dart';
import '../theme/design_tokens.dart';

const _padding = EdgeInsets.symmetric(
  horizontal: Spacing.md,
  vertical: Spacing.sm,
);

/// Головна дія екрана. На екрані така кнопка одна.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        minimumSize: const Size.fromHeight(Sizes.touchTarget),
        padding: _padding,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(Corners.primaryButton),
          ),
        ),
        textStyle: theme.textTheme.titleMedium,
      ),
      child: Text(label, textAlign: TextAlign.center),
    );
  }
}

/// Додаткова дія поруч із головною.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: colors.surfaceContainer,
        foregroundColor: colors.onSurface,
        minimumSize: const Size(Sizes.touchTarget, Sizes.touchTarget),
        padding: _padding,
        shape: ClaymoryTheme.controlShape(colors),
        textStyle: theme.textTheme.bodyMedium,
      ),
      child: Text(label, textAlign: TextAlign.center),
    );
  }
}
