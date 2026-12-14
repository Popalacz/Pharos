import 'package:pharos/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pharos/core/navigation/main_tab_controller.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:provider/provider.dart';
import 'package:pharos/core/providers/cart_provider.dart';
import 'package:pharos/core/providers/settings_provider.dart';
import 'package:pharos/core/providers/localization_provider.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/core/services/analytics_service.dart';
import 'package:pharos/data/models/cart_model.dart';
import 'package:pharos/ui/screens/checkout_screen.dart';
import 'package:pharos/ui/screens/login_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:pharos/ui/screens/checkout/checkout_error_texts.dart';
import 'package:pharos/ui/widgets/animated_illustration.dart';
import 'package:pharos/ui/widgets/pharos_button.dart';

/// Lifts floating snackbars above the checkout button so they never cover it.
const EdgeInsets _snackBarMarginAboveCheckoutButton = EdgeInsets.fromLTRB(16, 0, 16, 96);

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final AnalyticsService _analytics = AnalyticsService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cart = context.read<CartProvider>();
      if (cart.items.isNotEmpty) _analytics.logViewCart(cart.totalAmount, cart.itemCount);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cart = context.watch<CartProvider>();
    final items = cart.items.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.yourCart, style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          if (cart.isSyncing)
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: SizedBox(
                width: 20, height: 20, 
                child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.accentText)
              ),
            )
        ],
      ),
      body: items.isEmpty 
        ? _buildEmptyCart(context)
        : Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _CartItemTile(item: item);
                  },
                ),
              ),
              _buildSummary(context, cart),
            ],
          ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedIllustration(icon: Icons.shopping_basket_outlined, color: AppColors.accentText, size: 140),
            const SizedBox(height: AppSpacing.s24),
            Text(l10n.cartEmpty, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: AppSpacing.s12),
            Text(
              l10n.cartEmptyMessage,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted),
            ),
            const SizedBox(height: AppSpacing.s32),
            PharosButton(
              label: l10n.startShopping,
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
                MainTabController.goTo(MainTabController.homeTab);
              },
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSummary(BuildContext context, CartProvider cart) {
    final settings = context.watch<SettingsProvider>().settings;
    final loc = context.watch<LocalizationProvider>();
    final l10n = AppLocalizations.of(context)!;

    final double? threshold = settings.freeShippingThreshold;
    final double current = cart.subtotalAmount;
    final double progress = threshold != null && threshold > 0 ? (current / threshold).clamp(0.0, 1.0) : 0.0;
    final double remaining = threshold != null ? threshold - current : 0.0;
    final bool showFreeShipping = settings.hasFreeShippingProgress;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        boxShadow: [BoxShadow(color: AppColors.shadow.withOpacity(AppColors.shadowOpacity), blurRadius: 20, offset: const Offset(0, -10))],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _VoucherInput(),
            const SizedBox(height: AppSpacing.s16),
            if (showFreeShipping) ...[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.local_shipping_outlined,
                          color: progress >= 1.0 ? AppColors.success : AppColors.accentText, size: 20),
                      const SizedBox(width: AppSpacing.s8),
                      Expanded(
                        child: Text(
                          progress >= 1.0
                              ? l10n.freeShippingUnlocked
                              : l10n.freeShippingMissing(loc.formatPrice(remaining)),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: progress >= 1.0 ? AppColors.success : AppColors.text,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: AppColors.text.withOpacity(0.05),
                      valueColor: AlwaysStoppedAnimation<Color>(
                          progress >= 1.0 ? AppColors.success : AppColors.accentText),
                      minHeight: 8,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s24),
            ],
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.subtotal, style: TextStyle(color: AppColors.textMuted)),
                Text(loc.formatPrice(cart.subtotalAmount), style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.shipping, style: TextStyle(color: AppColors.textMuted)),
                Text(
                  (showFreeShipping && cart.subtotalAmount >= threshold!) || cart.shippingAmount == 0
                      ? 'GRATIS'
                      : loc.formatPrice(cart.shippingAmount),
                  style: TextStyle(
                    color: (showFreeShipping && cart.subtotalAmount >= threshold!) || cart.shippingAmount == 0
                        ? AppColors.success
                        : AppColors.textMuted,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.total.toUpperCase(), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(loc.formatPrice(cart.totalAmount),
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.accentText)),
              ],
            ),
            const SizedBox(height: AppSpacing.s24),
            PharosButton(
              label: l10n.checkoutButton,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CheckoutScreen()),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  final CartItemModel item;
  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();
    final String itemDescription =
        '${item.product.name}, ${localization.formatPrice(item.product.price)}, ${item.quantity} szt.';

    return Semantics(
      container: true,
      label: itemDescription,
      child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.text.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: item.product.imageUrl.isEmpty
                ? Container(width: 80, height: 80, color: AppColors.text.withOpacity(0.05))
                : CachedNetworkImage(
              imageUrl: item.product.imageUrl,
              width: 80, height: 80, fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: AppSpacing.s16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.product.name, style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.text), maxLines: 1),
                const SizedBox(height: AppSpacing.s4),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    Text(
                      context.watch<LocalizationProvider>().formatPrice(item.product.price), 
                      style: TextStyle(color: AppColors.accentText, fontWeight: FontWeight.bold)
                    ),
                    if (item.product.hasDiscount && item.product.priceOld != null)
                      Text(
                        context.watch<LocalizationProvider>().formatPrice(item.product.priceOld!),
                        style: TextStyle(
                          fontSize: 12, 
                          color: AppColors.textMuted,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s8),
                Row(
                  children: [
                    _QtyBtn(
                      icon: Icons.remove,
                      label: AppLocalizations.of(context)!.a11yDecreaseQuantity,
                      onTap: () => context.read<CartProvider>().updateQuantity(item.key, -1)
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('${item.quantity}', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.text)),
                    ),
                    _QtyBtn(
                      icon: Icons.add,
                      label: AppLocalizations.of(context)!.a11yIncreaseQuantity,
                      onTap: () => context.read<CartProvider>().updateQuantity(item.key, 1)
                    ),
                  ],
                )
              ],
            ),
          ),
          IconButton(
            tooltip: AppLocalizations.of(context)!.a11yRemove,
            icon: Icon(Icons.delete_outline, color: AppColors.error),
            onPressed: () {
              context.read<CartProvider>().removeItem(item.key);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppLocalizations.of(context)!.removedFromCart),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                  margin: _snackBarMarginAboveCheckoutButton,
                ),
              );
            },
          )
        ],
      ),
    ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QtyBtn({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // 44 dp touch target around a 32 dp visual button, announced to screen readers.
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        radius: 26,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.inputBorder),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: AppColors.text),
            ),
          ),
        ),
      ),
    );
  }
}

