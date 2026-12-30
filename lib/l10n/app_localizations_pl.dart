// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Pharos';

  @override
  String get home => 'Główna';

  @override
  String get wishlist => 'Ulubione';

  @override
  String get cart => 'Koszyk';

  @override
  String get contact => 'Kontakt';

  @override
  String get account => 'Konto';

  @override
  String get search => 'Szukaj';

  @override
  String get checkout => 'Kasa';

  @override
  String get delivery => 'Dostawa';

  @override
  String get payment => 'Płatność';

  @override
  String get total => 'Łącznie';

  @override
  String get addToCart => 'Dodaj do koszyka';

  @override
  String get outOfStock => 'Brak w magazynie';

  @override
  String get orderSuccess => 'Sukces!';

  @override
  String get tracking => 'Śledzenie';

  @override
  String get email => 'E-mail';

  @override
  String get phone => 'Telefon';

  @override
  String get address => 'Adres';

  @override
  String get openingHours => 'GODZINY OTWARCIA';

  @override
  String get followUs => 'OBSERWUJ NAS';

  @override
  String get officialMobileApp => 'Oficjalna aplikacja mobilna';

  @override
  String get unexpectedError =>
      'Wystąpił nieoczekiwany błąd. Spróbuj ponownie później.';

  @override
  String get maintenanceTitle => 'PRZERWA TECHNICZNA';

  @override
  String get maintenanceMessage =>
      'Właśnie ulepszamy nasz sklep, aby zakupy były jeszcze przyjemniejsze. Wróć do nas za chwilę!';

  @override
  String get checkAgain => 'Sprawdź ponownie';

  @override
  String get updateRequiredTitle => 'WYMAGANA AKTUALIZACJA';

  @override
  String get updateRequiredMessage =>
      'Twoja wersja aplikacji jest nieaktualna. Aby kontynuować zakupy, pobierz najnowszą wersję z oficjalnego sklepu.';

  @override
  String get downloadUpdate => 'Pobierz aktualizację';

  @override
  String get myProfile => 'MÓJ PROFIL';

  @override
  String get drawerTagline => 'Zakupy w stylu premium';

  @override
  String get drawerHome => 'Strona główna';

  @override
  String get drawerCategories => 'Kategorie';

  @override
  String get drawerLanguageCurrency => 'Język i Waluta';

  @override
  String get drawerRefreshStore => 'Odśwież sklep';

  @override
  String get calendar => 'Wydarzenia';

  @override
  String get calendarUnavailable => 'Kalendarz jest obecnie niedostępny.';

  @override
  String get calendarLoadError => 'Nie udało się wczytać kalendarza.';

  @override
  String get calendarOpenExternal => 'Otwórz kalendarz w przeglądarce';

  @override
  String get calendarWebMessage =>
      'Kalendarz wydarzeń otworzy się w nowej karcie przeglądarki.';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get openInMaps => 'Otwórz w Mapach';

  @override
  String get orderStatusUpdating => 'Aktualizacja...';

  @override
  String get yourCart => 'Twój Koszyk';

  @override
  String get cartEmpty => 'Koszyk jest pusty';

  @override
  String get contactUnavailable => 'Dane kontaktowe są obecnie niedostępne.';

  @override
  String get yourPromoCode => 'TWÓJ KOD RABATOWY:';

  @override
  String get finishShopping => 'Dokończ zakupy!';

  @override
  String cartRecoveryMessage(Object price) {
    return 'W Twoim koszyku czekają produkty o wartości $price';
  }

  @override
  String get recentlyViewed => 'Ostatnio oglądane';

  @override
  String get syncErrorTitle => 'Błąd synchronizacji z Pharos API';

  @override
  String get syncErrorMessage =>
      'Sprawdź połączenie z internetem i spróbuj ponownie.';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get cartEmptyMessage =>
      'Wygląda na to, że jeszcze nic nie wybrałeś. Twoje wymarzone produkty czekają!';

  @override
  String get startShopping => 'Zacznij zakupy';

  @override
  String get freeShippingUnlocked => 'Darmowa dostawa odblokowana!';

  @override
  String freeShippingMissing(Object price) {
    return 'Brakuje Ci $price do darmowej dostawy';
  }

  @override
  String get subtotal => 'Suma częściowa';

  @override
  String get shipping => 'Dostawa';

  @override
  String get checkoutButton => 'Przejdź do kasy';

  @override
  String get voucherLabel => 'Kod rabatowy';

  @override
  String get voucherApplied => 'Kod rabatowy zastosowany';

  @override
  String get removedFromCart => 'Usunięto z koszyka';

  @override
  String get discount => 'Rabat';

  @override
  String get productsTotal => 'Suma produktów';

  @override
  String get addressSavedSuccess => 'Adres został zapisany pomyślnie';

  @override
  String get newAddress => 'Nowy adres';

  @override
  String get editAddress => 'Edytuj adres';

  @override
  String get saveAddressButton => 'Zapisz adres';

  @override
  String get chooseAddress => 'Wybierz adres';

  @override
  String get addNewAddressButton => 'Dodaj nowy adres';

  @override
  String get editProfileTitle => 'EDYTUJ PROFIL';

  @override
  String get firstName => 'Imię';

  @override
  String get lastName => 'Nazwisko';

  @override
  String get saveChangesButton => 'Zapisz zmiany';

  @override
  String get profileUpdated => 'Profil zaktualizowany!';

  @override
  String get myAddressesTitle => 'MOJE ADRESY';

  @override
  String get noSavedAddresses => 'Nie masz jeszcze zapisanych adresów';

  @override
  String get deleteAddress => 'Usuń adres';

  @override
  String get cancelButton => 'Anuluj';

  @override
  String get deleteButton => 'Usuń';

  @override
  String get regionalSettings => 'Ustawienia regionalne';

  @override
  String get categoriesTitle => 'KATEGORIE';

  @override
  String get wishlistTitle => 'ULUBIONE';

  @override
  String get wishlistEmpty => 'TWOJA LISTA JEST PUSTA';

  @override
  String get startDiscovering => 'Zacznij odkrywać';

  @override
  String get orderSuccessTitle => 'SUKCES!';

  @override
  String get orderValue => 'WARTOŚĆ ZAMÓWIENIA';

  @override
  String get continueShopping => 'Kontynuuj zakupy';

  @override
  String get warehouseMarker => 'Magazyn Pharos';

  @override
  String get yourAddressMarker => 'Twój Adres';

  @override
  String get courierMarker => 'Kurier Pharos';

  @override
  String get trackingPlacedTitle => 'ZAMÓWIENIE ZŁOŻONE';

  @override
  String get trackingPlacedDesc => 'Otrzymaliśmy Twoje zamówienie.';

  @override
  String get trackingPreparingTitle => 'W PRZYGOTOWANIU';

  @override
  String get trackingPreparingDesc => 'Twoje produkty są pakowane.';

  @override
  String get trackingShippedTitle => 'W DRODZE';

  @override
  String get trackingShippedDesc => 'Kurier odebrał paczkę.';

  @override
  String get trackingDeliveredTitle => 'DOSTARCZONO';

  @override
  String get trackingDeliveredDesc => 'Zamówienie dotarło!';

  @override
  String get orderStatusTitle => 'STATUS ZAMÓWIENIA';

  @override
  String get fulfillmentHistory => 'HISTORIA REALIZACJI';

  @override
  String get referenceLabel => 'REFERENCJA';

  @override
  String get rateProductsQuestion => 'JAK OCENIASZ PRODUKTY?';

  @override
  String get addReviewButton => 'Dodaj opinię';

  @override
  String get technicalHelp => 'POMOC TECHNICZNA';

  @override
  String get askQuestionButton => 'Zadaj pytanie';

  @override
  String get recentSearches => 'OSTATNIE WYSZUKIWANIA';

  @override
  String get clearLabel => 'Wyczyść';

  @override
  String get suggestions => 'PODPOWIEDZI';

  @override
  String get profileHeading => 'TWÓJ PROFIL PHAROS';

  @override
  String get loginOrRegister => 'Zaloguj się lub załóż konto';

  @override
  String get orderHistory => 'HISTORIA ZAMÓWIEŃ';

  @override
  String get accountSettings => 'USTAWIENIA KONTA';

  @override
  String get languageCurrency => 'Język i Waluta';

  @override
  String get languageCurrencySubtitle => 'Zmień ustawienia regionalne';

  @override
  String get myData => 'Moje dane';

  @override
  String get myDataSubtitle => 'Edytuj informacje o profilu';

  @override
  String get myAddresses => 'Moje adresy';

  @override
  String get myAddressesSubtitle => 'Zarządzaj adresami dostaw';

  @override
  String get noOrderHistory => 'Brak historii zamówień';

  @override
  String get scanProduct => 'SKANUJ PRODUKT';

  @override
  String get scanHint => 'Umieść kod kreskowy w ramce';

  @override
  String get seeAll => 'Zobacz wszystko';

  @override
  String get reviewHeading => 'TWOJA OPINIA JEST DLA NAS WAŻNA';

  @override
  String get submitReview => 'Wyślij opinię';

  @override
  String get reviewThanks => 'Dziękujemy za Twoją opinię!';

  @override
  String get rateProduct => 'Oceń produkt';

  @override
  String get addButton => 'Dodaj';

  @override
  String get buyOnOrder => 'Kup na zamówienie';

  @override
  String get addToCartUpper => 'Dodaj do koszyka';

  @override
  String get addedOnOrder => 'Dodano produkt (Na zamówienie)';

  @override
  String get addedToCart => 'Dodano do koszyka';

  @override
  String get cartUpper => 'Koszyk';

  @override
  String get notifyAvailability => 'Powiadom o dostępności';

  @override
  String get notifySaved => 'Zapisano Cię na powiadomienie o dostępności!';

  @override
  String get productUnavailable => 'Produkt niedostępny';

  @override
  String get loginTitle => 'KONTO PHAROS';

  @override
  String get password => 'Hasło';

  @override
  String get loginButton => 'Zaloguj się';

  @override
  String get orSeparator => 'LUB';

  @override
  String get registerButton => 'Załóż konto';

  @override
  String get continueWithGoogle => 'Kontynuuj przez Google';

  @override
  String get chooseLanguage => 'Wybierz język';

  @override
  String get chooseCurrency => 'Wybierz walutę';

  @override
  String get filtering => 'Filtry';

  @override
  String get clearUpper => 'Wyczyść wszystko';

  @override
  String get showResults => 'Pokaż wyniki';

  @override
  String get catalogFetchFailed => 'Nie udało się pobrać katalogu';

  @override
  String get tryAgainSentence => 'Spróbuj ponownie';

  @override
  String get favoritesAdded => 'Dodano do ulubionych';

  @override
  String get favoritesRemoved => 'Usunięto z ulubionych';

  @override
  String get noProductsTitle => 'BRAK PRODUKTÓW';

  @override
  String get noResults => 'Brak wyników';

  @override
  String get clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get a11yBack => 'Wstecz';

  @override
  String get a11yClose => 'Zamknij';

  @override
  String get a11yRemove => 'Usuń';

  @override
  String get a11yAddToFavorites => 'Dodaj do ulubionych';

  @override
  String get a11yRemoveFromFavorites => 'Usuń z ulubionych';

  @override
  String get a11yEdit => 'Edytuj';

  @override
  String get a11yShowPassword => 'Pokaż hasło';

  @override
  String get a11yHidePassword => 'Ukryj hasło';

  @override
  String get a11yScanBarcode => 'Skanuj kod kreskowy';

  @override
  String get a11yFilters => 'Filtry';

  @override
  String get a11yIncreaseQuantity => 'Zwiększ ilość';

  @override
  String get a11yDecreaseQuantity => 'Zmniejsz ilość';

  @override
  String get a11yOpenMenu => 'Otwórz menu';

  @override
  String deleteAddressConfirm(String alias) {
    return 'Czy na pewno chcesz usunąć adres \"$alias\"?';
  }

  @override
  String searchFor(String query) {
    return 'Szukaj \"$query\"';
  }

  @override
  String get a11yLogout => 'Wyloguj';

  @override
  String get a11yRefresh => 'Odśwież';

  @override
  String get a11yVoiceSearch => 'Wyszukiwanie głosowe';

  @override
  String get a11yApplyVoucher => 'Zastosuj kod rabatowy';

  @override
  String a11yRateStars(int count) {
    return 'Oceń na $count z 5';
  }

  @override
  String galleryImageLabel(int index, int total) {
    return 'Zdjęcie $index z $total';
  }

  @override
  String addedProduct(String name) {
    return 'Dodano: $name';
  }

  @override
  String get currencyRecalcInfo =>
      'Ceny produktów zostaną automatycznie przeliczone zgodnie z aktualnym kursem w Twoim sklepie.';

  @override
  String get noSavedAddressesDot => 'Nie masz jeszcze zapisanych adresów.';

  @override
  String get listening => 'SŁUCHAM...';

  @override
  String searchInStore(String store) {
    return 'Szukaj w $store...';
  }

  @override
  String orderNumber(String reference) {
    return 'Zamówienie #$reference';
  }

  @override
  String get reviewPlaceholder => 'Napisz coś więcej...';

  @override
  String get reviewSendError => 'Wystąpił błąd podczas wysyłania opinii.';

  @override
  String get reviewsLoadError => 'Błąd podczas ładowania opinii.';

  @override
  String get reviewsFetchFailed => 'Nie udało się pobrać opinii.';

  @override
  String get noReviews => 'Brak opinii o tym produkcie.';

  @override
  String get reviewTitle => 'Opinia';

  @override
  String get checkoutScreenTitle => 'Finalizacja zamówienia';

  @override
  String get processingOrder => 'Przetwarzanie zamówienia...';

  @override
  String get doNotCloseApp => 'Proszę nie zamykać aplikacji';

  @override
  String get deliveryAddressHeader => 'Adres dostawy';

  @override
  String get deliveryMethodHeader => 'Metoda dostawy';

  @override
  String get noDeliveryMethods => 'Brak metod dostawy dla tego koszyka.';

  @override
  String get noPaymentMethods => 'Brak metod płatności dla tego koszyka.';

  @override
  String get haveAccountQuestion => 'Masz już konto?';

  @override
  String get guestCheckoutTitle => 'Zakupy bez rejestracji';

  @override
  String get whereToShip => 'Gdzie mamy wysłać paczkę?';

  @override
  String get tapToChooseAddress => 'Kliknij, aby wybrać adres';

  @override
  String get tapToAddShippingData => 'Kliknij, aby dodać dane do wysyłki';

  @override
  String get enterVoucherCode => 'Wpisz kod rabatowy.';

  @override
  String get addProductsBeforeVoucher =>
      'Dodaj produkty do koszyka, zanim użyjesz kodu rabatowego.';

  @override
  String get voucherAppliedSuccess =>
      'Kod rabatowy został pomyślnie naliczony!';

  @override
  String get nextDelivery => 'Dalej: dostawa';

  @override
  String get nextPayment => 'Dalej: płatność';

  @override
  String get chooseAddressCta => 'Wybierz adres';

  @override
  String get completeDetailsCta => 'Uzupełnij dane';

  @override
  String get chooseDeliveryCta => 'Wybierz dostawę';

  @override
  String get choosePaymentCta => 'Wybierz płatność';

  @override
  String get missingCartItems => 'produktów w koszyku';

  @override
  String get missingSyncedCart => 'zsynchronizowanego koszyka';

  @override
  String get missingDeliveryAddress => 'adresu dostawy';

  @override
  String get missingDeliveryMethod => 'metody dostawy';

  @override
  String get missingPaymentMethod => 'metody płatności';

  @override
  String get biometricCancelled =>
      'Anulowano weryfikację tożsamości. Zamówienie nie zostało złożone.';

  @override
  String get cartVerifyFailed => 'Nie udało się zweryfikować koszyka.';

  @override
  String get cartNotSynced => 'Koszyk nie został zsynchronizowany z serwerem.';

  @override
  String get orderRejected => 'Serwer odrzucił zamówienie.';

  @override
  String get orderFallbackRef => 'Zamówienie';

  @override
  String get guestEmailLabel => 'Adres e-mail';

  @override
  String get guestStreetLabel => 'Ulica i numer';

  @override
  String get guestPostcodeLabel => 'Kod pocztowy';

  @override
  String get guestCityLabel => 'Miasto';

  @override
  String get guestPhoneLabel => 'Numer telefonu';

  @override
  String get shippingFree => 'GRATIS';

  @override
  String get carriersLoadFailed => 'Nie udało się pobrać metod dostawy.';

  @override
  String get paymentsLoadFailed => 'Nie udało się pobrać metod płatności.';

  @override
  String get stepDone => 'ukończony';

  @override
  String get stepCurrent => 'bieżący';

  @override
  String get stepTodo => 'do wykonania';

  @override
  String get voucherHint => 'Wpisz kod...';

  @override
  String get voucherUseButton => 'Użyj';

  @override
  String payAmount(String amount) {
    return 'ZAMAWIAM I PŁACĘ $amount';
  }

  @override
  String get checkoutLegalNotice =>
      'Składając zamówienie, potwierdzasz zapoznanie się z regulaminem i polityką prywatności sklepu. Masz 14 dni na odstąpienie od umowy bez podania przyczyny.';

  @override
  String get legalTermsLink => 'Regulamin';

  @override
  String get legalPrivacyLink => 'Polityka prywatności';

  @override
  String get legalWithdrawalLink => 'Prawo odstąpienia od umowy';

  @override
  String get consentTitle => 'Analityka i raporty błędów';

  @override
  String get consentBody =>
      'Za Twoją zgodą aplikacja wysyła statystyki użycia i raporty błędów (Google Firebase), aby sklep mógł poprawiać jej działanie. Bez zgody niczego nie wysyłamy. Zgodę możesz zmienić w profilu w każdej chwili.';

  @override
  String get consentAccept => 'Zgadzam się';

  @override
  String get consentDecline => 'Nie zgadzam się';

  @override
  String get consentSettingTitle => 'Prywatność';

  @override
  String get consentSettingSubtitle => 'Analityka i raporty błędów';

  @override
  String missingFieldsMessage(String fields) {
    return 'Brakuje: $fields.';
  }

  @override
  String stepSemanticsLabel(int index, int total, String label, String state) {
    return 'Krok $index z $total: $label, $state';
  }

  @override
  String validationRequired(String field) {
    return '$field jest wymagane';
  }

  @override
  String get validationEmailInvalid => 'Wprowadź poprawny adres e-mail';

  @override
  String get checkoutWithdrawalShort => 'Masz 14 dni na odstąpienie od umowy.';

  @override
  String passwordHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co najmniej $count znaków',
      many: 'Co najmniej $count znaków',
      few: 'Co najmniej $count znaki',
      one: 'Co najmniej $count znak',
    );
    return '$_temp0';
  }

  @override
  String validationMinChars(String field, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$field musi mieć co najmniej $count znaków',
      many: '$field musi mieć co najmniej $count znaków',
      few: '$field musi mieć co najmniej $count znaki',
      one: '$field musi mieć co najmniej $count znak',
    );
    return '$_temp0';
  }

  @override
  String validationInvalidChars(String field) {
    return '$field zawiera niedozwolone znaki';
  }

  @override
  String validationTooShort(String field) {
    return '$field jest za krótkie';
  }

  @override
  String validationPostcodeFormat(String field) {
    return '$field musi być w formacie 00-000';
  }

  @override
  String validationPhoneFormat(String field) {
    return '$field ma nieprawidłowy format';
  }

  @override
  String validationPhoneDigits(String field) {
    return '$field musi zawierać co najmniej 9 cyfr';
  }

  @override
  String get addressAliasLabel => 'Nazwa adresu';

  @override
  String get reviewCommentLabel => 'Treść opinii';

  @override
  String get categoriesLoadFailed => 'Nie udało się pobrać kategorii.';

  @override
  String get categoriesEmpty => 'Brak kategorii do wyświetlenia.';

  @override
  String get regionalSettingsEmpty =>
      'Brak skonfigurowanych języków lub walut w sklepie.';

  @override
  String get reviewLoginRequired => 'Zaloguj się, aby dodać opinię.';

  @override
  String get profileGuestPrompt =>
      'Zaloguj się, aby śledzić zamówienia i korzystać z pełnej funkcjonalności aplikacji.';

  @override
  String get appearanceTitle => 'Wygląd';

  @override
  String get appearanceSystem => 'Systemowy';

  @override
  String get appearanceLight => 'Jasny';

  @override
  String get appearanceDark => 'Ciemny';

  @override
  String homeGreeting(String name) {
    return 'Cześć, $name';
  }

  @override
  String get homeGreetingGuest => 'Cześć';

  @override
  String get homeSearchHint => 'Czego szukasz?';

  @override
  String get placeOrderWithObligation => 'Zamawiam z obowiązkiem zapłaty';

  @override
  String get amountDueLabel => 'Do zapłaty';

  @override
  String get amountDueHint => 'z VAT i dostawą';

  @override
  String get errorPrefix => 'Błąd:';

  @override
  String get catalogEmptyCategory =>
      'W tej kategorii nie ma obecnie żadnych dostępnych produktów. Zapraszamy wkrótce!';

  @override
  String catalogNoResultsForQuery(String query) {
    return 'Dla zapytania „$query” nie znaleziono produktów.';
  }

  @override
  String get wishlistEmptyHint =>
      'Zapisuj produkty, które Ci się podobają, aby wrócić do nich w dowolnym momencie.';

  @override
  String orderPlacedMessage(String reference) {
    return 'Twoje zamówienie #$reference zostało przyjęte do realizacji.';
  }

  @override
  String get orderConfirmationEmailSent =>
      'Potwierdzenie wysłaliśmy na Twój adres e-mail.';

  @override
  String get searchStartTyping => 'Zacznij pisać, aby znaleźć produkty';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Nie znaleźliśmy produktów pasujących do \"$query\"';
  }

  @override
  String get productBadgeOriginal => 'Oryginalny';

  @override
  String get productBadgeFastShipping => 'Szybka wysyłka';

  @override
  String get productBadgeLastItems => 'Ostatnie sztuki';

  @override
  String get productDetailReference => 'Nr referencyjny';

  @override
  String get productDetailAvailability => 'Dostępność';

  @override
  String get productDetailInStock => 'W magazynie';

  @override
  String get productDetailOnOrder => 'Na zamówienie';

  @override
  String get productDetailMinimumQuantity => 'Minimalna ilość';

  @override
  String get productCardBadgeOutOfStock => 'BRAK';

  @override
  String get productCardBadgeOnOrder => 'NA ZAMÓWIENIE';

  @override
  String get productCardBadgeLast => 'OSTATNIE';

  @override
  String get customerReviewsHeading => 'OPINIE KLIENTÓW';

  @override
  String get trackingFeedbackHint => 'Twoja opinia pomaga nam budować Pharos.';

  @override
  String get reviewFormIntro =>
      'Podziel się swoimi wrażeniami z innymi klientami.';

  @override
  String get ratingExcellent => 'REWELACJA!';

  @override
  String get ratingVeryGood => 'BARDZO DOBRZE';

  @override
  String get ratingOkay => 'MOŻE BYĆ';

  @override
  String get ratingPoor => 'SŁABO';

  @override
  String get ratingVeryPoor => 'BARDZO SŁABO';

  @override
  String get loginFailedFallback =>
      'Nie udało się zalogować. Sprawdź e-mail i hasło.';

  @override
  String get registerFailedFallback =>
      'Nie udało się utworzyć konta. Sprawdź wprowadzone dane.';

  @override
  String get profileUpdateFailedFallback =>
      'Nie udało się zaktualizować profilu. Sprawdź wprowadzone dane.';

  @override
  String get addressSaveFailedFallback =>
      'Nie udało się zapisać adresu. Sprawdź wprowadzone dane.';

  @override
  String get checkoutErrorIncompleteAddress =>
      'Uzupełnij poprawny adres dostawy.';

  @override
  String get checkoutErrorNoShippingMethod => 'Wybierz metodę dostawy.';

  @override
  String get checkoutErrorNoPaymentMethod => 'Wybierz metodę płatności.';

  @override
  String get checkoutErrorIncompleteSteps =>
      'Uzupełnij wszystkie kroki zamówienia.';

  @override
  String get checkoutErrorCartChanged =>
      'Ceny lub dostępność produktów uległy zmianie. Sprawdź koszyk.';

  @override
  String get voucherRejected => 'Nie udało się zastosować kodu.';

  @override
  String get googleLoginInterrupted =>
      'Logowanie Google zostało przerwane lub wystąpił błąd konfiguracji.';

  @override
  String get googleLoginUnexpected =>
      'Wystąpił nieoczekiwany błąd podczas logowania przez Google.';

  @override
  String get biometricReason =>
      'Potwierdź tożsamość odciskiem, Face ID lub PIN urządzenia';

  @override
  String get remindersTitle => 'Przypomnienia o wymianie';

  @override
  String get remindersTileSubtitle =>
      'Produkty, które się zużywają i wymagają wymiany';

  @override
  String remindersTileDueSoon(int count) {
    return 'Do wymiany wkrótce: $count';
  }

  @override
  String get remindersEmpty =>
      'Nie masz jeszcze przypomnień. Pojawią się po zakupie produktów z okresem wymiany, np. filtrów do wody.';

  @override
  String get remindersLoadError => 'Nie udało się pobrać przypomnień.';

  @override
  String reminderDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Wymiana za $days dni',
      one: 'Wymiana jutro',
      zero: 'Wymiana dzisiaj',
    );
    return '$_temp0';
  }

  @override
  String reminderOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Po terminie o $days dni',
      one: 'Po terminie o 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String reminderLastPurchase(String date) {
    return 'Ostatni zakup: $date';
  }

  @override
  String get reminderBuyAgain => 'Kup ponownie';

  @override
  String get reminderNotificationTitle => 'Czas na wymianę produktu';

  @override
  String reminderNotificationSoon(String name) {
    return 'Zbliża się termin wymiany: $name';
  }

  @override
  String reminderNotificationToday(String name) {
    return 'Dziś mija termin wymiany: $name';
  }

  @override
  String get legalTemplateNotice =>
      'Wzór dokumentu. Przed uruchomieniem sklepu sprzedawca musi go sprawdzić i uzupełnić.';

  @override
  String get legalControllerMissing =>
      'Dane sprzedawcy nie zostały jeszcze uzupełnione.';

  @override
  String get privacyControllerTitle => 'Administrator danych';

  @override
  String get privacyDataTitle => 'Jakie dane zbieramy';

  @override
  String get privacyDataBody =>
      'Przy zamówieniu: adres e-mail, imię, nazwisko, adres dostawy i numer telefonu. Przy koncie także hasło oraz historia zamówień. Po wyrażeniu zgody: statystyki użycia i raporty błędów.';

  @override
  String get privacyPurposeTitle => 'Cele i podstawy przetwarzania';

  @override
  String get privacyPurposeBody =>
      'Realizacja zamówienia i prowadzenie konta: wykonanie umowy (art. 6 ust. 1 lit. b RODO). Rozliczenia: obowiązek prawny (lit. c). Obrona przed roszczeniami: uzasadniony interes (lit. f). Analityka i raporty błędów: zgoda (lit. a). Podanie danych jest dobrowolne, ale bez nich nie można złożyć zamówienia. Nie podejmujemy decyzji w sposób zautomatyzowany.';

  @override
  String get privacyRecipientsTitle => 'Komu przekazujemy dane';

  @override
  String get privacyRecipientsBody =>
      'Firmie dostarczającej przesyłkę, dostawcom usług informatycznych sklepu oraz Google (logowanie, powiadomienia, podpowiedzi adresów, a po zgodzie także analityka). Mapa na ekranie kontaktu pobiera obrazy z serwerów OpenStreetMap, które widzą adres IP urządzenia. Google może przetwarzać dane poza Europejskim Obszarem Gospodarczym na zasadach z rozdziału V RODO.';

  @override
  String get privacyRetentionTitle => 'Jak długo przechowujemy dane';

  @override
  String get privacyRetentionBody =>
      'Dane konta do jego usunięcia, dane zamówień przez okres wymagany przepisami podatkowymi i przedawnienia roszczeń, dane analityczne do wycofania zgody lub do końca okresu przechowywania w usłudze.';

  @override
  String get privacyRightsTitle => 'Twoje prawa';

  @override
  String get privacyRightsBody =>
      'Możesz żądać dostępu do danych, ich sprostowania, usunięcia, ograniczenia przetwarzania i przeniesienia oraz wnieść sprzeciw. Zgodę wycofasz w każdej chwili w profilu, bez wpływu na wcześniejsze przetwarzanie. Możesz złożyć skargę do Prezesa Urzędu Ochrony Danych Osobowych. W sprawie usunięcia konta lub kopii danych napisz do sprzedawcy.';

  @override
  String get termsSellerTitle => 'Sprzedawca';

  @override
  String get termsOrderTitle => 'Zamówienie i płatność';

  @override
  String get termsOrderBody =>
      'Ceny zawierają podatki. Łączną kwotę z kosztem dostawy widać przed złożeniem zamówienia. Umowa powstaje po naciśnięciu przycisku „Zamawiam z obowiązkiem zapłaty”. Potwierdzenie sklep wysyła na podany adres e-mail. Metody płatności są wymienione w kasie.';

  @override
  String get termsDeliveryTitle => 'Dostawa';

  @override
  String get termsDeliveryBody =>
      'Dostępne sposoby dostawy, ich koszt i przewidywany czas są pokazane w kasie.';

  @override
  String get termsWithdrawalBody =>
      'Konsument może odstąpić od umowy w ciągu 14 dni od otrzymania towaru bez podania przyczyny, wysyłając sprzedawcy oświadczenie, na przykład e-mailem. Towar odsyła w ciągu 14 dni od odstąpienia i ponosi bezpośredni koszt zwrotu, o ile sprzedawca nie przejął go na siebie. Sprzedawca zwraca płatność w ciągu 14 dni od otrzymania oświadczenia, przy czym może się z tym wstrzymać do otrzymania towaru lub dowodu jego odesłania. Wyjątki określa art. 38 ustawy o prawach konsumenta.';

  @override
  String get termsComplaintTitle => 'Reklamacje';

  @override
  String get termsComplaintBody =>
      'Sprzedawca odpowiada za zgodność towaru z umową przez 2 lata od dostarczenia. Reklamację można wysłać e-mailem lub listem. Odpowiedź przychodzi w ciągu 14 dni.';

  @override
  String get guestFullNameLabel => 'Imię i nazwisko';

  @override
  String get validationFullName => 'Podaj imię i nazwisko';

  @override
  String get requiredFieldsLegend => '* pole wymagane';

  @override
  String get voucherReveal => 'Masz kod rabatowy?';

  @override
  String get accountOfferTitle => 'Załóż konto';

  @override
  String get accountOfferBenefits =>
      'Na koncie zobaczysz historię kolejnych zamówień i zapiszesz adres, żeby nie wpisywać go ponownie. Obecne zamówienie nie pojawi się w tej historii.';

  @override
  String get accountOfferButton => 'Utwórz konto';

  @override
  String get accountCreatedMessage => 'Konto zostało utworzone.';

  @override
  String get accountOfferBenefitsWithOrder =>
      'Na koncie zobaczysz to zamówienie i kolejne, a adres zostanie zapisany, żeby nie wpisywać go ponownie.';

  @override
  String get accountCreatedWithOrderMessage =>
      'Konto zostało utworzone. To zamówienie jest już w Twojej historii.';
}
