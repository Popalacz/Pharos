import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pharos/l10n/app_localizations.dart';

void main() {
  final english = lookupAppLocalizations(const Locale('en'));
  final polish = lookupAppLocalizations(const Locale('pl'));

  test('order confirmation message contains the reference in both languages', () {
    expect(english.orderPlacedMessage('PH-1'), 'Your order #PH-1 has been accepted for processing.');
    expect(polish.orderPlacedMessage('PH-1'), 'Twoje zamówienie #PH-1 zostało przyjęte do realizacji.');
  });

  test('empty search message contains the query in both languages', () {
    expect(english.searchNoResultsForQuery('lamp'), contains('lamp'));
    expect(polish.searchNoResultsForQuery('lamp'), contains('lamp'));
  });

  test('product detail labels are translated', () {
    expect(english.productDetailAvailability, 'Availability');
    expect(polish.productDetailAvailability, 'Dostępność');
  });
}
