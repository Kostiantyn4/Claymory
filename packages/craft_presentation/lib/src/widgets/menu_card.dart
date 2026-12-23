import 'package:material_ui/material_ui.dart';

import '../theme/claymory_theme.dart';
import '../theme/design_tokens.dart';
import 'claymory_icon.dart';

/// Великий рядок зі значком, назвою та поясненням: меню «+» і вкладка «Ще».
class MenuCard extends StatelessWidget {
  const MenuCard({
    required this.icon,
    required this.title,
    required this.hint,
    required this.onTap,
    this.minHeight = 72,
    this.showChevron = false,
    super.key,
  });

  final ClaymoryIcons icon;
  final String title;
  final String hint;
  final VoidCallback onTap;
  final double minHeight;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textStyle = theme.textTheme.bodyMedium;
    final shape = ClaymoryTheme.controlShape(colors);

    return MergeSemantics(
      child: Semantics(
        button: true,
        child: Material(
          color: colors.surfaceContainer,
          shape: shape,
          child: InkWell(
            customBorder: shape,
            onTap: onTap,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: minHeight),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Spacing.lg,
                  vertical: Spacing.md,
                ),
                child: Row(
                  children: [
                    ClaymoryIcon(icon, color: colors.secondary),
                    const SizedBox(width: Spacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            style: textStyle?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            hint,
                            style: textStyle?.copyWith(
                              fontWeight: FontWeight.w400,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (showChevron)
                      ClaymoryIcon(
                        ClaymoryIcons.chevron,
                        color: colors.onSurface,
                        size: 20,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
