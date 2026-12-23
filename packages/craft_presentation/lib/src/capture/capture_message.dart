import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/design_tokens.dart';
import '../widgets/circle_icon_button.dart';
import '../widgets/claymory_icon.dart';
import '../widgets/empty_state.dart';
import '../widgets/tentacle_backdrop.dart';

/// Спокійне повідомлення замість видошукача: немає камери або вже збережено.
class CaptureMessage extends StatelessWidget {
  const CaptureMessage({
    required this.title,
    required this.message,
    required this.actions,
    this.showClose = true,
    super.key,
  });

  final String title;
  final String message;
  final List<Widget> actions;
  final bool showClose;

  @override
  Widget build(BuildContext context) {
    return TentacleBackdrop(
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(Spacing.lg),
              sliver: SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (showClose)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: CircleIconButton(
                          icon: ClaymoryIcons.close,
                          label: AppLocalizations.of(context).captureClose,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                    Expanded(
                      child: EmptyState(
                        title: title,
                        message: message,
                        actions: actions,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
