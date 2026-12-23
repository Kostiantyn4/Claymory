import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/claymory_theme.dart';
import '../theme/design_tokens.dart';

/// Порожній екран: креветка й спокійне пояснення, що тут буде.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    this.message,
    this.actions = const [],
    super.key,
  });

  final String title;
  final String? message;

  /// Кнопки на всю ширину під поясненням.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final message = this.message;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 180,
            height: 150,
            child: SvgPicture.asset(
              'assets/art/shrimp.svg',
              package: assetPackage,
              excludeFromSemantics: true,
            ),
          ),
          const SizedBox(height: Spacing.lg),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge,
          ),
          if (message != null) ...[
            const SizedBox(height: Spacing.lg),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          for (final action in actions) ...[
            SizedBox(height: action == actions.first ? Spacing.xl : Spacing.md),
            SizedBox(width: double.infinity, child: action),
          ],
        ],
      ),
    );
  }
}
