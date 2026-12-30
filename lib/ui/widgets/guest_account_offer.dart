import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pharos/core/constants/pharos_layout.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/core/services/analytics_service.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:pharos/core/utils/form_validation.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:pharos/ui/screens/order_confirmation_screen.dart';
import 'package:pharos/ui/widgets/pharos_button.dart';

/// Account offer shown after a guest purchase, with its benefits and a password as the only field.
class GuestAccountOffer extends StatefulWidget {
  const GuestAccountOffer({super.key, required this.account, required this.orderReference});

  final GuestAccountData account;
  final String orderReference;

  @override
  State<GuestAccountOffer> createState() => _GuestAccountOfferState();
}

class _GuestAccountOfferState extends State<GuestAccountOffer> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  bool _isCreating = false;
  bool _isCreated = false;
  String? _errorMessage;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _createAccount() async {
    if (_isCreating || !_formKey.currentState!.validate()) {
      return;
    }

    final userProvider = context.read<UserProvider>();
    setState(() {
      _isCreating = true;
      _errorMessage = null;
    });
    final bool isCreated = await userProvider.register(
      email: widget.account.email,
      password: _password.text,
      firstname: widget.account.firstname,
      lastname: widget.account.lastname,
      claim: widget.account.claim,
    );

    if (isCreated) {
      AnalyticsService().logAccountCreatedAfterPurchase(widget.orderReference);
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _isCreating = false;
      _isCreated = isCreated;
      _errorMessage = isCreated ? null : userProvider.authError;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_isCreated) {
      return Semantics(
        liveRegion: true,
        child: Text(
          context.read<UserProvider>().isGuestOrderLinked ? l10n.accountCreatedWithOrderMessage : l10n.accountCreatedMessage,
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.text),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(PharosLayout.radiusLg)),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.accountOfferTitle, style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: AppSpacing.s8),
            Text(widget.account.claim == null ? l10n.accountOfferBenefits : l10n.accountOfferBenefitsWithOrder,style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            const SizedBox(height: AppSpacing.s12),
            TextFormField(
              controller: _password,
              obscureText: true,
              autofillHints: const [AutofillHints.newPassword],
              style: TextStyle(color: AppColors.text),
              validator: FormValidation.passwordField,
              onFieldSubmitted: (_) => _createAccount(),
              decoration: InputDecoration(
                labelText: '${l10n.password} *',
                helperText: l10n.passwordHint(FormValidation.passwordMinLength),
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: AppSpacing.s8),
              Semantics(
                liveRegion: true,
                child: Text(_errorMessage!, style: TextStyle(color: AppColors.error, fontSize: 12)),
              ),
            ],
            const SizedBox(height: AppSpacing.s12),
            PharosButton(
              label: l10n.accountOfferButton,
              style: PharosButtonStyle.outline,
              isLoading: _isCreating,
              onPressed: _isCreating ? null : _createAccount,
            ),
          ],
        ),
      ),
    );
  }
}
