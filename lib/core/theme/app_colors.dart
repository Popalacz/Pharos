import 'package:flutter/material.dart';

/// One complete set of colours for a single brightness.
class AppPalette {
  const AppPalette({
    required this.text,
    required this.background,
    required this.surface,
    required this.fill,
    required this.accent,
    required this.accentText,
    required this.textSecondary,
    required this.textMuted,
    required this.textDisabled,
    required this.border,
    required this.inputBorder,
    required this.divider,
    required this.success,
    required this.successFill,
    required this.inProgress,
    required this.warning,
    required this.error,
    required this.errorFill,
    required this.info,
    required this.shadow,
  });

  final Color text;
  final Color background;
  final Color surface;

  /// Fill of inputs and chips.
  final Color fill;
  final Color accent;
  final Color accentText;
  final Color textSecondary;
  final Color textMuted;
  final Color textDisabled;
  final Color border;
  final Color inputBorder;
  final Color divider;
  final Color success;
  final Color successFill;
  final Color inProgress;
  final Color warning;
  final Color error;
  final Color errorFill;
  final Color info;
  final Color shadow;

  static const AppPalette light = AppPalette(
    text: Color(0xFF231E19),
    background: Color(0xFFFBF8F3),
    surface: Color(0xFFFFFFFF),
    fill: Color(0xFFF1EAE0),
    accent: Color(0xFF80410E),
    accentText: Color(0xFF80410E),
    textSecondary: Color(0xFF6B6258),
    textMuted: Color(0xFF7A6F64),
    textDisabled: Color(0xFFB3A99D),
    border: Color(0xFFE8E0D4),
    inputBorder: Color(0xFF8C8174),
    divider: Color(0xFFEFE8DD),
    success: Color(0xFF2E7D32),
    successFill: Color(0xFF2E7D32),
    inProgress: Color(0xFFB45309),
    warning: Color(0xFF9A6700),
    error: Color(0xFFC62828),
    errorFill: Color(0xFFC62828),
    info: Color(0xFF1565C0),
    shadow: Color(0xFF3C2814),
  );

  static const AppPalette dark = AppPalette(
    text: Color(0xFFF5F0E8),
    background: Color(0xFF1B1B1B),
    surface: Color(0xFF26282A),
    fill: Color(0xFF34302C),
    accent: Color(0xFF80410E),
    accentText: Color(0xFFF0B07A),
    textSecondary: Color(0xFFB8AEA2),
    textMuted: Color(0xFF9E9E9E),
    textDisabled: Color(0xFF6E675F),
    border: Color(0xFF3A3633),
    inputBorder: Color(0xFF8C8174),
    divider: Color(0xFF2F2C29),
    success: Color(0xFF66BB6A),
    successFill: Color(0xFF2E7D32),
    inProgress: Color(0xFFFFA94D),
    warning: Color(0xFFFFC107),
    error: Color(0xFFFF6B6B),
    errorFill: Color(0xFFC62828),
    info: Color(0xFF64B5F6),
    shadow: Color(0xFF000000),
  );
}

/// Pharos store palette. Getters read the active palette, so existing screens
/// follow the theme without changes. The palette is switched in [PharosApp]
/// (see `ThemeRebuilder`) which then rebuilds the whole widget tree.
abstract final class AppColors {
  static AppPalette _palette = AppPalette.dark;

  static AppPalette get palette => _palette;

  static bool get isDark => identical(_palette, AppPalette.dark);

  /// Returns true when the active palette changed.
  static bool apply(Brightness brightness) {
    final AppPalette next = brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
    if (identical(next, _palette)) {
      return false;
    }

    _palette = next;
    return true;
  }

  static Color get text => _palette.text;
  static Color get background => _palette.background;
  static Color get surface => _palette.surface;

  /// Fill of inputs and chips.
  static Color get fill => _palette.fill;
  static Color get accent => _palette.accent;

  /// Accent for text and icons (>= 4.5:1 on background and surface). `accent` stays a fill colour.
  static Color get accentText => _palette.accentText;

  /// Text and icons on top of an `accent` or `errorFill` fill (white in both themes).
  static const Color onAccent = Color(0xFFFFFFFF);

  /// Fills behind white text for badges (same in both themes).
  static const Color infoFill = Color(0xFF1565C0);
  static const Color inProgressFill = Color(0xFFB45309);

  /// Pure black for scrims over photos. Not theme dependent.
  static const Color black = Color(0xFF000000);

  static Color get textSecondary => _palette.textSecondary;
  static Color get textMuted => _palette.textMuted;
  static Color get textDisabled => _palette.textDisabled;

  static Color get border => _palette.border;

  /// Border of text fields (>= 3:1 on background).
  static Color get inputBorder => _palette.inputBorder;
  static Color get divider => _palette.divider;

  /// Soft shadow colour for cards.
  static Color get shadow => _palette.shadow;

  /// Opacity of [shadow] for card and sheet shadows (soft in light, deeper in dark).
  static double get shadowOpacity => isDark ? 0.35 : 0.10;

  static Color get success => _palette.success;

  /// Fill behind white text (snack bars, buttons). Use `success` for text and icons.
  static Color get successFill => _palette.successFill;

  /// Order in progress.
  static Color get inProgress => _palette.inProgress;
  static Color get error => _palette.error;

  /// Fill for destructive buttons (white text >= 4.5:1). Use `error` for text, icons and borders.
  static Color get errorFill => _palette.errorFill;
  static Color get warning => _palette.warning;
  static Color get info => _palette.info;
}
