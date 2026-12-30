import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pharos/core/network/api_service.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:pharos/ui/screens/order_confirmation_screen.dart';
import 'package:pharos/ui/widgets/guest_account_offer.dart';
import 'package:pharos/ui/widgets/pharos_button.dart';
import 'package:provider/provider.dart';

void main() {
  Future<void> pumpOffer(WidgetTester tester) => tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => UserProvider(apiService: ApiService()),
          child: const MaterialApp(
            locale: Locale('pl'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: GuestAccountOffer(
                account: GuestAccountData(email: 'jan@example.com', firstname: 'Jan', lastname: 'Kowalski'),
                orderReference: 'KRXTEST',
              ),
            ),
          ),
        ),
      );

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
