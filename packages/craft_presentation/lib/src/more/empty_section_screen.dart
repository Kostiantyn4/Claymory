import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';
import '../widgets/screen_layout.dart';
import '../widgets/tentacle_backdrop.dart';

/// Розділ із вкладки «Ще», поки в ньому немає вмісту. Кожен розділ отримає
/// власний екран у своїй задачі.
class EmptySectionScreen extends StatelessWidget {
  const EmptySectionScreen({
    required this.title,
    required this.emptyTitle,
    super.key,
  });

  final String title;
  final String emptyTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TentacleBackdrop(
        child: ScreenLayout(
          title: title,
          showBack: true,
          child: EmptyState(title: emptyTitle),
        ),
      ),
    );
  }
}
