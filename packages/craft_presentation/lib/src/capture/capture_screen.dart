import 'package:craft_domain/craft_domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../widgets/action_buttons.dart';
import 'capture_camera.dart';
import 'capture_cubit.dart';
import 'capture_dependencies.dart';
import 'capture_message.dart';
import 'capture_state.dart';
import 'saved_piece_form.dart';
import 'viewfinder.dart';

/// Екран зйомки: один дотик до затвора зберігає виріб на етапі [stage].
class CaptureScreen extends StatefulWidget {
  const CaptureScreen({
    required this.dependencies,
    required this.stage,
    super.key,
  });

  final CaptureDependencies dependencies;
  final PieceStage stage;

  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  late final CaptureCamera _camera;
  late final CaptureCubit _cubit;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _camera = widget.dependencies.createCamera();
    _cubit = CaptureCubit(
      capturePiece: widget.dependencies.capturePiece,
      describeNewPiece: widget.dependencies.describeNewPiece,
      makeSeries: widget.dependencies.makeSeries,
      piecePhotos: widget.dependencies.piecePhotos,
      pickGalleryPhoto: widget.dependencies.pickGalleryPhoto,
      camera: _camera,
      stage: widget.stage,
    )..open();
    _lifecycle = AppLifecycleListener(
      onInactive: _cubit.pause,
      onResume: _cubit.resume,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CaptureCubit, CaptureState>(
      bloc: _cubit,
      listener: _showError,
      builder: (context, state) => PopScope(
        // Закриття посеред запису лишило б людину без відповіді.
        canPop: state is! CaptureSaving && state is! CapturePicking,
        child: Scaffold(body: _buildContent(context, state)),
      ),
    );
  }

  Widget _buildContent(BuildContext context, CaptureState state) {
    final l10n = AppLocalizations.of(context);

    return switch (state) {
      CaptureStarting() => _buildViewfinder(showsPreview: false),
      CaptureReady() => _buildViewfinder(isReady: true),
      CaptureSaving(showsPreview: true) => _buildViewfinder(canClose: false),
      // Запис триває мить: порожнє тло спокійніше за зайвий екран.
      CaptureSaving(showsPreview: false) ||
      CapturePicking() => const SizedBox.expand(),
      CaptureWithoutCamera(issue: CameraIssue.denied) => CaptureMessage(
        title: l10n.captureDeniedTitle,
        message: l10n.captureDeniedMessage,
        actions: [
          PrimaryButton(
            label: l10n.captureOpenSettings,
            onPressed: _openSettings,
          ),
          SecondaryButton(
            label: l10n.capturePickPhoto,
            onPressed: _cubit.pickFromGallery,
          ),
          SecondaryButton(
            label: l10n.captureWithoutPhoto,
            onPressed: _cubit.saveWithoutPhoto,
          ),
        ],
      ),
      CaptureWithoutCamera(issue: CameraIssue.unavailable) => CaptureMessage(
        title: l10n.captureUnavailableTitle,
        message: l10n.captureUnavailableMessage,
        actions: [
          PrimaryButton(
            label: l10n.capturePickPhoto,
            onPressed: _cubit.pickFromGallery,
          ),
          SecondaryButton(
            label: l10n.captureWithoutPhoto,
            onPressed: _cubit.saveWithoutPhoto,
          ),
        ],
      ),
      CapturePhotoKept() => CaptureMessage(
        title: l10n.capturePhotoKeptTitle,
        message: l10n.capturePhotoKeptMessage,
        actions: [
          PrimaryButton(label: l10n.captureRetry, onPressed: _cubit.retry),
        ],
      ),
      CaptureSaved(:final piece, :final photoPath) => SavedPieceForm(
        piece: piece,
        photoPath: photoPath,
        onSave: _cubit.describe,
        onMakeSeries: _cubit.makeSeries,
        onClose: _close,
      ),
    };
  }

  Widget _buildViewfinder({
    bool showsPreview = true,
    bool isReady = false,
    bool canClose = true,
  }) => Viewfinder(
    preview: showsPreview ? _camera.buildPreview() : null,
    onTakePhoto: isReady ? _cubit.takePhoto : null,
    onPickFromGallery: isReady ? _cubit.pickFromGallery : null,
    onSaveWithoutPhoto: isReady ? _cubit.saveWithoutPhoto : null,
    onClose: canClose ? _close : null,
  );

  void _showError(BuildContext context, CaptureState state) {
    final error = switch (state) {
      CaptureReady(:final error) => error,
      CaptureWithoutCamera(:final error) => error,
      CaptureSaved(:final error) => error,
      _ => null,
    };
    if (error == null) return;

    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(switch (error) {
            CaptureError.photoNotSaved => l10n.capturePhotoFailed,
            CaptureError.pieceNotSaved => l10n.capturePieceFailed,
            CaptureError.detailsNotSaved => l10n.captureDetailsFailed,
            CaptureError.seriesNotSaved => l10n.captureSeriesFailed,
          }),
        ),
      );
  }

  void _openSettings() {
    _cubit.willOpenSettings();
    widget.dependencies.openAppSettings();
  }

  void _close() => Navigator.of(context).pop();
}
