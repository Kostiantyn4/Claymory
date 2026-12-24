/// Розміри з узгодженої дизайн-системи (полотно, сторінка «Дизайн-система»).
library;

abstract final class Spacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

abstract final class Corners {
  static const double control = 16;
  static const double card = 20;
  static const double primaryButton = 28;
  static const double sheet = 28;
  static const double navBar = 32;
}

abstract final class Sizes {
  static const double touchTarget = 56;
  static const double iconButtonVisible = 44;
  static const double formRow = 64;
  static const double navBar = 64;
  static const double addButton = 72;
  static const double shutter = 80;
  static const double controlOutline = 1.5;
}

/// Межі збільшення тексту там, де він інакше не вміститься на екран.
/// Решта тексту росте без обмежень.
abstract final class TextScaleLimits {
  static const double navBar = 1.3;
  static const double screenTitle = 1.4;
  static const double besideShutter = 1.3;

  /// Більший текст ставить сусідні поля одне під одним.
  static const double fieldsInRow = 1.3;
}
