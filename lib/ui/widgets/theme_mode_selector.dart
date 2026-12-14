import 'package:flutter/material.dart';
import 'package:pharos/core/constants/pharos_layout.dart';
import 'package:pharos/core/providers/theme_provider.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

/// "Appearance" setting: follow the system, always light or always dark.
class ThemeModeSelector extends StatelessWidget {
  const ThemeModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ThemeProvider themeProvider = context.watch<ThemeProvider>();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(PharosLayout.radiusLg),
        border: Border.all(color: AppColors.border),
        boxShadow: [BoxShadow(color: AppColors.shadow.withOpacity(AppColors.shadowOpacity * 0.6), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.brightness_6_outlined, color: AppColors.accentText),
              const SizedBox(width: 12),
              Text(l10n.appearanceTitle, style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.text)),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<ThemeMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment<ThemeMode>(value: ThemeMode.system, label: Text(l10n.appearanceSystem)),
                ButtonSegment<ThemeMode>(value: ThemeMode.light, label: Text(l10n.appearanceLight)),
                ButtonSegment<ThemeMode>(value: ThemeMode.dark, label: Text(l10n.appearanceDark)),
              ],
              selected: <ThemeMode>{themeProvider.themeMode},
              onSelectionChanged: (Set<ThemeMode> selection) => themeProvider.setThemeMode(selection.first),
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith(
                  (Set<WidgetState> states) => states.contains(WidgetState.selected) ? AppColors.accent : AppColors.fill,
                ),
                foregroundColor: WidgetStateProperty.resolveWith(
                  (Set<WidgetState> states) => states.contains(WidgetState.selected) ? AppColors.onAccent : AppColors.text,
                ),
                side: WidgetStatePropertyAll(BorderSide(color: AppColors.border)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
