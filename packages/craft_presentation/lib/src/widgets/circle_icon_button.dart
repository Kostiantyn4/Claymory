import 'package:material_ui/material_ui.dart';

import '../theme/claymory_theme.dart';
import '../theme/design_tokens.dart';
import 'claymory_icon.dart';

/// Кругла кнопка зі значком. Видиме коло менше за зону дотику, як у
/// дизайн-системі.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    super.key,
  });

  final ClaymoryIcons icon;

  /// Назва дії для екранного читача й підказки.
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: onPressed,
      tooltip: label,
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
        child: ClaymoryIcon(icon, color: colors.secondary, size: 22),
      ),
    );
  }
}
