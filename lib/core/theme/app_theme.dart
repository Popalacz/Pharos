import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../constants/pharos_layout.dart';
import 'app_colors.dart';

abstract final class AppTheme {
  /// Height of text fields.
  static const double fieldHeight = 52;

  static ThemeData get light => _build(Brightness.light, AppPalette.light);

  static ThemeData get dark => _build(Brightness.dark, AppPalette.dark);

  static ThemeData _build(Brightness brightness, AppPalette palette) {
    final OutlineInputBorder idleBorder = _fieldBorder(palette.inputBorder, 1);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: palette.accent,
        brightness: brightness,
        surface: palette.surface,
      ).copyWith(
        primary: palette.accentText,
        onPrimary: brightness == Brightness.dark ? palette.background : AppColors.onAccent,
        error: palette.error,
        onSurface: palette.text,
        onSurfaceVariant: palette.textSecondary,
        outline: palette.inputBorder,
        outlineVariant: palette.border,
        surfaceContainerHighest: palette.fill,
      ),
      scaffoldBackgroundColor: palette.background,
      canvasColor: palette.background,
      dividerColor: palette.divider,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: palette.background,
        foregroundColor: palette.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(foregroundColor: AppColors.onAccent),
      ),
      drawerTheme: DrawerThemeData(backgroundColor: palette.background, surfaceTintColor: Colors.transparent),
      bottomSheetTheme: BottomSheetThemeData(backgroundColor: palette.surface, surfaceTintColor: Colors.transparent),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(PharosLayout.radiusLg)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.fill,
        hintStyle: TextStyle(color: palette.textMuted),
        labelStyle: TextStyle(color: palette.textSecondary),
        constraints: const BoxConstraints(minHeight: fieldHeight),
        // Vertical padding keeps single line fields at the 52 px height of the design.
        contentPadding: const EdgeInsets.symmetric(horizontal: PharosLayout.spaceMd, vertical: 15),
        border: idleBorder,
        enabledBorder: idleBorder,
        disabledBorder: _fieldBorder(palette.border, 1),
        focusedBorder: _fieldBorder(palette.accentText, 2),
        errorBorder: _fieldBorder(palette.error, 1.5),
        focusedErrorBorder: _fieldBorder(palette.error, 2),
        errorStyle: TextStyle(color: palette.error),
      ),
      cardTheme: CardThemeData(
        color: palette.surface,
        elevation: 0,
        shadowColor: palette.shadow.withValues(alpha: brightness == Brightness.dark ? 0.35 : 0.10),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(PharosLayout.radiusLg),
          side: BorderSide(color: palette.border),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: palette.fill,
        side: BorderSide(color: palette.border),
        labelStyle: TextStyle(color: palette.text),
      ),
      dividerTheme: DividerThemeData(color: palette.divider),
      listTileTheme: ListTileThemeData(iconColor: palette.textSecondary, textColor: palette.text),
      iconTheme: IconThemeData(color: palette.text),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: palette.accentText),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: palette.accent,
        contentTextStyle: const TextStyle(color: AppColors.onAccent, fontWeight: FontWeight.w600),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(PharosLayout.radiusMd)),
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: palette.text),
        bodyMedium: TextStyle(color: palette.text),
        bodySmall: TextStyle(color: palette.text),
        titleLarge: TextStyle(color: palette.text, fontWeight: FontWeight.bold),
        titleMedium: TextStyle(color: palette.text, fontWeight: FontWeight.w600),
        titleSmall: TextStyle(color: palette.text),
      ),
    );
  }

  static OutlineInputBorder _fieldBorder(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(PharosLayout.radiusMd),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
