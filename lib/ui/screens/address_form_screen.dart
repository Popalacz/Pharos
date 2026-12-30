import 'package:pharos/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:pharos/data/models/address_model.dart';
import 'package:provider/provider.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/core/utils/form_validation.dart';
import 'package:pharos/core/utils/validation_feedback.dart';
import 'package:pharos/l10n/app_localizations.dart';

class AddressFormScreen extends StatefulWidget {
  final AddressModel? address;

  const AddressFormScreen({super.key, this.address});

  @override
  State<AddressFormScreen> createState() => _AddressFormScreenState();
}

class _AddressFormScreenState extends State<AddressFormScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;
  late TextEditingController _aliasController;
  // ... reszta controllerów
  late TextEditingController _firstnameController;
  late TextEditingController _lastnameController;
  late TextEditingController _address1Controller;
  late TextEditingController _postcodeController;
  late TextEditingController _cityController;
  late TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    final user = context.read<UserProvider>().user;
    _aliasController = TextEditingController(text: widget.address?.alias ?? 'Mój Adres');
    _firstnameController = TextEditingController(text: widget.address?.firstname ?? user?.firstname ?? '');
    _lastnameController = TextEditingController(text: widget.address?.lastname ?? user?.lastname ?? '');
    _address1Controller = TextEditingController(text: widget.address?.address1 ?? '');
    _postcodeController = TextEditingController(text: widget.address?.postcode ?? '');
    _cityController = TextEditingController(text: widget.address?.city ?? '');
    _phoneController = TextEditingController(text: widget.address?.phone ?? '');
  }

  @override
  void dispose() {
    _aliasController.dispose();
    _firstnameController.dispose();
    _lastnameController.dispose();
    _address1Controller.dispose();
    _postcodeController.dispose();
    _cityController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveForm() async {
    final missingLabels = FormValidation.collectMissingLabels({
      AppLocalizations.of(context)!.addressAliasLabel.toLowerCase(): FormValidation.requiredField(_aliasController.text, AppLocalizations.of(context)!.addressAliasLabel),
      AppLocalizations.of(context)!.firstName.toLowerCase(): FormValidation.nameField(_firstnameController.text, AppLocalizations.of(context)!.firstName),
      AppLocalizations.of(context)!.lastName.toLowerCase(): FormValidation.nameField(_lastnameController.text, AppLocalizations.of(context)!.lastName),
      AppLocalizations.of(context)!.guestStreetLabel.toLowerCase(): FormValidation.addressField(_address1Controller.text),
      AppLocalizations.of(context)!.guestPostcodeLabel.toLowerCase(): FormValidation.postcodeField(_postcodeController.text),
      AppLocalizations.of(context)!.guestCityLabel.toLowerCase(): FormValidation.cityField(_cityController.text),
      AppLocalizations.of(context)!.guestPhoneLabel.toLowerCase(): FormValidation.phoneField(_phoneController.text),
    });

    if (missingLabels.isNotEmpty) {
      showValidationSnackBar(context, FormValidation.formatMissingFields(missingLabels));
    }

    if (!_formKey.currentState!.validate() || _isSaving) {
      return;
    }

    setState(() => _isSaving = true);
    final userProvider = context.read<UserProvider>();

    final address = AddressModel(
        id: widget.address?.id ?? 0,
        alias: _aliasController.text,
        firstname: _firstnameController.text,
        lastname: _lastnameController.text,
        address1: _address1Controller.text,
        postcode: _postcodeController.text,
        city: _cityController.text,
        country: 'Polska',
        phone: _phoneController.text,
    );

    bool success;
    if (widget.address == null) {
      success = await userProvider.addAddress(address);
    } else {
      success = await userProvider.updateAddress(address);
    }

    if (mounted) {
      setState(() => _isSaving = false);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.addressSavedSuccess), backgroundColor: AppColors.successFill),
        );
        await userProvider.fetchAddresses();
        if (mounted && userProvider.addresses.isNotEmpty) {
          Navigator.pop(context, userProvider.addresses.last);
        } else {
          Navigator.pop(context);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(userProvider.addressError ?? AppLocalizations.of(context)!.addressSaveFailedFallback),
            backgroundColor: AppColors.errorFill,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.address == null ? AppLocalizations.of(context)!.newAddress : AppLocalizations.of(context)!.editAddress, style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.text),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildField(_aliasController, 'Nazwa adresu (np. Dom, Praca)', Icons.label_outline,
                validator: (value) => FormValidation.requiredField(value, AppLocalizations.of(context)!.addressAliasLabel)),
              const SizedBox(height: AppSpacing.s16),
              Row(
                children: [
                  Expanded(child: _buildField(_firstnameController, AppLocalizations.of(context)!.firstName, Icons.person_outline, validator: (value) => FormValidation.nameField(value, AppLocalizations.of(context)!.firstName))),
                  const SizedBox(width: AppSpacing.s16),
                  Expanded(child: _buildField(_lastnameController, AppLocalizations.of(context)!.lastName, Icons.person_outline, validator: (value) => FormValidation.nameField(value, AppLocalizations.of(context)!.lastName))),
                ],
              ),
              const SizedBox(height: AppSpacing.s16),
              _buildField(_address1Controller, 'Ulica i numer domu', Icons.home_outlined,
                validator: (value) => FormValidation.addressField(value)),
              const SizedBox(height: AppSpacing.s16),
              Row(
                children: [
                  // Wider than the city field, so that the postcode label fits next to the icon on a phone.
                  Expanded(flex: 11, child: _buildField(_postcodeController, AppLocalizations.of(context)!.guestPostcodeLabel, Icons.markunread_mailbox_outlined,
                    validator: (value) => FormValidation.postcodeField(value))),
                  const SizedBox(width: AppSpacing.s16),
                  Expanded(flex: 9, child: _buildField(_cityController, 'Miasto', Icons.location_city_outlined,
                    validator: (value) => FormValidation.cityField(value))),
                ],
              ),
              const SizedBox(height: AppSpacing.s16),
              _buildField(_phoneController, 'Numer telefonu', Icons.phone_android_outlined,
                keyboardType: TextInputType.phone,
                validator: (value) => FormValidation.phoneField(value)),
              const SizedBox(height: AppSpacing.s40),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isSaving 
                    ? CircularProgressIndicator(color: AppColors.onAccent)
                    : Text(AppLocalizations.of(context)!.saveAddressButton, style: TextStyle(color: AppColors.onAccent, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String label, IconData icon, {TextInputType keyboardType = TextInputType.text, String? Function(String?)? validator}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(color: AppColors.text),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: AppColors.textSecondary),
        prefixIcon: Icon(icon, color: AppColors.accentText),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.inputBorder),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.accentText, width: 2),
        ),
        errorStyle: TextStyle(color: AppColors.error),
      ),
      validator: validator ?? (value) => FormValidation.requiredField(value, label),
    );
  }
}
