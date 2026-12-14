import 'package:pharos/core/providers/cart_provider.dart';
import 'package:pharos/core/providers/checkout_notifier.dart';
import 'package:pharos/l10n/app_localizations.dart';

extension CheckoutErrorText on CheckoutError {
  String text(AppLocalizations l10n) => switch (this) {
        CheckoutError.incompleteAddress => l10n.checkoutErrorIncompleteAddress,
        CheckoutError.noShippingMethod => l10n.checkoutErrorNoShippingMethod,
        CheckoutError.noPaymentMethod => l10n.checkoutErrorNoPaymentMethod,
        CheckoutError.incompleteSteps => l10n.checkoutErrorIncompleteSteps,
        CheckoutError.cartChanged => l10n.checkoutErrorCartChanged,
      };
}

extension VoucherFailureText on VoucherFailure {
  String text(AppLocalizations l10n) {
    final message = serverMessage;
    if (message != null && message.isNotEmpty) return message;

    return switch (reason) {
      VoucherFailureReason.emptyCode => l10n.enterVoucherCode,
      VoucherFailureReason.emptyCart => l10n.addProductsBeforeVoucher,
      VoucherFailureReason.rejected => l10n.voucherRejected,
    };
  }
}
