import 'package:flutter/material.dart';
import 'package:pharos/ui/widgets/animated_illustration.dart';
import '../../core/constants/pharos_layout.dart';
import '../../core/theme/app_colors.dart';
import 'pharos_button.dart';
import 'package:pharos/l10n/app_localizations.dart';

class CatalogEmptyState extends StatelessWidget {
  const CatalogEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PharosLayout.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedIllustration(icon: Icons.inventory_2_outlined, color: AppColors.accentText, size: 110),
            const SizedBox(height: PharosLayout.spaceMd),
            Text(
              AppLocalizations.of(context)!.noProductsTitle,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.text,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                  ),
            ),
            const SizedBox(height: PharosLayout.spaceSm),
            Text(
              'W tej kategorii nie ma obecnie żadnych dostępnych produktów. Zapraszamy wkrótce!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class CatalogNoSearchResults extends StatelessWidget {
  const CatalogNoSearchResults({
    super.key,
    required this.query,
    required this.onClearQuery,
  });

  final String query;
  final VoidCallback onClearQuery;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PharosLayout.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.manage_search_rounded,
              size: 64,
              color: AppColors.textMuted,
            ),
            const SizedBox(height: PharosLayout.spaceMd),
            Text(
              AppLocalizations.of(context)!.noResults,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.text,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: PharosLayout.spaceXs),
            Text(
              'Dla zapytania „$query” nie znaleziono produktów.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.35,
                  ),
            ),
            const SizedBox(height: PharosLayout.spaceMd),
            PharosButton(
              style: PharosButtonStyle.outline,
              label: AppLocalizations.of(context)!.clearSearch,
              onPressed: onClearQuery,
            ),
          ],
        ),
      ),
    );
  }
}
