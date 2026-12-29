import 'package:flutter/material.dart';
import 'package:pharos/core/config/legal_config.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:pharos/ui/screens/legal/legal_document_screen.dart';
import 'package:url_launcher/url_launcher.dart';

/// Information required before the order is placed: terms, privacy policy and the right of withdrawal.
class CheckoutLegalNotice extends StatelessWidget {
  const CheckoutLegalNotice({super.key});

  Future<void> _openLink(String url) async {
    final Uri? uri = Uri.tryParse(url);

    if (uri == null) return;

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final links = <String, VoidCallback>{
      l10n.legalTermsLink: () => openLegalDocument(context, LegalDocument.terms),
      l10n.legalPrivacyLink: () => openLegalDocument(context, LegalDocument.privacy),
      if (LegalConfig.withdrawalUrl.isNotEmpty) l10n.legalWithdrawalLink: () => _openLink(LegalConfig.withdrawalUrl),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.checkoutLegalNotice,
          style: TextStyle(fontSize: 12, height: 1.4, color: AppColors.textSecondary),
        ),
        Wrap(
          spacing: 12,
          children: [
            for (final link in links.entries)
              TextButton(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  minimumSize: const Size(48, 48),
                  tapTargetSize: MaterialTapTargetSize.padded,
                ),
                onPressed: link.value,
                child: Text(link.key, style: const TextStyle(fontSize: 12)),
              ),
          ],
        ),
      ],
    );
  }
}