class _VoucherInput extends StatefulWidget {
  const _VoucherInput();

  @override
  State<_VoucherInput> createState() => _VoucherInputState();
}

class _VoucherInputState extends State<_VoucherInput> {
  final _controller = TextEditingController();
  bool _isApplying = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _apply() async {
    final l10n = AppLocalizations.of(context)!;
    if (_isApplying) return;
    setState(() => _isApplying = true);
    final error = await context.read<CartProvider>().applyVoucher(_controller.text);
    if (!mounted) return;
    setState(() => _isApplying = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(error?.text(l10n) ?? l10n.voucherApplied),
        backgroundColor: error == null ? AppColors.success : AppColors.error,
        behavior: SnackBarBehavior.floating,
        margin: _snackBarMarginAboveCheckoutButton,
      ),
    );
    if (error == null) _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: l10n.voucherLabel,
                filled: true,
                fillColor: AppColors.text.withOpacity(0.05),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.s8),
          _isApplying
              ? const SizedBox(width: AppSpacing.s24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
              : IconButton(
                tooltip: AppLocalizations.of(context)!.a11yApplyVoucher,
                  onPressed: _apply,
                  icon: Icon(Icons.check_circle_outline, color: AppColors.accentText),
                ),
        ],
      ),
    );
  }
}
