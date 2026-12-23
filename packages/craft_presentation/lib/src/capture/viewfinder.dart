import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/claymory_theme.dart';
import '../theme/design_tokens.dart';
import '../widgets/action_buttons.dart';
import '../widgets/circle_icon_button.dart';
import '../widgets/claymory_icon.dart';

/// Видошукач із затвором. В обох темах темний, як у макеті: так краще видно
/// виріб.
class Viewfinder extends StatelessWidget {
  const Viewfinder({
    required this.preview,
    required this.onTakePhoto,
    required this.onPickFromGallery,
    required this.onSaveWithoutPhoto,
    required this.onClose,
    super.key,
  });

  /// Null, поки камера відкривається.
  final Widget? preview;

  /// Null робить кнопку неактивною.
  final VoidCallback? onTakePhoto;
  final VoidCallback? onPickFromGallery;
  final VoidCallback? onSaveWithoutPhoto;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = ClaymoryTheme.dark(Theme.of(context).platform);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Theme(
        data: theme,
        child: ColoredBox(
          color: theme.colorScheme.surface,
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Кадр видно повністю: на фото буде саме те, що тут.
                      if (preview case final preview?) Center(child: preview),
                      Align(
                        alignment: AlignmentDirectional.topStart,
                        child: Padding(
                          padding: const EdgeInsets.all(Spacing.sm),
                          child: CircleIconButton(
                            icon: ClaymoryIcons.close,
                            label: l10n.captureClose,
                            onPressed: onClose,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(Spacing.lg),
                  child: Row(
                    spacing: Spacing.sm,
                    children: [
                      Expanded(
                        child: _SideAction(
                          alignment: AlignmentDirectional.centerStart,
                          label: l10n.captureGallery,
                          onPressed: onPickFromGallery,
                        ),
                      ),
                      ShutterButton(
                        label: l10n.captureShutter,
                        onPressed: onTakePhoto,
                      ),
                      Expanded(
                        child: _SideAction(
                          alignment: AlignmentDirectional.centerEnd,
                          label: l10n.captureWithoutPhoto,
                          onPressed: onSaveWithoutPhoto,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Дія збоку від затвора.
class _SideAction extends StatelessWidget {
  const _SideAction({
    required this.alignment,
    required this.label,
    required this.onPressed,
  });

  final AlignmentGeometry alignment;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      // Поруч із затвором більший текст не вміститься.
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: TextScaleLimits.besideShutter,
        child: SecondaryButton(label: label, onPressed: onPressed),
      ),
    );
  }
}

/// Біле коло в кільці, як у макеті.
class ShutterButton extends StatelessWidget {
  const ShutterButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  static const double _ring = 5;

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return MergeSemantics(
      child: Semantics(
        button: true,
        enabled: onPressed != null,
        label: label,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: Container(
              width: Sizes.shutter,
              height: Sizes.shutter,
              // Рамка сама займає свою товщину, тож це проміжок до кола.
              padding: const EdgeInsets.all(_ring),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: colors.secondary, width: _ring),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.onPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
