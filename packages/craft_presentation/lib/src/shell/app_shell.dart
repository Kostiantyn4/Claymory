import 'package:craft_domain/craft_domain.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../capture/capture_dependencies.dart';
import '../capture/capture_screen.dart';
import '../more/more_screen.dart';
import '../orders/empty_orders_screen.dart';
import '../shelf/empty_shelf_screen.dart';
import '../widgets/tentacle_backdrop.dart';
import '../work/empty_work_screen.dart';
import 'add_menu.dart';
import 'shell_navigation_bar.dart';

/// Оболонка застосунку: вкладки та «+». Завжди відкривається на «Полиці».
class AppShell extends StatefulWidget {
  const AppShell({required this.capture, super.key});

  final CaptureDependencies capture;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  ShellTab _selected = ShellTab.shelf;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Тло йде під панель, а відступ для вмісту Scaffold додає сам.
      extendBody: true,
      body: TentacleBackdrop(
        // Вкладки лишаються в пам'яті, тому прокрутка не губиться.
        child: IndexedStack(
          index: _selected.index,
          children: [
            for (final tab in ShellTab.values)
              switch (tab) {
                ShellTab.shelf => const EmptyShelfScreen(),
                ShellTab.work => const EmptyWorkScreen(),
                ShellTab.orders => const EmptyOrdersScreen(),
                ShellTab.more => const MoreScreen(),
              },
          ],
        ),
      ),
      bottomNavigationBar: ShellNavigationBar(
        selected: _selected,
        onSelected: (tab) => setState(() => _selected = tab),
        onAdd: _openAddMenu,
      ),
    );
  }

  Future<void> _openAddMenu() async {
    final action = await showAddMenu(context);
    if (action == null || !mounted) return;

    switch (action) {
      case AddAction.piece:
        await _openCapture();
      // Замовлення з'явиться в T401, ідея в T505.
      case AddAction.order || AddAction.idea:
        _showComingSoon();
    }
  }

  /// З «Полиці» фотографують готове, з інших вкладок те, що ще роблять.
  Future<void> _openCapture() => Navigator.of(context).push(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => CaptureScreen(
        dependencies: widget.capture,
        stage: _selected == ShellTab.shelf
            ? PieceStage.finished
            : PieceStage.forming,
      ),
    ),
  );

  void _showComingSoon() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).actionComingSoon)),
      );
  }
}
