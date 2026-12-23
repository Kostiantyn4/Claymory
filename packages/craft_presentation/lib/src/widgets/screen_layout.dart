import 'package:material_ui/material_ui.dart';

import '../theme/design_tokens.dart';
import 'circle_icon_button.dart';
import 'claymory_icon.dart';

/// Заголовок і вміст екрана. Вміст займає решту висоти, а якщо не вміщується,
/// екран прокручується.
class ScreenLayout extends StatelessWidget {
  const ScreenLayout({
    required this.title,
    required this.child,
    this.showBack = false,
    super.key,
  });

  final String title;
  final Widget child;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
            sliver: SliverToBoxAdapter(
              child: _ScreenHeader(title: title, showBack: showBack),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
            sliver: SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: Spacing.lg),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScreenHeader extends StatelessWidget {
  const _ScreenHeader({required this.title, required this.showBack});

  final String title;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: Sizes.touchTarget),
      child: Row(
        children: [
          if (showBack) ...[
            CircleIconButton(
              icon: ClaymoryIcons.back,
              label: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(width: Spacing.sm),
          ],
          Expanded(
            child: Semantics(
              header: true,
              child: MediaQuery.withClampedTextScaling(
                maxScaleFactor: TextScaleLimits.screenTitle,
                child: Text(
                  title,
                  style: showBack ? textTheme.titleLarge : textTheme.displaySmall,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
