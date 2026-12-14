import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pharos/core/providers/cart_provider.dart';
import 'package:pharos/core/providers/checkout_notifier.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:pharos/ui/screens/checkout/checkout_error_texts.dart';

void main() {
  final english = lookupAppLocalizations(const Locale('en'));
  final polish = lookupAppLocalizations(const Locale('pl'));

  test('every checkout error has a text in both languages and the texts differ', () {
    for (final error in CheckoutError.values) {
      expect(error.text(english), isNotEmpty, reason: error.name);
      expect(error.text(polish), isNotEmpty, reason: error.name);
      expect(error.text(english), isNot(error.text(polish)), reason: error.name);
    }
  });

  test('voucher failure shows the shop message as it is', () {
    const failure = VoucherFailure(VoucherFailureReason.rejected, serverMessage: 'Code expired');

    expect(failure.text(english), 'Code expired');
    expect(failure.text(polish), 'Code expired');
  });

  test('voucher failure without a shop message uses the translated text', () {
    const failure = VoucherFailure(VoucherFailureReason.rejected);

    expect(failure.text(english), 'The code could not be applied.');
    expect(failure.text(polish), 'Nie udało się zastosować kodu.');
  });

  test('applying an empty voucher code reports an empty code without calling the shop', () async {
    final failure = await CartProvider().applyVoucher('   ');

    expect(failure?.reason, VoucherFailureReason.emptyCode);
  });
}
