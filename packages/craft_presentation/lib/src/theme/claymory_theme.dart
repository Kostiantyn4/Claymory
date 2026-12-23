import 'package:material_ui/material_ui.dart';

import 'design_tokens.dart';

/// Пакет, у якому лежать шрифт і малюнки.
const assetPackage = 'craft_presentation';

/// Назва шрифту з пакета: Flutter додає до неї шлях пакета.
const _inter = 'packages/$assetPackage/Inter';

/// Темна й світла теми з кольорами та розмірами узгодженого дизайну.
abstract final class ClaymoryTheme {
  static ThemeData light(TargetPlatform platform) => _build(_light, platform);

  static ThemeData dark(TargetPlatform platform) => _build(_dark, platform);

  static const _dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF4655B8),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFFC7CCFF),
    onSecondary: Color(0xFF070C2B),
    secondaryContainer: Color(0xFF27347C),
    onSecondaryContainer: Color(0xFFF0F1FF),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    surface: Color(0xFF070C2B),
    onSurface: Color(0xFFF0F1FF),
    onSurfaceVariant: Color(0xFFB7BCE6),
    surfaceContainer: Color(0xFF121A4A),
    surfaceTint: Color(0x00000000),
    inverseSurface: Color(0xFF17163A),
    onInverseSurface: Color(0xFFFFFFFF),
    // У темній темі кнопки контуру не мають, панель вкладок має ледь помітний.
    outline: Color(0x00000000),
    outlineVariant: Color(0xFF2A3467),
    scrim: Color(0xB8030618),
  );

  static const _light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF1B2670),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF1B2670),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD6DAF3),
    onSecondaryContainer: Color(0xFF0C1445),
    error: Color(0xFFBA1A1A),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFEEEFF9),
    onSurface: Color(0xFF0C1445),
    onSurfaceVariant: Color(0xFF444B7A),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceTint: Color(0x00000000),
    inverseSurface: Color(0xFF17163A),
    onInverseSurface: Color(0xFFFFFFFF),
    // Темно-синє обрамлення всіх кнопок і панелей у світлій темі.
    outline: Color(0xFF1B2670),
    outlineVariant: Color(0xFF1B2670),
    scrim: Color(0x8C0C1445),
  );

  static const _textTheme = TextTheme(
    displaySmall: TextStyle(
      fontSize: 34,
      height: 41 / 34,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
    ),
    titleLarge: TextStyle(
      fontSize: 22,
      height: 28 / 22,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
    ),
    titleMedium: TextStyle(
      fontSize: 17,
      height: 22 / 17,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
    ),
    bodyLarge: TextStyle(
      fontSize: 17,
      height: 22 / 17,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
    bodyMedium: TextStyle(
      fontSize: 15,
      height: 20 / 15,
      fontWeight: FontWeight.w500,
      letterSpacing: 0,
    ),
    bodySmall: TextStyle(
      fontSize: 13,
      height: 18 / 13,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      height: 13 / 11,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
    ),
  );

  static ThemeData _build(ColorScheme colors, TargetPlatform platform) {
    // На iPhone лишається системний шрифт, на Android працює Inter.
    final fontFamily = platform == TargetPlatform.android ? _inter : null;

    return ThemeData(
      platform: platform,
      colorScheme: colors,
      scaffoldBackgroundColor: colors.surface,
      textTheme: _textTheme,
      fontFamily: fontFamily,
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        backgroundColor: colors.surfaceContainer,
        contentTextStyle: _textTheme.bodyMedium?.copyWith(
          color: colors.onSurface,
          fontFamily: fontFamily,
        ),
        shape: controlShape(colors),
      ),
    );
  }

  /// Форма кнопок і рядків: заокруглення та контур світлої теми.
  static RoundedRectangleBorder controlShape(ColorScheme colors) =>
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Corners.control),
        side: controlOutline(colors),
      );

  static BorderSide controlOutline(ColorScheme colors) =>
      BorderSide(color: colors.outline, width: Sizes.controlOutline);
}
