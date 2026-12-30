import 'package:flutter/material.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:flutter/services.dart';
import 'package:pharos/ui/widgets/animated_illustration.dart';
import 'package:provider/provider.dart';
import 'package:pharos/main.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/core/constants/pharos_layout.dart';
import 'package:pharos/core/services/analytics_service.dart';
import 'package:pharos/core/providers/localization_provider.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:pharos/data/models/checkout_models.dart';
import 'package:pharos/ui/widgets/guest_account_offer.dart';

/// What a guest already typed, so that creating an account needs only a password.
class GuestAccountData {
  const GuestAccountData({required this.email, required this.firstname, required this.lastname, this.claim});

  final String email;
  final String firstname;
  final String lastname;
  final GuestOrderClaim? claim;
}

class OrderConfirmationScreen extends StatefulWidget {
  final String orderReference;
  final double totalAmount;

  /// Name of the chosen payment method. No payment is taken in the app, so the order is never shown as paid.
  final String paymentMethodName;

  /// Set only after a guest purchase.
  final GuestAccountData? guestAccount;

  const OrderConfirmationScreen({
    super.key,
    this.guestAccount,
    required this.orderReference,
    required this.totalAmount,
    required this.paymentMethodName,
  });

  @override
  State<OrderConfirmationScreen> createState() => _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    HapticFeedback.heavyImpact();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currency = context.read<LocalizationProvider>().currentCurrency?.isoCode ?? 'PLN';
      AnalyticsService().logPurchase(widget.orderReference, widget.totalAmount, currency: currency);
    });
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.watch<LocalizationProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background Gradient for depth
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.5,
                  colors: [
                    AppColors.success.withOpacity(0.1),
                    AppColors.background,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.s32),
                  
                  // Success Animation with Glow
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.success.withOpacity(0.2),
                              blurRadius: 60,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                      ),
                      AnimatedIllustration(icon: Icons.check_rounded, color: AppColors.success, size: 160, repeat: false),
                    ],
                  ),
                  
                  const SizedBox(height: AppSpacing.s40),
                  
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        Text(
                          AppLocalizations.of(context)!.orderSuccessTitle,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 4,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s8),
                        Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s24),
                        Text(
                          AppLocalizations.of(context)!.orderPlacedMessage(widget.orderReference),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s8),
                        Text(
                          AppLocalizations.of(context)!.orderConfirmationEmailSent,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.s48),

                  // Order Card
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(PharosLayout.radiusLg),
                        border: Border.all(color: AppColors.text.withOpacity(0.05)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppLocalizations.of(context)!.orderValue, 
                                style: TextStyle(
                                  color: AppColors.textMuted, 
                                  fontWeight: FontWeight.w800, 
                                  fontSize: 12, 
                                  letterSpacing: 1.2
                                )
                              ),
                              Icon(Icons.receipt_long_rounded, size: 16, color: AppColors.border),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.s8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                loc.formatPrice(widget.totalAmount),
                                style: TextStyle(
                                  color: AppColors.accentText, 
                                  fontWeight: FontWeight.w900, 
                                  fontSize: 32,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              Flexible(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 12, bottom: 6),
                                  child: Text(
                                    widget.paymentMethodName,
                                    textAlign: TextAlign.end,
                                    style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold, fontSize: 12),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  if (widget.guestAccount != null) ...[
                    const SizedBox(height: AppSpacing.s24),
                    GuestAccountOffer(account: widget.guestAccount!, orderReference: widget.orderReference),
                  ],
                  const SizedBox(height: AppSpacing.s32),

                  // Action Button
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => const MainNavigation()),
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: AppColors.onAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(PharosLayout.radiusMd),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.continueShopping, 
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
