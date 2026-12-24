import 'dart:io';

import 'package:craft_domain/craft_domain.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../piece/stage_picker.dart';
import '../theme/design_tokens.dart';
import '../widgets/action_buttons.dart';
import '../widgets/circle_icon_button.dart';
import '../widgets/claymory_icon.dart';
import '../widgets/count_field.dart';
import '../widgets/labeled_field.dart';
import '../widgets/menu_card.dart';
import '../widgets/tentacle_backdrop.dart';

/// Зберігає деталі виробу. Повертає false, якщо не вдалося.
typedef SavePieceDetails =
    Future<bool> Function({
      required PieceStage stage,
      required String title,
      required int? priceMinor,
    });

/// Виріб уже збережено. Етап, назву, ціну й кількість можна пропустити.
class SavedPieceForm extends StatefulWidget {
  const SavedPieceForm({
    required this.piece,
    required this.photoPath,
    required this.onSave,
    required this.onMakeSeries,
    required this.onClose,
    super.key,
  });

  final Piece piece;

  /// Null, якщо виріб без фото.
  final String? photoPath;
  final SavePieceDetails onSave;

  /// Доповнює виріб до серії. Повертає false, якщо не вдалося.
  final Future<bool> Function(int size) onMakeSeries;
  final VoidCallback onClose;

  @override
  State<SavedPieceForm> createState() => _SavedPieceFormState();
}

class _SavedPieceFormState extends State<SavedPieceForm> {
  static const double _minWidthForRow = 360;

  final _title = TextEditingController();
  final _price = TextEditingController();
  late final AppLifecycleListener _lifecycle;

  late PieceStage _stage = widget.piece.stage;
  int _count = 1;
  bool _isClosing = false;

  @override
  void initState() {
    super.initState();
    // Схований застосунок система може закрити, тож введене зберігаємо одразу.
    _lifecycle = AppLifecycleListener(onInactive: _save);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _title.dispose();
    _price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _leave();
      },
      child: TentacleBackdrop(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(Spacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Spacing.md,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: Spacing.md,
                      children: [
                        _buildHeader(l10n),
                        if (widget.photoPath case final path?)
                          _PiecePhoto(path: path),
                        Text(
                          l10n.captureSavedHint,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        MenuCard(
                          icon: ClaymoryIcons.stage,
                          title: l10n.pieceStage,
                          hint: _stage.label(l10n),
                          minHeight: Sizes.formRow,
                          showChevron: true,
                          onTap: _pickStage,
                        ),
                        LabeledField(
                          label: l10n.pieceTitle,
                          controller: _title,
                          textCapitalization: TextCapitalization.sentences,
                          textInputAction: TextInputAction.next,
                        ),
                        _buildPriceAndCount(l10n),
                      ],
                    ),
                  ),
                ),
                PrimaryButton(label: l10n.captureDone, onPressed: _done),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Поруч, як у макеті, а на вузькому екрані чи з великим текстом у стовпчик.
  Widget _buildPriceAndCount(AppLocalizations l10n) {
    final price = LabeledField(
      label: l10n.piecePrice,
      controller: _price,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        // Пропускає лише те, що стане ціною.
        FilteringTextInputFormatter.allow(RegExp(r'^\d{1,7}([.,]\d{0,2})?')),
      ],
      textInputAction: TextInputAction.done,
    );
    final count = CountField(
      count: _count,
      max: maxSeriesSize,
      onChanged: (count) => setState(() => _count = count),
    );
    final media = MediaQuery.of(context);
    final fitsInRow =
        media.size.width >= _minWidthForRow &&
        media.textScaler.scale(1) <= TextScaleLimits.fieldsInRow;

    if (!fitsInRow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [price, count],
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          Expanded(child: price),
          Expanded(child: count),
        ],
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      spacing: Spacing.sm,
      children: [
        CircleIconButton(
          icon: ClaymoryIcons.close,
          label: l10n.captureSavedClose,
          onPressed: _leave,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(l10n.captureSavedTitle, style: textTheme.titleLarge),
              ),
              Text(
                l10n.captureSavedCode(widget.piece.shortCode),
                style: textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _pickStage() async {
    FocusScope.of(context).unfocus();
    final stage = await showStagePicker(context, selected: _stage);
    if (stage == null || !mounted) return;
    setState(() => _stage = stage);
    await _save();
  }

  /// «Готово»: якщо запис не вдався, лишає введене на екрані.
  Future<void> _done() => _close(evenIfFailed: false);

  /// Хрестик або жест «назад»: виходить у будь-якому разі.
  Future<void> _leave() => _close(evenIfFailed: true);

  Future<void> _close({required bool evenIfFailed}) async {
    if (_isClosing) return;
    _isClosing = true;
    // Копії створюються лише тут: під час автозбереження кількість ще можуть
    // змінити, і зайві вироби довелося б видаляти.
    final isSaved =
        await _save() && (_count == 1 || await widget.onMakeSeries(_count));
    if (!mounted) return;
    if (isSaved || evenIfFailed) {
      widget.onClose();
    } else {
      _isClosing = false;
    }
  }

  Future<bool> _save() async {
    final title = _title.text.trim();
    final priceMinor = priceMinorFromText(_price.text);
    final piece = widget.piece;
    final isUnchanged =
        _stage == piece.stage &&
        title == (piece.title ?? '') &&
        priceMinor == piece.priceMinor;
    if (isUnchanged) return true;
    return widget.onSave(stage: _stage, title: title, priceMinor: priceMinor);
  }
}

class _PiecePhoto extends StatelessWidget {
  const _PiecePhoto({required this.path});

  static const double _height = 230;

  final String path;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(Corners.card),
      child: Image.file(
        File(path),
        height: _height,
        fit: BoxFit.cover,
        // Розпаковуємо лише стільки пікселів, скільки видно на екрані.
        cacheWidth: (media.size.width * media.devicePixelRatio).round(),
        semanticLabel: AppLocalizations.of(context).capturePhotoLabel,
        // Файл ще може чекати на перенесення після збою.
        errorBuilder: (_, _, _) => const SizedBox.shrink(),
      ),
    );
  }
}
