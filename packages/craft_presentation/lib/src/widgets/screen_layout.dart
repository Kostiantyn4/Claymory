import 'package:material_ui/material_ui.dart';

import '../theme/claymory_theme.dart';
import '../theme/design_tokens.dart';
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
            const _BackButton(),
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

/// Видиме коло менше за зону дотику, як у дизайн-системі.
class _BackButton extends StatelessWidget {
  const _BackButton();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: () => Navigator.of(context).maybePop(),
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      constraints: const BoxConstraints.tightFor(
        width: Sizes.touchTarget,
        height: Sizes.touchTarget,
      ),
      padding: EdgeInsets.zero,
      icon: Container(
        width: Sizes.iconButtonVisible,
        height: Sizes.iconButtonVisible,
        alignment: Alignment.center,
        decoration: ShapeDecoration(
          color: colors.surfaceContainer,
          shape: CircleBorder(side: ClaymoryTheme.controlOutline(colors)),
        ),
        child: ClaymoryIcon(
          ClaymoryIcons.back,
          color: colors.secondary,
          size: 22,
        ),
      ),
    );
  }
}
