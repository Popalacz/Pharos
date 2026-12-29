import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pharos/core/config/legal_config.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

enum LegalDocument { privacy, terms }

/// Opens the store page of the document; falls back to the built-in screen when there is none or it cannot be opened.
Future<void> openLegalDocument(BuildContext context, LegalDocument document) async {
  final String url = document == LegalDocument.privacy ? LegalConfig.privacyUrl : LegalConfig.termsUrl;
  final Uri? uri = url.isEmpty ? null : Uri.tryParse(url);

  if (uri != null && await _openExternally(uri)) {
    return;
  }

  if (!context.mounted) {
    return;
  }

  await Navigator.push(context, MaterialPageRoute(builder: (_) => LegalDocumentScreen(document: document)));
}

Future<bool> _openExternally(Uri uri) async {
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on PlatformException {
    return false;
  }
}

/// Privacy information (GDPR art. 13) or store terms, both as templates for the seller.
class LegalDocumentScreen extends StatelessWidget {
  const LegalDocumentScreen({super.key, required this.document});

  final LegalDocument document;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isPrivacy = document == LegalDocument.privacy;
    final sections = isPrivacy ? _privacySections(l10n) : _termsSections(l10n);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(isPrivacy ? l10n.legalPrivacyLink : l10n.legalTermsLink)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.s24),
        children: [
          Text(l10n.legalTemplateNotice, style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
          for (final (title, body) in sections) _LegalSection(title: title, body: body),
        ],
      ),
    );
  }

  String _controller(AppLocalizations l10n) {
    final String details = LegalConfig.controllerDetails;

    return details.isEmpty ? l10n.legalControllerMissing : details;
  }

  List<(String, String)> _privacySections(AppLocalizations l10n) => [
        (l10n.privacyControllerTitle, _controller(l10n)),
        (l10n.privacyDataTitle, l10n.privacyDataBody),
        (l10n.privacyPurposeTitle, l10n.privacyPurposeBody),
        (l10n.privacyRecipientsTitle, l10n.privacyRecipientsBody),
        (l10n.privacyRetentionTitle, l10n.privacyRetentionBody),
        (l10n.privacyRightsTitle, l10n.privacyRightsBody),
      ];

  List<(String, String)> _termsSections(AppLocalizations l10n) => [
        (l10n.termsSellerTitle, _controller(l10n)),
        (l10n.termsOrderTitle, l10n.termsOrderBody),
        (l10n.termsDeliveryTitle, l10n.termsDeliveryBody),
        (l10n.legalWithdrawalLink, l10n.termsWithdrawalBody),
        (l10n.termsComplaintTitle, l10n.termsComplaintBody),
      ];
}

class _LegalSection extends StatelessWidget {
  const _LegalSection({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.text)),
          ),
          const SizedBox(height: AppSpacing.s8),
          Text(body, style: TextStyle(fontSize: 14, height: 1.5, color: AppColors.text)),
        ],
      ),
    );
  }
}
