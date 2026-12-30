// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Pharos';

  @override
  String get home => 'Home';

  @override
  String get wishlist => 'Wishlist';

  @override
  String get cart => 'Cart';

  @override
  String get contact => 'Contact';

  @override
  String get account => 'Account';

  @override
  String get search => 'Search';

  @override
  String get checkout => 'Checkout';

  @override
  String get delivery => 'Delivery';

  @override
  String get payment => 'Payment';

  @override
  String get total => 'Total';

  @override
  String get addToCart => 'Add to cart';

  @override
  String get outOfStock => 'Out of stock';

  @override
  String get orderSuccess => 'Success!';

  @override
  String get tracking => 'Tracking';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Phone';

  @override
  String get address => 'Address';

  @override
  String get openingHours => 'OPENING HOURS';

  @override
  String get followUs => 'FOLLOW US';

  @override
  String get officialMobileApp => 'Official mobile app';

  @override
  String get unexpectedError =>
      'An unexpected error occurred. Please try again later.';

  @override
  String get maintenanceTitle => 'MAINTENANCE BREAK';

  @override
  String get maintenanceMessage =>
      'We are improving our store to make shopping even better. Please check back soon!';

  @override
  String get checkAgain => 'Check again';

  @override
  String get updateRequiredTitle => 'UPDATE REQUIRED';

  @override
  String get updateRequiredMessage =>
      'Your app version is outdated. Download the latest version from the official store to continue shopping.';

  @override
  String get downloadUpdate => 'Download update';

  @override
  String get myProfile => 'MY PROFILE';

  @override
  String get drawerTagline => 'Premium E-commerce Experience';

  @override
  String get drawerHome => 'Home';

  @override
  String get drawerCategories => 'Categories';

  @override
  String get drawerLanguageCurrency => 'Language & Currency';

  @override
  String get drawerRefreshStore => 'Refresh store';

  @override
  String get calendar => 'Events';

  @override
  String get calendarUnavailable => 'Calendar is currently unavailable.';

  @override
  String get calendarLoadError => 'Could not load calendar.';

  @override
  String get calendarOpenExternal => 'Open calendar in browser';

  @override
  String get calendarWebMessage =>
      'The events calendar opens in a new browser tab.';

  @override
  String get retry => 'Retry';

  @override
  String get openInMaps => 'Open in Maps';

  @override
  String get orderStatusUpdating => 'Updating...';

  @override
  String get yourCart => 'Your Cart';

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get contactUnavailable => 'Contact details are currently unavailable.';

  @override
  String get yourPromoCode => 'YOUR PROMO CODE:';

  @override
  String get finishShopping => 'Complete your purchase!';

  @override
  String cartRecoveryMessage(Object price) {
    return 'Items worth $price are waiting in your cart';
  }

  @override
  String get recentlyViewed => 'Recently viewed';

  @override
  String get syncErrorTitle => 'Pharos API Sync Error';

  @override
  String get syncErrorMessage =>
      'Check your internet connection and try again.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get cartEmptyMessage =>
      'It looks like you haven\'t chosen anything yet. Your dream products are waiting!';

  @override
  String get startShopping => 'Start shopping';

  @override
  String get freeShippingUnlocked => 'Free shipping unlocked!';

  @override
  String freeShippingMissing(Object price) {
    return 'You\'re $price away from free shipping';
  }

  @override
  String get subtotal => 'Subtotal';

  @override
  String get shipping => 'Shipping';

  @override
  String get checkoutButton => 'Proceed to checkout';

  @override
  String get voucherLabel => 'Discount code';

  @override
  String get voucherApplied => 'Discount code applied';

  @override
  String get removedFromCart => 'Removed from cart';

  @override
  String get discount => 'Discount';

  @override
  String get productsTotal => 'Products total';

  @override
  String get addressSavedSuccess => 'Address saved successfully';

  @override
  String get newAddress => 'New address';

  @override
  String get editAddress => 'Edit address';

  @override
  String get saveAddressButton => 'Save address';

  @override
  String get chooseAddress => 'Choose address';

  @override
  String get addNewAddressButton => 'Add new address';

  @override
  String get editProfileTitle => 'EDIT PROFILE';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get saveChangesButton => 'Save changes';

  @override
  String get profileUpdated => 'Profile updated!';

  @override
  String get myAddressesTitle => 'MY ADDRESSES';

  @override
  String get noSavedAddresses => 'You have no saved addresses yet';

  @override
  String get deleteAddress => 'Delete address';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get deleteButton => 'Delete';

  @override
  String get regionalSettings => 'Regional settings';

  @override
  String get categoriesTitle => 'CATEGORIES';

  @override
  String get wishlistTitle => 'FAVORITES';

  @override
  String get wishlistEmpty => 'YOUR LIST IS EMPTY';

  @override
  String get startDiscovering => 'Start exploring';

  @override
  String get orderSuccessTitle => 'SUCCESS!';

  @override
  String get orderValue => 'ORDER VALUE';

  @override
  String get continueShopping => 'Continue shopping';

  @override
  String get warehouseMarker => 'Pharos warehouse';

  @override
  String get yourAddressMarker => 'Your address';

  @override
  String get courierMarker => 'Pharos courier';

  @override
  String get trackingPlacedTitle => 'ORDER PLACED';

  @override
  String get trackingPlacedDesc => 'We have received your order.';

  @override
  String get trackingPreparingTitle => 'BEING PREPARED';

  @override
  String get trackingPreparingDesc => 'Your products are being packed.';

  @override
  String get trackingShippedTitle => 'ON THE WAY';

  @override
  String get trackingShippedDesc => 'The courier has picked up the parcel.';

  @override
  String get trackingDeliveredTitle => 'DELIVERED';

  @override
  String get trackingDeliveredDesc => 'Your order has arrived!';

  @override
  String get orderStatusTitle => 'ORDER STATUS';

  @override
  String get fulfillmentHistory => 'FULFILLMENT HISTORY';

  @override
  String get referenceLabel => 'REFERENCE';

  @override
  String get rateProductsQuestion => 'HOW DO YOU RATE THE PRODUCTS?';

  @override
  String get addReviewButton => 'Add review';

  @override
  String get technicalHelp => 'TECHNICAL SUPPORT';

  @override
  String get askQuestionButton => 'Ask a question';

  @override
  String get recentSearches => 'RECENT SEARCHES';

  @override
  String get clearLabel => 'Clear';

  @override
  String get suggestions => 'SUGGESTIONS';

  @override
  String get profileHeading => 'YOUR PHAROS PROFILE';

  @override
  String get loginOrRegister => 'Log in or create an account';

  @override
  String get orderHistory => 'ORDER HISTORY';

  @override
  String get accountSettings => 'ACCOUNT SETTINGS';

  @override
  String get languageCurrency => 'Language & Currency';

  @override
  String get languageCurrencySubtitle => 'Change regional settings';

  @override
  String get myData => 'My details';

  @override
  String get myDataSubtitle => 'Edit your profile information';

  @override
  String get myAddresses => 'My addresses';

  @override
  String get myAddressesSubtitle => 'Manage delivery addresses';

  @override
  String get noOrderHistory => 'No order history';

  @override
  String get scanProduct => 'SCAN PRODUCT';

  @override
  String get scanHint => 'Place the barcode inside the frame';

  @override
  String get seeAll => 'See all';

  @override
  String get reviewHeading => 'YOUR OPINION MATTERS TO US';

  @override
  String get submitReview => 'Submit review';

  @override
  String get reviewThanks => 'Thank you for your review!';

  @override
  String get rateProduct => 'Rate product';

  @override
  String get addButton => 'Add';

  @override
  String get buyOnOrder => 'Buy on order';

  @override
  String get addToCartUpper => 'Add to cart';

  @override
  String get addedOnOrder => 'Product added (on order)';

  @override
  String get addedToCart => 'Added to cart';

  @override
  String get cartUpper => 'Cart';

  @override
  String get notifyAvailability => 'Notify me when available';

  @override
  String get notifySaved => 'You will be notified when it is available!';

  @override
  String get productUnavailable => 'Product unavailable';

  @override
  String get loginTitle => 'PHAROS ACCOUNT';

  @override
  String get password => 'Password';

  @override
  String get loginButton => 'Log in';

  @override
  String get orSeparator => 'OR';

  @override
  String get registerButton => 'Create account';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get chooseCurrency => 'Choose currency';

  @override
  String get filtering => 'FILTERS';

  @override
  String get clearUpper => 'Clear';

  @override
  String get showResults => 'Show results';

  @override
  String get catalogFetchFailed => 'Could not load the catalog';

  @override
  String get tryAgainSentence => 'Try again';

  @override
  String get favoritesAdded => 'Added to favorites';

  @override
  String get favoritesRemoved => 'Removed from favorites';

  @override
  String get noProductsTitle => 'NO PRODUCTS';

  @override
  String get noResults => 'No results';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get a11yBack => 'Back';

  @override
  String get a11yClose => 'Close';

  @override
  String get a11yRemove => 'Remove';

  @override
  String get a11yAddToFavorites => 'Add to favorites';

  @override
  String get a11yRemoveFromFavorites => 'Remove from favorites';

  @override
  String get a11yEdit => 'Edit';

  @override
  String get a11yShowPassword => 'Show password';

  @override
  String get a11yHidePassword => 'Hide password';

  @override
  String get a11yScanBarcode => 'Scan barcode';

  @override
  String get a11yFilters => 'Filters';

  @override
  String get a11yIncreaseQuantity => 'Increase quantity';

  @override
  String get a11yDecreaseQuantity => 'Decrease quantity';

  @override
  String get a11yOpenMenu => 'Open menu';

  @override
  String deleteAddressConfirm(String alias) {
    return 'Are you sure you want to delete the address \"$alias\"?';
  }

  @override
  String searchFor(String query) {
    return 'Search for \"$query\"';
  }

  @override
  String get a11yLogout => 'Log out';

  @override
  String get a11yRefresh => 'Refresh';

  @override
  String get a11yVoiceSearch => 'Voice search';

  @override
  String get a11yApplyVoucher => 'Apply discount code';

  @override
  String a11yRateStars(int count) {
    return 'Rate $count out of 5';
  }

  @override
  String galleryImageLabel(int index, int total) {
    return 'Image $index of $total';
  }

  @override
  String addedProduct(String name) {
    return 'Added: $name';
  }

  @override
  String get currencyRecalcInfo =>
      'Product prices will be converted automatically at the current rate in your store.';

  @override
  String get noSavedAddressesDot => 'You have no saved addresses yet.';

  @override
  String get listening => 'LISTENING...';

  @override
  String searchInStore(String store) {
    return 'Search in $store...';
  }

  @override
  String orderNumber(String reference) {
    return 'Order #$reference';
  }

  @override
  String get reviewPlaceholder => 'Write something more...';

  @override
  String get reviewSendError =>
      'An error occurred while submitting your review.';

  @override
  String get reviewsLoadError => 'Error while loading reviews.';

  @override
  String get reviewsFetchFailed => 'Could not load reviews.';

  @override
  String get noReviews => 'No reviews for this product yet.';

  @override
  String get reviewTitle => 'Review';

  @override
  String get checkoutScreenTitle => 'Order checkout';

  @override
  String get processingOrder => 'Processing your order...';

  @override
  String get doNotCloseApp => 'Please do not close the app';

  @override
  String get deliveryAddressHeader => 'Delivery address';

  @override
  String get deliveryMethodHeader => 'Delivery method';

  @override
  String get noDeliveryMethods => 'No delivery methods for this cart.';

  @override
  String get noPaymentMethods => 'No payment methods for this cart.';

  @override
  String get haveAccountQuestion => 'Already have an account?';

  @override
  String get guestCheckoutTitle => 'Guest checkout';

  @override
  String get whereToShip => 'Where should we send your parcel?';

  @override
  String get tapToChooseAddress => 'Tap to choose an address';

  @override
  String get tapToAddShippingData => 'Tap to add shipping details';

  @override
  String get enterVoucherCode => 'Enter a discount code.';

  @override
  String get addProductsBeforeVoucher =>
      'Add products to your cart before using a discount code.';

  @override
  String get voucherAppliedSuccess => 'Discount code applied successfully!';

  @override
  String get nextDelivery => 'Next: delivery';

  @override
  String get nextPayment => 'Next: payment';

  @override
  String get chooseAddressCta => 'Choose address';

  @override
  String get completeDetailsCta => 'Complete your details';

  @override
  String get chooseDeliveryCta => 'Choose delivery';

  @override
  String get choosePaymentCta => 'Choose payment';

  @override
  String get missingCartItems => 'products in the cart';

  @override
  String get missingSyncedCart => 'a synced cart';

  @override
  String get missingDeliveryAddress => 'a delivery address';

  @override
  String get missingDeliveryMethod => 'a delivery method';

  @override
  String get missingPaymentMethod => 'a payment method';

  @override
  String get biometricCancelled =>
      'Identity verification cancelled. The order was not placed.';

  @override
  String get cartVerifyFailed => 'Could not verify the cart.';

  @override
  String get cartNotSynced => 'The cart was not synced with the server.';

  @override
  String get orderRejected => 'The server rejected the order.';

  @override
  String get orderFallbackRef => 'Order';

  @override
  String get guestEmailLabel => 'Email address';

  @override
  String get guestStreetLabel => 'Street and number';

  @override
  String get guestPostcodeLabel => 'Postal code';

  @override
  String get guestCityLabel => 'City';

  @override
  String get guestPhoneLabel => 'Phone number';

  @override
  String get shippingFree => 'FREE';

  @override
  String get carriersLoadFailed => 'Could not load delivery methods.';

  @override
  String get paymentsLoadFailed => 'Could not load payment methods.';

  @override
  String get stepDone => 'completed';

  @override
  String get stepCurrent => 'current';

  @override
  String get stepTodo => 'to do';

  @override
  String get voucherHint => 'Enter code...';

  @override
  String get voucherUseButton => 'Apply';

  @override
  String payAmount(String amount) {
    return 'ORDER AND PAY $amount';
  }

  @override
  String get checkoutLegalNotice =>
      'By placing the order you confirm that you have read the store terms and privacy policy. You have 14 days to withdraw from the contract without giving a reason.';

  @override
  String get legalTermsLink => 'Terms and conditions';

  @override
  String get legalPrivacyLink => 'Privacy policy';

  @override
  String get legalWithdrawalLink => 'Right of withdrawal';

  @override
  String get consentTitle => 'Analytics and error reports';

  @override
  String get consentBody =>
      'With your consent the app sends usage statistics and error reports (Google Firebase) so the store can improve it. Without consent we send nothing. You can change your choice in your profile at any time.';

  @override
  String get consentAccept => 'I agree';

  @override
  String get consentDecline => 'I do not agree';

  @override
  String get consentSettingTitle => 'Privacy';

  @override
  String get consentSettingSubtitle => 'Analytics and error reports';

  @override
  String missingFieldsMessage(String fields) {
    return 'Missing: $fields.';
  }

  @override
  String stepSemanticsLabel(int index, int total, String label, String state) {
    return 'Step $index of $total: $label, $state';
  }

  @override
  String validationRequired(String field) {
    return '$field is required';
  }

  @override
  String get validationEmailInvalid => 'Enter a valid e-mail address';

  @override
  String get checkoutWithdrawalShort =>
      'You have 14 days to withdraw from the contract.';

  @override
  String passwordHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'At least $count characters',
      one: 'At least $count character',
    );
    return '$_temp0';
  }

  @override
  String validationMinChars(String field, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$field must have at least $count characters',
      one: '$field must have at least $count character',
    );
    return '$_temp0';
  }

  @override
  String validationInvalidChars(String field) {
    return '$field contains invalid characters';
  }

  @override
  String validationTooShort(String field) {
    return '$field is too short';
  }

  @override
  String validationPostcodeFormat(String field) {
    return '$field must be in the format 00-000';
  }

  @override
  String validationPhoneFormat(String field) {
    return '$field has an invalid format';
  }

  @override
  String validationPhoneDigits(String field) {
    return '$field must contain at least 9 digits';
  }

  @override
  String get addressAliasLabel => 'Address name';

  @override
  String get reviewCommentLabel => 'Review text';

  @override
  String get categoriesLoadFailed => 'Could not load categories.';

  @override
  String get categoriesEmpty => 'No categories to display.';

  @override
  String get regionalSettingsEmpty =>
      'No languages or currencies are configured in the store.';

  @override
  String get reviewLoginRequired => 'Log in to add a review.';

  @override
  String get profileGuestPrompt =>
      'Log in to track orders and use the full app.';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get appearanceSystem => 'System';

  @override
  String get appearanceLight => 'Light';

  @override
  String get appearanceDark => 'Dark';

  @override
  String homeGreeting(String name) {
    return 'Hi, $name';
  }

  @override
  String get homeGreetingGuest => 'Hi';

  @override
  String get homeSearchHint => 'What are you looking for?';

  @override
  String get placeOrderWithObligation => 'Place order with obligation to pay';

  @override
  String get amountDueLabel => 'Amount due';

  @override
  String get amountDueHint => 'incl. VAT and delivery';

  @override
  String get errorPrefix => 'Error:';

  @override
  String get catalogEmptyCategory =>
      'There are no products available in this category right now. Please check back soon!';

  @override
  String catalogNoResultsForQuery(String query) {
    return 'No products found for “$query”.';
  }

  @override
  String get wishlistEmptyHint =>
      'Save the products you like to come back to them at any time.';

  @override
  String orderPlacedMessage(String reference) {
    return 'Your order #$reference has been accepted for processing.';
  }

  @override
  String get orderConfirmationEmailSent =>
      'We have sent the confirmation to your email address.';

  @override
  String get searchStartTyping => 'Start typing to find products';

  @override
  String searchNoResultsForQuery(String query) {
    return 'We could not find products matching \"$query\"';
  }

  @override
  String get productBadgeOriginal => 'Original';

  @override
  String get productBadgeFastShipping => 'Fast shipping';

  @override
  String get productBadgeLastItems => 'Last items';

  @override
  String get productDetailReference => 'Reference no.';

  @override
  String get productDetailAvailability => 'Availability';

  @override
  String get productDetailInStock => 'In stock';

  @override
  String get productDetailOnOrder => 'On order';

  @override
  String get productDetailMinimumQuantity => 'Minimum quantity';

  @override
  String get productCardBadgeOutOfStock => 'OUT';

  @override
  String get productCardBadgeOnOrder => 'ON ORDER';

  @override
  String get productCardBadgeLast => 'LAST';

  @override
  String get customerReviewsHeading => 'CUSTOMER REVIEWS';

  @override
  String get trackingFeedbackHint => 'Your feedback helps us build Pharos.';

  @override
  String get reviewFormIntro => 'Share your experience with other customers.';

  @override
  String get ratingExcellent => 'AMAZING!';

  @override
  String get ratingVeryGood => 'VERY GOOD';

  @override
  String get ratingOkay => 'OKAY';

  @override
  String get ratingPoor => 'POOR';

  @override
  String get ratingVeryPoor => 'VERY POOR';

  @override
  String get loginFailedFallback =>
      'Could not log in. Check your email and password.';

  @override
  String get registerFailedFallback =>
      'Could not create the account. Check the entered data.';

  @override
  String get profileUpdateFailedFallback =>
      'Could not update the profile. Check the entered data.';

  @override
  String get addressSaveFailedFallback =>
      'Could not save the address. Check the entered data.';

  @override
  String get checkoutErrorIncompleteAddress =>
      'Complete a valid delivery address.';

  @override
  String get checkoutErrorNoShippingMethod => 'Choose a delivery method.';

  @override
  String get checkoutErrorNoPaymentMethod => 'Choose a payment method.';

  @override
  String get checkoutErrorIncompleteSteps => 'Complete all checkout steps.';

  @override
  String get checkoutErrorCartChanged =>
      'Prices or availability of products have changed. Check your cart.';

  @override
  String get voucherRejected => 'The code could not be applied.';

  @override
  String get googleLoginInterrupted =>
      'Google sign-in was interrupted or the configuration is incorrect.';

  @override
  String get googleLoginUnexpected =>
      'An unexpected error occurred during Google sign-in.';

  @override
  String get biometricReason =>
      'Confirm your identity with fingerprint, Face ID or the device PIN';

  @override
  String get remindersTitle => 'Replacement reminders';

  @override
  String get remindersTileSubtitle =>
      'Products that wear out and need replacing';

  @override
  String remindersTileDueSoon(int count) {
    return 'Due for replacement soon: $count';
  }

  @override
  String get remindersEmpty =>
      'You have no reminders yet. They appear after you buy products with a set replacement time, such as water filters.';

  @override
  String get remindersLoadError => 'Could not load reminders.';

  @override
  String reminderDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Replace in $days days',
      one: 'Replace tomorrow',
      zero: 'Replace today',
    );
    return '$_temp0';
  }

  @override
  String reminderOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Overdue by $days days',
      one: 'Overdue by 1 day',
    );
    return '$_temp0';
  }

  @override
  String reminderLastPurchase(String date) {
    return 'Last purchase: $date';
  }

  @override
  String get reminderBuyAgain => 'Buy again';

  @override
  String get reminderNotificationTitle => 'Time to replace a product';

  @override
  String reminderNotificationSoon(String name) {
    return 'The replacement date is coming up: $name';
  }

  @override
  String reminderNotificationToday(String name) {
    return 'Today is the replacement date: $name';
  }

  @override
  String get legalTemplateNotice =>
      'Template document. The seller has to review and complete it before the store goes live.';

  @override
  String get legalControllerMissing =>
      'The seller details have not been provided yet.';

  @override
  String get privacyControllerTitle => 'Data controller';

  @override
  String get privacyDataTitle => 'What data we collect';

  @override
  String get privacyDataBody =>
      'For an order: e-mail address, first and last name, delivery address and phone number. With an account also a password and the order history. After you consent: usage statistics and crash reports.';

  @override
  String get privacyPurposeTitle => 'Purposes and legal bases';

  @override
  String get privacyPurposeBody =>
      'Order fulfilment and account: performance of a contract (art. 6(1)(b) GDPR). Accounting: legal obligation (c). Defence against claims: legitimate interest (f). Analytics and crash reports: consent (a). Providing data is voluntary, but an order cannot be placed without it. No automated decisions are made.';

  @override
  String get privacyRecipientsTitle => 'Who receives the data';

  @override
  String get privacyRecipientsBody =>
      'The delivery company, the IT providers of the store and Google (sign-in, notifications, address suggestions and, after consent, analytics). The map on the contact screen loads images from OpenStreetMap servers, which see the IP address of the device. Google may process data outside the European Economic Area under chapter V of the GDPR.';

  @override
  String get privacyRetentionTitle => 'How long we keep the data';

  @override
  String get privacyRetentionBody =>
      'Account data until the account is deleted, order data for the period required by tax law and limitation of claims, analytics data until consent is withdrawn or the retention period of the service ends.';

  @override
  String get privacyRightsTitle => 'Your rights';

  @override
  String get privacyRightsBody =>
      'You may request access, rectification, erasure, restriction and portability of your data and object to processing. You can withdraw consent at any time in the profile, without affecting earlier processing. You may lodge a complaint with the President of the Personal Data Protection Office. To delete the account or get a copy of your data, contact the seller.';

  @override
  String get termsSellerTitle => 'Seller';

  @override
  String get termsOrderTitle => 'Order and payment';

  @override
  String get termsOrderBody =>
      'Prices include taxes. The total with delivery cost is shown before the order is placed. The contract is concluded by pressing the order button with the obligation to pay. The store sends a confirmation to the given e-mail address. Payment methods are listed at checkout.';

  @override
  String get termsDeliveryTitle => 'Delivery';

  @override
  String get termsDeliveryBody =>
      'Available delivery methods, their cost and expected time are shown at checkout.';

  @override
  String get termsWithdrawalBody =>
      'A consumer may withdraw within 14 days of receiving the goods without giving a reason by sending the seller a statement, for example by e-mail. The goods are sent back within 14 days and the consumer bears the direct cost of return unless the seller has agreed to cover it. The seller refunds within 14 days of the statement and may wait until the goods or proof of sending arrive. Exceptions are set out in art. 38 of the Polish Consumer Rights Act.';

  @override
  String get termsComplaintTitle => 'Complaints';

  @override
  String get termsComplaintBody =>
      'The seller is liable for conformity of the goods with the contract for 2 years from delivery. A complaint can be sent by e-mail or post. The answer comes within 14 days.';

  @override
  String get guestFullNameLabel => 'Full name';

  @override
  String get validationFullName => 'Enter your first and last name';

  @override
  String get requiredFieldsLegend => '* required field';

  @override
  String get voucherReveal => 'Have a discount code?';

  @override
  String get accountOfferTitle => 'Create an account';

  @override
  String get accountOfferBenefits =>
      'With an account you see the history of your next orders and save your address so you do not type it again. This order will not appear in that history.';

  @override
  String get accountOfferButton => 'Create account';

  @override
  String get accountCreatedMessage => 'Your account has been created.';

  @override
  String get accountOfferBenefitsWithOrder =>
      'With an account you see this order and the next ones, and your address is saved so you do not type it again.';

  @override
  String get accountCreatedWithOrderMessage =>
      'Your account has been created. This order is already in your history.';
}
