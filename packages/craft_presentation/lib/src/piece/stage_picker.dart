import 'package:craft_domain/craft_domain.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/claymory_theme.dart';
import '../theme/design_tokens.dart';
import '../widgets/claymory_icon.dart';
import '../widgets/claymory_sheet.dart';

extension PieceStageLabel on PieceStage {
  String label(AppLocalizations l10n) => switch (this) {
    PieceStage.forming => l10n.stageForming,
    PieceStage.drying => l10n.stageDrying,
    PieceStage.bisqueFiring => l10n.stageBisqueFiring,
    PieceStage.glazing => l10n.stageGlazing,
    PieceStage.glazeFiring => l10n.stageGlazeFiring,
    PieceStage.finished => l10n.stageFinished,
  };
}

/// Дає вибрати будь-який етап. Повертає null, якщо вибір закрили.
Future<PieceStage?> showStagePicker(
  BuildContext context, {
  required PieceStage selected,
}) => showClaymorySheet<PieceStage>(
  context,
  builder: (_) => StagePicker(selected: selected),
);

class StagePicker extends StatelessWidget {
  const StagePicker({required this.selected, super.key});

  final PieceStage selected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          Spacing.lg,
          Spacing.xl,
          Spacing.lg,
          Spacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Spacing.sm,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.pieceStagePickerTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            for (final stage in PieceStage.values)
              _StageOption(
                label: stage.label(l10n),
                isSelected: stage == selected,
                onTap: () => Navigator.pop(context, stage),
              ),
          ],
        ),
      ),
    );
  }
}

/// Вибраний етап видно і за кольором, і за галочкою.
class _StageOption extends StatelessWidget {
  const _StageOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return MergeSemantics(
      child: Semantics(
        selected: isSelected,
        child: TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            backgroundColor: isSelected
                ? colors.secondaryContainer
                : colors.surfaceContainer,
            foregroundColor: colors.onSurface,
            minimumSize: const Size.fromHeight(Sizes.touchTarget),
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.lg,
              vertical: Spacing.sm,
            ),
            shape: ClaymoryTheme.controlShape(colors),
            textStyle: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: isSelected ? FontWeight.w600 : null,
            ),
          ),
          child: Row(
            children: [
              Expanded(child: Text(label)),
              if (isSelected)
                ClaymoryIcon(
                  ClaymoryIcons.check,
                  color: colors.secondary,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
