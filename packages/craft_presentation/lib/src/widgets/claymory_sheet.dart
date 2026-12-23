import 'package:material_ui/material_ui.dart';

import '../theme/design_tokens.dart';
import '../theme/motion.dart';

/// Показує меню, що виїжджає знизу. Повертає null, якщо його закрили без
/// вибору.
Future<T?> showClaymorySheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) {
  final colors = Theme.of(context).colorScheme;

  return showModalBottomSheet<T>(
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
    builder: builder,
  );
}
