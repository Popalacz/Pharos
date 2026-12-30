import 'package:pharos/ui/screens/legal/legal_document_screen.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:provider/provider.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/core/utils/form_validation.dart';
import 'package:pharos/core/utils/validation_feedback.dart';
import 'package:pharos/ui/widgets/pharos_button.dart';
import 'package:pharos/l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _loginFormKey = GlobalKey<FormState>();
  final _registerFormKey = GlobalKey<FormState>();
  
  // Presentation builds prefill a test account: --dart-define=PHAROS_TEST_EMAIL=... --dart-define=PHAROS_TEST_PASSWORD=...
  // Both default to empty, so regular builds ship without any credentials.
  static const String _testEmail = String.fromEnvironment('PHAROS_TEST_EMAIL');
  static const String _testPassword = String.fromEnvironment('PHAROS_TEST_PASSWORD');

  final _loginEmailController = TextEditingController(text: _testEmail);
  final _loginPasswordController = TextEditingController(text: _testPassword);

  final _regEmailController = TextEditingController();
  final _regPasswordController = TextEditingController();
  final _regFirstnameController = TextEditingController();
  final _regLastnameController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _regEmailController.dispose();
    _regPasswordController.dispose();
    _regFirstnameController.dispose();
    _regLastnameController.dispose();
    super.dispose();
  }

  String? _emailValidator(String? value) => FormValidation.emailField(value);

  String? _passwordValidator(String? value) => FormValidation.passwordField(value);

  String? _firstnameValidator(String? value) => FormValidation.nameField(value, AppLocalizations.of(context)!.firstName);

  String? _lastnameValidator(String? value) => FormValidation.nameField(value, AppLocalizations.of(context)!.lastName);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(AppLocalizations.of(context)!.loginTitle, style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2, color: AppColors.text)),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.accentText,
          indicatorWeight: 3,
          labelColor: AppColors.accentText,
          unselectedLabelColor: AppColors.textMuted,
          tabs: const [
            Tab(text: 'LOGOWANIE'),
            Tab(text: 'REJESTRACJA'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildLoginForm(),
          _buildRegisterForm(),
        ],
      ),
    );
  }

  Widget _buildLoginForm() {
    final userProvider = context.watch<UserProvider>();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _loginFormKey,
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildTextField(
              controller: _loginEmailController,
              label: AppLocalizations.of(context)!.email,
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: _emailValidator,
            ),
            const SizedBox(height: AppSpacing.s16),
            _buildTextField(
              controller: _loginPasswordController,
              label: AppLocalizations.of(context)!.password,
              icon: Icons.lock_outline,
              obscureText: _obscurePassword,
              validator: _passwordValidator,
              suffixIcon: IconButton(
                tooltip: _obscurePassword ? AppLocalizations.of(context)!.a11yShowPassword : AppLocalizations.of(context)!.a11yHidePassword,
                icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility, color: AppColors.textMuted),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            const SizedBox(height: AppSpacing.s32),
            PharosButton(
              label: AppLocalizations.of(context)!.loginButton,
              isLoading: userProvider.isLoading,
              onPressed: _handleLogin,
            ),
            const SizedBox(height: AppSpacing.s32),
            Row(
              children: [
                Expanded(child: Divider(color: AppColors.divider)),
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text(AppLocalizations.of(context)!.orSeparator, style: TextStyle(color: AppColors.textMuted, fontWeight: FontWeight.bold))),
                Expanded(child: Divider(color: AppColors.divider)),
              ],
            ),
            const SizedBox(height: AppSpacing.s32),
            _buildGoogleButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildRegisterForm() {
    final userProvider = context.watch<UserProvider>();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _registerFormKey,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: _buildTextField(controller: _regFirstnameController, label: AppLocalizations.of(context)!.firstName, icon: Icons.person_outline, validator: _firstnameValidator)),
                const SizedBox(width: AppSpacing.s16),
                Expanded(child: _buildTextField(controller: _regLastnameController, label: AppLocalizations.of(context)!.lastName, icon: Icons.person_outline, validator: _lastnameValidator)),
              ],
            ),
            const SizedBox(height: AppSpacing.s16),
            _buildTextField(
              controller: _regEmailController, 
              label: AppLocalizations.of(context)!.email, 
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: _emailValidator,
            ),
            const SizedBox(height: AppSpacing.s16),
            _buildTextField(
              controller: _regPasswordController, 
              label: AppLocalizations.of(context)!.password, 
              helperText: AppLocalizations.of(context)!.passwordHint(FormValidation.passwordMinLength),
              icon: Icons.lock_outline,
              obscureText: _obscurePassword,
              validator: _passwordValidator,
            ),
            const SizedBox(height: AppSpacing.s32),
            PharosButton(
              label: AppLocalizations.of(context)!.registerButton,
              isLoading: userProvider.isLoading,
              onPressed: _handleRegister,
            ),
            const SizedBox(height: AppSpacing.s8),
            TextButton(
              onPressed: () => openLegalDocument(context, LegalDocument.privacy),
              child: Text(AppLocalizations.of(context)!.legalPrivacyLink),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    String? helperText,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      style: TextStyle(color: AppColors.text),
      decoration: InputDecoration(
        labelText: label,
        helperText: helperText,
        labelStyle: TextStyle(color: AppColors.textMuted),
        prefixIcon: Icon(icon, color: AppColors.accentText),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: AppColors.fill,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.accentText),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.error, width: 2),
        ),
      ),
    );
  }

  Widget _buildGoogleButton() {
    final userProvider = context.watch<UserProvider>();
    
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: userProvider.isLoading ? null : _handleGoogleSignIn,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: AppColors.text.withOpacity(0.05),
        ),
        child: userProvider.isLoading 
          ? SizedBox(width: AppSpacing.s24, height: 24, child: CircularProgressIndicator(color: AppColors.accentText, strokeWidth: 2))
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  'https://authjs.dev/img/providers/google.svg',
                  height: 24,
                  width: 24,
                  errorBuilder: (context, error, stackTrace) => Icon(Icons.login, color: AppColors.text),
                ),
                const SizedBox(width: AppSpacing.s12),
                Text(
                  AppLocalizations.of(context)!.continueWithGoogle, 
                  style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold, letterSpacing: 1)
                ),
              ],
            ),
      ),
    );
  }

  void _handleGoogleSignIn() async {
    final userProvider = context.read<UserProvider>();
    await userProvider.signInWithGoogle();
    
    if (mounted) {
      if (userProvider.isLoggedIn) {
        Navigator.pop(context);
      } else if (userProvider.authError != null || userProvider.googleLoginIssue != null) {
        final l10n = AppLocalizations.of(context)!;
        final message = userProvider.authError ??
            switch (userProvider.googleLoginIssue!) {
              GoogleLoginIssue.interrupted => l10n.googleLoginInterrupted,
              GoogleLoginIssue.unexpected => l10n.googleLoginUnexpected,
            };
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: AppColors.errorFill,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _handleLogin() async {
    final missingLabels = FormValidation.collectMissingLabels({
      AppLocalizations.of(context)!.guestEmailLabel.toLowerCase(): FormValidation.emailField(_loginEmailController.text),
      AppLocalizations.of(context)!.password.toLowerCase(): FormValidation.passwordField(_loginPasswordController.text),
    });

    if (missingLabels.isNotEmpty) {
      showValidationSnackBar(context, FormValidation.formatMissingFields(missingLabels));
    }

    if (!_loginFormKey.currentState!.validate()) {
      return;
    }

    final userProvider = context.read<UserProvider>();
    final success = await userProvider.login(
      _loginEmailController.text.trim(),
      _loginPasswordController.text,
    );

    if (success && mounted) {
      Navigator.pop(context);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(userProvider.authError ?? AppLocalizations.of(context)!.loginFailedFallback),
          backgroundColor: AppColors.errorFill,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _handleRegister() async {
    final missingLabels = FormValidation.collectMissingLabels({
      AppLocalizations.of(context)!.firstName.toLowerCase(): FormValidation.nameField(_regFirstnameController.text, AppLocalizations.of(context)!.firstName),
      AppLocalizations.of(context)!.lastName.toLowerCase(): FormValidation.nameField(_regLastnameController.text, AppLocalizations.of(context)!.lastName),
      AppLocalizations.of(context)!.guestEmailLabel.toLowerCase(): FormValidation.emailField(_regEmailController.text),
      AppLocalizations.of(context)!.password.toLowerCase(): FormValidation.passwordField(_regPasswordController.text),
    });

    if (missingLabels.isNotEmpty) {
      showValidationSnackBar(context, FormValidation.formatMissingFields(missingLabels));
    }

    if (!_registerFormKey.currentState!.validate()) {
      return;
    }

    final userProvider = context.read<UserProvider>();
    final success = await userProvider.register(
      email: _regEmailController.text.trim(),
      password: _regPasswordController.text,
      firstname: _regFirstnameController.text.trim(),
      lastname: _regLastnameController.text.trim(),
    );

    if (success && mounted) {
      Navigator.pop(context);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(userProvider.authError ?? AppLocalizations.of(context)!.registerFailedFallback),
          backgroundColor: AppColors.errorFill,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
