import 'package:pharos/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:pharos/core/constants/pharos_layout.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:pharos/core/utils/form_validation.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:pharos/ui/screens/checkout/checkout_text_scale.dart';

/// Kontrolery i walidacja formularza gościa, bez zależności od widgetów.
class GuestFormController {
  final email = TextEditingController();
  final fullName = TextEditingController();
  final address = TextEditingController();
  final postcode = TextEditingController();
  final city = TextEditingController();
  final phone = TextEditingController();

  bool get hasEmail => email.text.isNotEmpty;

  List<String> get _nameWords => fullName.text.trim().split(RegExp(r'\s+'));

  String get firstname => _nameWords.first;

  String get lastname => _nameWords.skip(1).join(' ');

  /// Etykiety pól do poprawy, w kolejności formularza.
  List<String> missingLabels(AppLocalizations l10n) {
    return FormValidation.collectMissingLabels({
      l10n.guestEmailLabel.toLowerCase(): FormValidation.emailField(email.text),
      l10n.guestFullNameLabel.toLowerCase(): FormValidation.fullNameField(fullName.text),
      l10n.guestStreetLabel.toLowerCase(): FormValidation.addressField(address.text),
      l10n.guestPostcodeLabel.toLowerCase(): FormValidation.postcodeField(postcode.text),
      l10n.guestCityLabel.toLowerCase(): FormValidation.cityField(city.text),
      l10n.guestPhoneLabel.toLowerCase(): FormValidation.phoneField(phone.text),
    });
  }

  bool get isValid => [
        FormValidation.emailField(email.text),
        FormValidation.fullNameField(fullName.text),
        FormValidation.addressField(address.text),
        FormValidation.postcodeField(postcode.text),
        FormValidation.cityField(city.text),
        FormValidation.phoneField(phone.text),
      ].every((error) => error == null);

  // The account is offered after the purchase, so the order never creates one.
  Map<String, dynamic> toPayload() => {
        'email': email.text,
        'firstname': firstname,
        'lastname': lastname,
        'address1': address.text,
        'postcode': postcode.text,
        'city': city.text,
        'phone': phone.text,
        'create_account': false,
      };

  void dispose() {
    email.dispose();
    fullName.dispose();
    address.dispose();
    postcode.dispose();
    city.dispose();
    phone.dispose();
  }
}

/// Two fields side by side, stacked when the text is enlarged so that their labels stay readable.
class _FieldPair extends StatelessWidget {
  const _FieldPair({required this.first, required this.second, this.firstFlex = 1, this.secondFlex = 1});

  final Widget first;
  final Widget second;
  final int firstFlex;
  final int secondFlex;

  @override
  Widget build(BuildContext context) {
    if (usesLargeText(context)) {
      return Column(children: [first, const SizedBox(height: AppSpacing.s12), second]);
    }

    return Row(
      children: [
        Expanded(flex: firstFlex, child: first),
        const SizedBox(width: AppSpacing.s12),
        Expanded(flex: secondFlex, child: second),
      ],
    );
  }
}

class CheckoutGuestForm extends StatelessWidget {
  const CheckoutGuestForm({
    super.key,
    required this.formKey,
    required this.controller,
    required this.onFieldChanged,
    required this.onAddressChanged,
    this.addressSuggestions,
  });

