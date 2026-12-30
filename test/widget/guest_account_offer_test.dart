import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pharos/core/network/api_service.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/data/models/checkout_models.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:pharos/ui/screens/order_confirmation_screen.dart';
import 'package:pharos/ui/widgets/guest_account_offer.dart';
import 'package:pharos/ui/widgets/pharos_button.dart';
import 'package:provider/provider.dart';

void main() {
  Future<void> pumpOffer(WidgetTester tester, {GuestOrderClaim? claim}) => tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => UserProvider(apiService: ApiService()),
          child: MaterialApp(
            locale: const Locale('pl'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: GuestAccountOffer(
                account: GuestAccountData(email: 'jan@example.com', firstname: 'Jan', lastname: 'Kowalski', claim: claim),
                orderReference: 'KRXTEST',
              ),
            ),
          ),
        ),
      );

  test('the claim is read only from a complete order response', () {
    expect(GuestOrderClaim.fromOrderResponse({'id_order': 7, 'claim_token': 'abc'})?.orderId, 7);
    expect(GuestOrderClaim.fromOrderResponse({'id_order': 7}), isNull);
    expect(GuestOrderClaim.fromOrderResponse({'claim_token': 'abc'}), isNull);
  });

  testWidgets('promises this order only when the shop sent the proof', (tester) async {
    await pumpOffer(tester, claim: const GuestOrderClaim(orderId: 7, token: 'abc'));
    expect(find.textContaining('to zamówienie i kolejne'), findsOneWidget);

    await pumpOffer(tester);
    await tester.pumpAndSettle();
    expect(find.textContaining('nie pojawi się'), findsOneWidget);
  });

  testWidgets('says what the account gives and asks only for a password', (tester) async {
    await pumpOffer(tester);

    expect(find.byType(TextField), findsOneWidget);
    expect(find.textContaining('historię kolejnych zamówień'), findsOneWidget);
  });

  testWidgets('does not register with a password that is too short', (tester) async {
    await pumpOffer(tester);

    await tester.enterText(find.byType(TextField), '12');
    await tester.tap(find.byType(PharosButton));
    await tester.pump();

    expect(find.textContaining('co najmniej'), findsOneWidget);
    expect(find.text('Konto zostało utworzone.'), findsNothing);
  });
}
