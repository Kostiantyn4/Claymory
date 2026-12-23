import 'package:material_ui/material_ui.dart';

abstract final class Motion {
  static const Curve curve = Curves.easeOut;

  /// Тривалість руху; нуль, якщо в телефоні ввімкнено зменшення руху.
  static Duration durationOf(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : const Duration(milliseconds: 200);
}