  final GlobalKey<FormState> formKey;
  final GuestFormController controller;
  final VoidCallback onFieldChanged;
  final ValueChanged<String> onAddressChanged;
  final Widget? addressSuggestions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Form(
      key: formKey,
      child: AutofillGroup(
        child: Container(
          key: const ValueKey('guest_form'),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(PharosLayout.radiusLg),
            border: Border.all(color: AppColors.text.withOpacity(0.05)),
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(l10n.requiredFieldsLegend, style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
              ),
              const SizedBox(height: AppSpacing.s12),
              _GuestField(
                controller: controller.email,
                label: l10n.guestEmailLabel,
                icon: Icons.alternate_email_rounded,
                autofillHints: const [AutofillHints.email],
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                validator: FormValidation.emailField,
                onChanged: (_) => onFieldChanged(),
              ),
              const SizedBox(height: AppSpacing.s12),
              _GuestField(
                controller: controller.fullName,
                label: l10n.guestFullNameLabel,
                icon: Icons.person_outline_rounded,
                autofillHints: const [AutofillHints.name],
                textCapitalization: TextCapitalization.words,
                validator: FormValidation.fullNameField,
                onChanged: (_) => onFieldChanged(),
              ),
              const SizedBox(height: AppSpacing.s12),
              _GuestField(
                controller: controller.address,
                label: l10n.guestStreetLabel,
                icon: Icons.home_work_outlined,
                autofillHints: const [AutofillHints.streetAddressLine1],
                textCapitalization: TextCapitalization.words,
                validator: FormValidation.addressField,
                onChanged: (value) {
                  onAddressChanged(value);
                  onFieldChanged();
                },
              ),
              ?addressSuggestions,
              const SizedBox(height: AppSpacing.s12),
              _FieldPair(
                firstFlex: 3,
                secondFlex: 2,
                first: _GuestField(
                  controller: controller.postcode,
                  label: l10n.guestPostcodeLabel,
                  icon: Icons.map_outlined,
                  autofillHints: const [AutofillHints.postalCode],
                  keyboardType: TextInputType.number,
                  validator: FormValidation.postcodeField,
                  onChanged: (_) => onFieldChanged(),
                ),
                second: _GuestField(
                  controller: controller.city,
                  label: l10n.guestCityLabel,
                  autofillHints: const [AutofillHints.addressCity],
                  textCapitalization: TextCapitalization.words,
                  validator: FormValidation.cityField,
                  onChanged: (_) => onFieldChanged(),
                ),
              ),
              const SizedBox(height: AppSpacing.s12),
              _GuestField(
                controller: controller.phone,
                label: l10n.guestPhoneLabel,
                icon: Icons.phone_android_rounded,
                autofillHints: const [AutofillHints.telephoneNumber],
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                validator: FormValidation.phoneField,
                onChanged: (_) => onFieldChanged(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A required field that is checked when the user leaves it, not while they are still typing; once an
/// error is shown, it disappears as soon as the value is corrected (Baymard Institute, inline validation).
class _GuestField extends StatefulWidget {
  const _GuestField({
    required this.controller,
    required this.label,
    this.icon,
    required this.autofillHints,
    required this.validator,
    required this.onChanged,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.textCapitalization = TextCapitalization.none,
    this.autocorrect = true,
  });

  final TextEditingController controller;
  final String label;
  /// Left out in narrow fields, where it would cut the label off.
  final IconData? icon;
  final Iterable<String> autofillHints;
  final String? Function(String?) validator;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final TextCapitalization textCapitalization;
  final bool autocorrect;

  @override
  State<_GuestField> createState() => _GuestFieldState();
}

class _GuestFieldState extends State<_GuestField> {
  final _fieldKey = GlobalKey<FormFieldState<String>>();
  final _focusNode = FocusNode();
  late String _textOnFocus = widget.controller.text;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_validateOnLeave);
    widget.controller.addListener(_scheduleErrorCheck);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_scheduleErrorCheck);
    _focusNode.dispose();
    super.dispose();
  }

  void _validateOnLeave() {
    if (_focusNode.hasFocus) {
      _textOnFocus = widget.controller.text;

      return;
    }

    // Passing through an untouched field is not a mistake yet.
    if (widget.controller.text != _textOnFocus) {
      _fieldKey.currentState?.validate();
    }
  }

  /// Clears a corrected error, also when the value comes from an address suggestion. The check waits for the
  /// next frame, because the form field takes the new value only after this listener has run.
  void _scheduleErrorCheck() {
    if (!(_fieldKey.currentState?.hasError ?? false)) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _fieldKey.currentState?.validate();
      }
    });
  }

  OutlineInputBorder _border(Color color, [double width = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(PharosLayout.radiusMd),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: _fieldKey,
      focusNode: _focusNode,
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      textCapitalization: widget.textCapitalization,
      autocorrect: widget.autocorrect,
      enableSuggestions: widget.autocorrect,
      autofillHints: widget.autofillHints,
      validator: widget.validator,
      style: TextStyle(color: AppColors.text, fontSize: 14),
      cursorColor: AppColors.accentText,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        labelText: '${widget.label} *',
        labelStyle: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        floatingLabelStyle: TextStyle(color: AppColors.accentText, fontSize: 12),
        prefixIcon: widget.icon == null ? null : Icon(widget.icon, size: 18, color: AppColors.accentText.withOpacity(0.7)),
        filled: true,
        fillColor: AppColors.fill,
        constraints: const BoxConstraints(minHeight: AppTheme.fieldHeight),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: _border(AppColors.inputBorder),
        enabledBorder: _border(AppColors.inputBorder),
        focusedBorder: _border(AppColors.accentText, 2),
        errorBorder: _border(AppColors.error, 1.5),
        focusedErrorBorder: _border(AppColors.error, 2),
        errorMaxLines: 3,
        errorStyle: TextStyle(color: AppColors.error, fontSize: 12),
      ),
    );
  }
}
