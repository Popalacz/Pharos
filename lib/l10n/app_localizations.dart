import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pl'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Pharos'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @wishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishlist;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get addToCart;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get outOfStock;

  /// No description provided for @orderSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success!'**
  String get orderSuccess;

  /// No description provided for @tracking.
  ///
  /// In en, this message translates to:
  /// **'Tracking'**
  String get tracking;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @openingHours.
  ///
  /// In en, this message translates to:
  /// **'OPENING HOURS'**
  String get openingHours;

  /// No description provided for @followUs.
  ///
  /// In en, this message translates to:
  /// **'FOLLOW US'**
  String get followUs;

  /// No description provided for @officialMobileApp.
  ///
  /// In en, this message translates to:
  /// **'Official mobile app'**
  String get officialMobileApp;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again later.'**
  String get unexpectedError;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'MAINTENANCE BREAK'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceMessage.
  ///
  /// In en, this message translates to:
  /// **'We are improving our store to make shopping even better. Please check back soon!'**
  String get maintenanceMessage;

  /// No description provided for @checkAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get checkAgain;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'UPDATE REQUIRED'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Your app version is outdated. Download the latest version from the official store to continue shopping.'**
  String get updateRequiredMessage;

  /// No description provided for @downloadUpdate.
  ///
  /// In en, this message translates to:
  /// **'Download update'**
  String get downloadUpdate;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'MY PROFILE'**
  String get myProfile;

  /// No description provided for @drawerTagline.
  ///
  /// In en, this message translates to:
  /// **'Premium E-commerce Experience'**
  String get drawerTagline;

  /// No description provided for @drawerHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get drawerHome;

  /// No description provided for @drawerCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get drawerCategories;

  /// No description provided for @drawerLanguageCurrency.
  ///
  /// In en, this message translates to:
  /// **'Language & Currency'**
  String get drawerLanguageCurrency;

  /// No description provided for @drawerRefreshStore.
  ///
  /// In en, this message translates to:
  /// **'Refresh store'**
  String get drawerRefreshStore;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get calendar;

  /// No description provided for @calendarUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Calendar is currently unavailable.'**
  String get calendarUnavailable;

  /// No description provided for @calendarLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load calendar.'**
  String get calendarLoadError;

  /// No description provided for @calendarOpenExternal.
  ///
  /// In en, this message translates to:
  /// **'Open calendar in browser'**
  String get calendarOpenExternal;

  /// No description provided for @calendarWebMessage.
  ///
  /// In en, this message translates to:
  /// **'The events calendar opens in a new browser tab.'**
  String get calendarWebMessage;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @openInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get openInMaps;

  /// No description provided for @orderStatusUpdating.
  ///
  /// In en, this message translates to:
  /// **'Updating...'**
  String get orderStatusUpdating;

  /// No description provided for @yourCart.
  ///
  /// In en, this message translates to:
  /// **'Your Cart'**
  String get yourCart;

  /// No description provided for @cartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmpty;

  /// No description provided for @contactUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Contact details are currently unavailable.'**
  String get contactUnavailable;

  /// No description provided for @yourPromoCode.
  ///
  /// In en, this message translates to:
  /// **'YOUR PROMO CODE:'**
  String get yourPromoCode;

  /// No description provided for @finishShopping.
  ///
  /// In en, this message translates to:
  /// **'Complete your purchase!'**
  String get finishShopping;

  /// No description provided for @cartRecoveryMessage.
  ///
  /// In en, this message translates to:
  /// **'Items worth {price} are waiting in your cart'**
  String cartRecoveryMessage(Object price);

  /// No description provided for @recentlyViewed.
  ///
  /// In en, this message translates to:
  /// **'Recently viewed'**
  String get recentlyViewed;

  /// No description provided for @syncErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Pharos API Sync Error'**
  String get syncErrorTitle;

  /// No description provided for @syncErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get syncErrorMessage;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @cartEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'It looks like you haven\'t chosen anything yet. Your dream products are waiting!'**
  String get cartEmptyMessage;

  /// No description provided for @startShopping.
  ///
  /// In en, this message translates to:
  /// **'Start shopping'**
  String get startShopping;

  /// No description provided for @freeShippingUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Free shipping unlocked!'**
  String get freeShippingUnlocked;

  /// No description provided for @freeShippingMissing.
  ///
  /// In en, this message translates to:
  /// **'You\'re {price} away from free shipping'**
  String freeShippingMissing(Object price);

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @shipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get shipping;

  /// No description provided for @checkoutButton.
  ///
  /// In en, this message translates to:
  /// **'Proceed to checkout'**
  String get checkoutButton;

  /// No description provided for @voucherLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount code'**
  String get voucherLabel;

  /// No description provided for @voucherApplied.
  ///
  /// In en, this message translates to:
  /// **'Discount code applied'**
  String get voucherApplied;

  /// No description provided for @removedFromCart.
  ///
  /// In en, this message translates to:
  /// **'Removed from cart'**
  String get removedFromCart;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @productsTotal.
  ///
  /// In en, this message translates to:
  /// **'Products total'**
  String get productsTotal;

  /// No description provided for @addressSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Address saved successfully'**
  String get addressSavedSuccess;

  /// No description provided for @newAddress.
  ///
  /// In en, this message translates to:
  /// **'New address'**
  String get newAddress;

  /// No description provided for @editAddress.
  ///
  /// In en, this message translates to:
  /// **'Edit address'**
  String get editAddress;

  /// No description provided for @saveAddressButton.
  ///
  /// In en, this message translates to:
  /// **'Save address'**
  String get saveAddressButton;

  /// No description provided for @chooseAddress.
  ///
  /// In en, this message translates to:
  /// **'Choose address'**
  String get chooseAddress;

  /// No description provided for @addNewAddressButton.
  ///
  /// In en, this message translates to:
  /// **'Add new address'**
  String get addNewAddressButton;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'EDIT PROFILE'**
  String get editProfileTitle;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @saveChangesButton.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChangesButton;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated!'**
  String get profileUpdated;

  /// No description provided for @myAddressesTitle.
  ///
  /// In en, this message translates to:
  /// **'MY ADDRESSES'**
  String get myAddressesTitle;

  /// No description provided for @noSavedAddresses.
  ///
  /// In en, this message translates to:
  /// **'You have no saved addresses yet'**
  String get noSavedAddresses;

  /// No description provided for @deleteAddress.
  ///
  /// In en, this message translates to:
  /// **'Delete address'**
  String get deleteAddress;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @regionalSettings.
  ///
  /// In en, this message translates to:
  /// **'Regional settings'**
  String get regionalSettings;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'CATEGORIES'**
  String get categoriesTitle;

  /// No description provided for @wishlistTitle.
  ///
  /// In en, this message translates to:
  /// **'FAVORITES'**
  String get wishlistTitle;

  /// No description provided for @wishlistEmpty.
  ///
  /// In en, this message translates to:
  /// **'YOUR LIST IS EMPTY'**
  String get wishlistEmpty;

  /// No description provided for @startDiscovering.
  ///
  /// In en, this message translates to:
  /// **'Start exploring'**
  String get startDiscovering;

  /// No description provided for @orderSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'SUCCESS!'**
  String get orderSuccessTitle;

  /// No description provided for @orderValue.
  ///
  /// In en, this message translates to:
  /// **'ORDER VALUE'**
  String get orderValue;

  /// No description provided for @continueShopping.
  ///
  /// In en, this message translates to:
  /// **'Continue shopping'**
  String get continueShopping;

  /// No description provided for @warehouseMarker.
  ///
  /// In en, this message translates to:
  /// **'Pharos warehouse'**
  String get warehouseMarker;

  /// No description provided for @yourAddressMarker.
  ///
  /// In en, this message translates to:
  /// **'Your address'**
  String get yourAddressMarker;

  /// No description provided for @courierMarker.
  ///
  /// In en, this message translates to:
  /// **'Pharos courier'**
  String get courierMarker;

  /// No description provided for @trackingPlacedTitle.
  ///
  /// In en, this message translates to:
  /// **'ORDER PLACED'**
  String get trackingPlacedTitle;

  /// No description provided for @trackingPlacedDesc.
  ///
  /// In en, this message translates to:
  /// **'We have received your order.'**
  String get trackingPlacedDesc;

  /// No description provided for @trackingPreparingTitle.
  ///
  /// In en, this message translates to:
  /// **'BEING PREPARED'**
  String get trackingPreparingTitle;

  /// No description provided for @trackingPreparingDesc.
  ///
  /// In en, this message translates to:
  /// **'Your products are being packed.'**
  String get trackingPreparingDesc;

  /// No description provided for @trackingShippedTitle.
  ///
  /// In en, this message translates to:
  /// **'ON THE WAY'**
  String get trackingShippedTitle;

  /// No description provided for @trackingShippedDesc.
  ///
  /// In en, this message translates to:
  /// **'The courier has picked up the parcel.'**
  String get trackingShippedDesc;

  /// No description provided for @trackingDeliveredTitle.
  ///
  /// In en, this message translates to:
  /// **'DELIVERED'**
  String get trackingDeliveredTitle;

  /// No description provided for @trackingDeliveredDesc.
  ///
  /// In en, this message translates to:
  /// **'Your order has arrived!'**
  String get trackingDeliveredDesc;

  /// No description provided for @orderStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'ORDER STATUS'**
  String get orderStatusTitle;

  /// No description provided for @fulfillmentHistory.
  ///
  /// In en, this message translates to:
  /// **'FULFILLMENT HISTORY'**
  String get fulfillmentHistory;

  /// No description provided for @referenceLabel.
  ///
  /// In en, this message translates to:
  /// **'REFERENCE'**
  String get referenceLabel;

  /// No description provided for @rateProductsQuestion.
  ///
  /// In en, this message translates to:
  /// **'HOW DO YOU RATE THE PRODUCTS?'**
  String get rateProductsQuestion;

  /// No description provided for @addReviewButton.
  ///
  /// In en, this message translates to:
  /// **'Add review'**
  String get addReviewButton;

  /// No description provided for @technicalHelp.
  ///
  /// In en, this message translates to:
  /// **'TECHNICAL SUPPORT'**
  String get technicalHelp;

  /// No description provided for @askQuestionButton.
  ///
  /// In en, this message translates to:
  /// **'Ask a question'**
  String get askQuestionButton;

  /// No description provided for @recentSearches.
  ///
  /// In en, this message translates to:
  /// **'RECENT SEARCHES'**
  String get recentSearches;

  /// No description provided for @clearLabel.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearLabel;

  /// No description provided for @suggestions.
  ///
  /// In en, this message translates to:
  /// **'SUGGESTIONS'**
  String get suggestions;

  /// No description provided for @profileHeading.
  ///
  /// In en, this message translates to:
  /// **'YOUR PHAROS PROFILE'**
  String get profileHeading;

  /// No description provided for @loginOrRegister.
  ///
  /// In en, this message translates to:
  /// **'Log in or create an account'**
  String get loginOrRegister;

  /// No description provided for @orderHistory.
  ///
  /// In en, this message translates to:
  /// **'ORDER HISTORY'**
  String get orderHistory;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT SETTINGS'**
  String get accountSettings;

  /// No description provided for @languageCurrency.
  ///
  /// In en, this message translates to:
  /// **'Language & Currency'**
  String get languageCurrency;

  /// No description provided for @languageCurrencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change regional settings'**
  String get languageCurrencySubtitle;

  /// No description provided for @myData.
  ///
  /// In en, this message translates to:
  /// **'My details'**
  String get myData;

  /// No description provided for @myDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Edit your profile information'**
  String get myDataSubtitle;

  /// No description provided for @myAddresses.
  ///
  /// In en, this message translates to:
  /// **'My addresses'**
  String get myAddresses;

  /// No description provided for @myAddressesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage delivery addresses'**
  String get myAddressesSubtitle;

  /// No description provided for @noOrderHistory.
  ///
  /// In en, this message translates to:
  /// **'No order history'**
  String get noOrderHistory;

  /// No description provided for @scanProduct.
  ///
  /// In en, this message translates to:
  /// **'SCAN PRODUCT'**
  String get scanProduct;

  /// No description provided for @scanHint.
  ///
  /// In en, this message translates to:
  /// **'Place the barcode inside the frame'**
  String get scanHint;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @reviewHeading.
  ///
  /// In en, this message translates to:
  /// **'YOUR OPINION MATTERS TO US'**
  String get reviewHeading;

  /// No description provided for @submitReview.
  ///
  /// In en, this message translates to:
  /// **'Submit review'**
  String get submitReview;

  /// No description provided for @reviewThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your review!'**
  String get reviewThanks;

  /// No description provided for @rateProduct.
  ///
  /// In en, this message translates to:
  /// **'Rate product'**
  String get rateProduct;

  /// No description provided for @addButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addButton;

  /// No description provided for @buyOnOrder.
  ///
  /// In en, this message translates to:
  /// **'Buy on order'**
  String get buyOnOrder;

  /// No description provided for @addToCartUpper.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get addToCartUpper;

  /// No description provided for @addedOnOrder.
  ///
  /// In en, this message translates to:
  /// **'Product added (on order)'**
  String get addedOnOrder;

  /// No description provided for @addedToCart.
  ///
  /// In en, this message translates to:
  /// **'Added to cart'**
  String get addedToCart;

  /// No description provided for @cartUpper.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cartUpper;

  /// No description provided for @notifyAvailability.
  ///
  /// In en, this message translates to:
  /// **'Notify me when available'**
  String get notifyAvailability;

  /// No description provided for @notifySaved.
  ///
  /// In en, this message translates to:
  /// **'You will be notified when it is available!'**
  String get notifySaved;

  /// No description provided for @productUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Product unavailable'**
  String get productUnavailable;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'PHAROS ACCOUNT'**
  String get loginTitle;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginButton;

  /// No description provided for @orSeparator.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get orSeparator;

  /// No description provided for @registerButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerButton;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get chooseLanguage;

  /// No description provided for @chooseCurrency.
  ///
  /// In en, this message translates to:
  /// **'Choose currency'**
  String get chooseCurrency;

  /// No description provided for @filtering.
  ///
  /// In en, this message translates to:
  /// **'FILTERS'**
  String get filtering;

  /// No description provided for @clearUpper.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearUpper;

  /// No description provided for @showResults.
  ///
  /// In en, this message translates to:
  /// **'Show results'**
  String get showResults;

  /// No description provided for @catalogFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the catalog'**
  String get catalogFetchFailed;

  /// No description provided for @tryAgainSentence.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgainSentence;

  /// No description provided for @favoritesAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to favorites'**
  String get favoritesAdded;

  /// No description provided for @favoritesRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from favorites'**
  String get favoritesRemoved;

  /// No description provided for @noProductsTitle.
  ///
  /// In en, this message translates to:
  /// **'NO PRODUCTS'**
  String get noProductsTitle;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResults;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @a11yBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get a11yBack;

  /// No description provided for @a11yClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get a11yClose;

  /// No description provided for @a11yRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get a11yRemove;

  /// No description provided for @a11yAddToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get a11yAddToFavorites;

  /// No description provided for @a11yRemoveFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get a11yRemoveFromFavorites;

  /// No description provided for @a11yEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get a11yEdit;

  /// No description provided for @a11yShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get a11yShowPassword;

  /// No description provided for @a11yHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get a11yHidePassword;

  /// No description provided for @a11yScanBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan barcode'**
  String get a11yScanBarcode;

  /// No description provided for @a11yFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get a11yFilters;

  /// No description provided for @a11yIncreaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Increase quantity'**
  String get a11yIncreaseQuantity;

  /// No description provided for @a11yDecreaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Decrease quantity'**
  String get a11yDecreaseQuantity;

  /// No description provided for @a11yOpenMenu.
  ///
  /// In en, this message translates to:
  /// **'Open menu'**
  String get a11yOpenMenu;

  /// No description provided for @deleteAddressConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the address \"{alias}\"?'**
  String deleteAddressConfirm(String alias);

  /// No description provided for @searchFor.
  ///
  /// In en, this message translates to:
  /// **'Search for \"{query}\"'**
  String searchFor(String query);

  /// No description provided for @a11yLogout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get a11yLogout;

  /// No description provided for @a11yRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get a11yRefresh;

  /// No description provided for @a11yVoiceSearch.
  ///
  /// In en, this message translates to:
  /// **'Voice search'**
  String get a11yVoiceSearch;

  /// No description provided for @a11yApplyVoucher.
  ///
  /// In en, this message translates to:
  /// **'Apply discount code'**
  String get a11yApplyVoucher;

  /// No description provided for @a11yRateStars.
  ///
  /// In en, this message translates to:
  /// **'Rate {count} out of 5'**
  String a11yRateStars(int count);

  /// No description provided for @galleryImageLabel.
  ///
  /// In en, this message translates to:
  /// **'Image {index} of {total}'**
  String galleryImageLabel(int index, int total);

  /// No description provided for @addedProduct.
  ///
  /// In en, this message translates to:
  /// **'Added: {name}'**
  String addedProduct(String name);

  /// No description provided for @currencyRecalcInfo.
  ///
  /// In en, this message translates to:
  /// **'Product prices will be converted automatically at the current rate in your store.'**
  String get currencyRecalcInfo;

  /// No description provided for @noSavedAddressesDot.
  ///
  /// In en, this message translates to:
  /// **'You have no saved addresses yet.'**
  String get noSavedAddressesDot;

  /// No description provided for @listening.
  ///
  /// In en, this message translates to:
  /// **'LISTENING...'**
  String get listening;

  /// No description provided for @searchInStore.
  ///
  /// In en, this message translates to:
  /// **'Search in {store}...'**
  String searchInStore(String store);

  /// No description provided for @orderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order #{reference}'**
  String orderNumber(String reference);

  /// No description provided for @reviewPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Write something more...'**
  String get reviewPlaceholder;

  /// No description provided for @reviewSendError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while submitting your review.'**
  String get reviewSendError;

  /// No description provided for @reviewsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error while loading reviews.'**
  String get reviewsLoadError;

  /// No description provided for @reviewsFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load reviews.'**
  String get reviewsFetchFailed;

  /// No description provided for @noReviews.
  ///
  /// In en, this message translates to:
  /// **'No reviews for this product yet.'**
  String get noReviews;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewTitle;

  /// No description provided for @checkoutScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Order checkout'**
  String get checkoutScreenTitle;

  /// No description provided for @processingOrder.
  ///
  /// In en, this message translates to:
  /// **'Processing your order...'**
  String get processingOrder;

  /// No description provided for @doNotCloseApp.
  ///
  /// In en, this message translates to:
  /// **'Please do not close the app'**
  String get doNotCloseApp;

  /// No description provided for @deliveryAddressHeader.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get deliveryAddressHeader;

  /// No description provided for @deliveryMethodHeader.
  ///
  /// In en, this message translates to:
  /// **'Delivery method'**
  String get deliveryMethodHeader;

  /// No description provided for @noDeliveryMethods.
  ///
  /// In en, this message translates to:
  /// **'No delivery methods for this cart.'**
  String get noDeliveryMethods;

  /// No description provided for @noPaymentMethods.
  ///
  /// In en, this message translates to:
  /// **'No payment methods for this cart.'**
  String get noPaymentMethods;

  /// No description provided for @haveAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccountQuestion;

  /// No description provided for @guestCheckoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Guest checkout'**
  String get guestCheckoutTitle;

  /// No description provided for @whereToShip.
  ///
  /// In en, this message translates to:
  /// **'Where should we send your parcel?'**
  String get whereToShip;

  /// No description provided for @tapToChooseAddress.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose an address'**
  String get tapToChooseAddress;

  /// No description provided for @tapToAddShippingData.
  ///
  /// In en, this message translates to:
  /// **'Tap to add shipping details'**
  String get tapToAddShippingData;

  /// No description provided for @enterVoucherCode.
  ///
  /// In en, this message translates to:
  /// **'Enter a discount code.'**
  String get enterVoucherCode;

  /// No description provided for @addProductsBeforeVoucher.
  ///
  /// In en, this message translates to:
  /// **'Add products to your cart before using a discount code.'**
  String get addProductsBeforeVoucher;

  /// No description provided for @voucherAppliedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Discount code applied successfully!'**
  String get voucherAppliedSuccess;

  /// No description provided for @nextDelivery.
  ///
  /// In en, this message translates to:
  /// **'Next: delivery'**
  String get nextDelivery;

  /// No description provided for @nextPayment.
  ///
  /// In en, this message translates to:
  /// **'Next: payment'**
  String get nextPayment;

  /// No description provided for @chooseAddressCta.
  ///
  /// In en, this message translates to:
  /// **'Choose address'**
  String get chooseAddressCta;

  /// No description provided for @completeDetailsCta.
  ///
  /// In en, this message translates to:
  /// **'Complete your details'**
  String get completeDetailsCta;

  /// No description provided for @chooseDeliveryCta.
  ///
  /// In en, this message translates to:
  /// **'Choose delivery'**
  String get chooseDeliveryCta;

  /// No description provided for @choosePaymentCta.
  ///
  /// In en, this message translates to:
  /// **'Choose payment'**
  String get choosePaymentCta;

  /// No description provided for @missingCartItems.
  ///
  /// In en, this message translates to:
  /// **'products in the cart'**
  String get missingCartItems;

  /// No description provided for @missingSyncedCart.
  ///
  /// In en, this message translates to:
  /// **'a synced cart'**
  String get missingSyncedCart;

  /// No description provided for @missingDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'a delivery address'**
  String get missingDeliveryAddress;

  /// No description provided for @missingDeliveryMethod.
  ///
  /// In en, this message translates to:
  /// **'a delivery method'**
  String get missingDeliveryMethod;

  /// No description provided for @missingPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'a payment method'**
  String get missingPaymentMethod;

  /// No description provided for @biometricCancelled.
  ///
  /// In en, this message translates to:
  /// **'Identity verification cancelled. The order was not placed.'**
  String get biometricCancelled;

  /// No description provided for @cartVerifyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not verify the cart.'**
  String get cartVerifyFailed;

  /// No description provided for @cartNotSynced.
  ///
  /// In en, this message translates to:
  /// **'The cart was not synced with the server.'**
  String get cartNotSynced;

  /// No description provided for @orderRejected.
  ///
  /// In en, this message translates to:
  /// **'The server rejected the order.'**
  String get orderRejected;

  /// No description provided for @orderFallbackRef.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get orderFallbackRef;

  /// No description provided for @guestEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get guestEmailLabel;

  /// No description provided for @guestStreetLabel.
  ///
  /// In en, this message translates to:
  /// **'Street and number'**
  String get guestStreetLabel;

  /// No description provided for @guestPostcodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Postal code'**
  String get guestPostcodeLabel;

  /// No description provided for @guestCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get guestCityLabel;

  /// No description provided for @guestPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get guestPhoneLabel;

  /// No description provided for @shippingFree.
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get shippingFree;

  /// No description provided for @carriersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load delivery methods.'**
  String get carriersLoadFailed;

  /// No description provided for @paymentsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load payment methods.'**
  String get paymentsLoadFailed;

  /// No description provided for @stepDone.
  ///
  /// In en, this message translates to:
  /// **'completed'**
  String get stepDone;

  /// No description provided for @stepCurrent.
  ///
  /// In en, this message translates to:
  /// **'current'**
  String get stepCurrent;

  /// No description provided for @stepTodo.
  ///
  /// In en, this message translates to:
  /// **'to do'**
  String get stepTodo;

  /// No description provided for @voucherHint.
  ///
  /// In en, this message translates to:
  /// **'Enter code...'**
  String get voucherHint;

  /// No description provided for @voucherUseButton.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get voucherUseButton;

  /// No description provided for @payAmount.
  ///
  /// In en, this message translates to:
  /// **'ORDER AND PAY {amount}'**
  String payAmount(String amount);

  /// No description provided for @checkoutLegalNotice.
  ///
  /// In en, this message translates to:
  /// **'By placing the order you confirm that you have read the store terms and privacy policy. You have 14 days to withdraw from the contract without giving a reason.'**
  String get checkoutLegalNotice;

  /// No description provided for @legalTermsLink.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get legalTermsLink;

  /// No description provided for @legalPrivacyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get legalPrivacyLink;

  /// No description provided for @legalWithdrawalLink.
  ///
  /// In en, this message translates to:
  /// **'Right of withdrawal'**
  String get legalWithdrawalLink;

  /// No description provided for @consentTitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics and error reports'**
  String get consentTitle;

  /// No description provided for @consentBody.
  ///
  /// In en, this message translates to:
  /// **'With your consent the app sends usage statistics and error reports (Google Firebase) so the store can improve it. Without consent we send nothing. You can change your choice in your profile at any time.'**
  String get consentBody;

  /// No description provided for @consentAccept.
  ///
  /// In en, this message translates to:
  /// **'I agree'**
  String get consentAccept;

  /// No description provided for @consentDecline.
  ///
  /// In en, this message translates to:
  /// **'I do not agree'**
  String get consentDecline;

  /// No description provided for @consentSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get consentSettingTitle;

  /// No description provided for @consentSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics and error reports'**
  String get consentSettingSubtitle;

  /// No description provided for @missingFieldsMessage.
  ///
  /// In en, this message translates to:
  /// **'Missing: {fields}.'**
  String missingFieldsMessage(String fields);

  /// No description provided for @stepSemanticsLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {index} of {total}: {label}, {state}'**
  String stepSemanticsLabel(int index, int total, String label, String state);

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String validationRequired(String field);

  /// No description provided for @validationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid e-mail address'**
  String get validationEmailInvalid;

  /// No description provided for @checkoutWithdrawalShort.
  ///
  /// In en, this message translates to:
  /// **'You have 14 days to withdraw from the contract.'**
  String get checkoutWithdrawalShort;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{At least {count} character} other{At least {count} characters}}'**
  String passwordHint(int count);

  /// No description provided for @validationMinChars.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{field} must have at least {count} character} other{{field} must have at least {count} characters}}'**
  String validationMinChars(String field, int count);

  /// No description provided for @validationInvalidChars.
  ///
  /// In en, this message translates to:
  /// **'{field} contains invalid characters'**
  String validationInvalidChars(String field);

  /// No description provided for @validationTooShort.
  ///
  /// In en, this message translates to:
  /// **'{field} is too short'**
  String validationTooShort(String field);

  /// No description provided for @validationPostcodeFormat.
  ///
  /// In en, this message translates to:
  /// **'{field} must be in the format 00-000'**
  String validationPostcodeFormat(String field);

  /// No description provided for @validationPhoneFormat.
  ///
  /// In en, this message translates to:
  /// **'{field} has an invalid format'**
  String validationPhoneFormat(String field);

  /// No description provided for @validationPhoneDigits.
  ///
  /// In en, this message translates to:
  /// **'{field} must contain at least 9 digits'**
  String validationPhoneDigits(String field);

  /// No description provided for @addressAliasLabel.
  ///
  /// In en, this message translates to:
  /// **'Address name'**
  String get addressAliasLabel;

  /// No description provided for @reviewCommentLabel.
  ///
  /// In en, this message translates to:
  /// **'Review text'**
  String get reviewCommentLabel;

  /// No description provided for @categoriesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories.'**
  String get categoriesLoadFailed;

  /// No description provided for @categoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories to display.'**
  String get categoriesEmpty;

  /// No description provided for @regionalSettingsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No languages or currencies are configured in the store.'**
  String get regionalSettingsEmpty;

  /// No description provided for @reviewLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Log in to add a review.'**
  String get reviewLoginRequired;

  /// No description provided for @profileGuestPrompt.
  ///
  /// In en, this message translates to:
  /// **'Log in to track orders and use the full app.'**
  String get profileGuestPrompt;

  /// No description provided for @appearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @appearanceSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get appearanceSystem;

  /// No description provided for @appearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appearanceLight;

  /// No description provided for @appearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceDark;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeGreetingGuest.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get homeGreetingGuest;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'What are you looking for?'**
  String get homeSearchHint;

  /// No description provided for @placeOrderWithObligation.
  ///
  /// In en, this message translates to:
  /// **'Place order with obligation to pay'**
  String get placeOrderWithObligation;

  /// No description provided for @amountDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount due'**
  String get amountDueLabel;

  /// No description provided for @amountDueHint.
  ///
  /// In en, this message translates to:
  /// **'incl. VAT and delivery'**
  String get amountDueHint;

  /// No description provided for @errorPrefix.
  ///
  /// In en, this message translates to:
  /// **'Error:'**
  String get errorPrefix;

  /// No description provided for @catalogEmptyCategory.
  ///
  /// In en, this message translates to:
  /// **'There are no products available in this category right now. Please check back soon!'**
  String get catalogEmptyCategory;

  /// No description provided for @catalogNoResultsForQuery.
  ///
  /// In en, this message translates to:
  /// **'No products found for “{query}”.'**
  String catalogNoResultsForQuery(String query);

  /// No description provided for @wishlistEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Save the products you like to come back to them at any time.'**
  String get wishlistEmptyHint;

  /// No description provided for @orderPlacedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your order #{reference} has been accepted for processing.'**
  String orderPlacedMessage(String reference);

  /// No description provided for @orderConfirmationEmailSent.
  ///
  /// In en, this message translates to:
  /// **'We have sent the confirmation to your email address.'**
  String get orderConfirmationEmailSent;

  /// No description provided for @searchStartTyping.
  ///
  /// In en, this message translates to:
  /// **'Start typing to find products'**
  String get searchStartTyping;

  /// No description provided for @searchNoResultsForQuery.
  ///
  /// In en, this message translates to:
  /// **'We could not find products matching \"{query}\"'**
  String searchNoResultsForQuery(String query);

  /// No description provided for @productBadgeOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get productBadgeOriginal;

  /// No description provided for @productBadgeFastShipping.
  ///
  /// In en, this message translates to:
  /// **'Fast shipping'**
  String get productBadgeFastShipping;

  /// No description provided for @productBadgeLastItems.
  ///
  /// In en, this message translates to:
  /// **'Last items'**
  String get productBadgeLastItems;

  /// No description provided for @productDetailReference.
  ///
  /// In en, this message translates to:
  /// **'Reference no.'**
  String get productDetailReference;

  /// No description provided for @productDetailAvailability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get productDetailAvailability;

  /// No description provided for @productDetailInStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get productDetailInStock;

  /// No description provided for @productDetailOnOrder.
  ///
  /// In en, this message translates to:
  /// **'On order'**
  String get productDetailOnOrder;

  /// No description provided for @productDetailMinimumQuantity.
  ///
  /// In en, this message translates to:
  /// **'Minimum quantity'**
  String get productDetailMinimumQuantity;

  /// No description provided for @productCardBadgeOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'OUT'**
  String get productCardBadgeOutOfStock;

  /// No description provided for @productCardBadgeOnOrder.
  ///
  /// In en, this message translates to:
  /// **'ON ORDER'**
  String get productCardBadgeOnOrder;

  /// No description provided for @productCardBadgeLast.
  ///
  /// In en, this message translates to:
  /// **'LAST'**
  String get productCardBadgeLast;

  /// No description provided for @customerReviewsHeading.
  ///
  /// In en, this message translates to:
  /// **'CUSTOMER REVIEWS'**
  String get customerReviewsHeading;

  /// No description provided for @trackingFeedbackHint.
  ///
  /// In en, this message translates to:
  /// **'Your feedback helps us build Pharos.'**
  String get trackingFeedbackHint;

  /// No description provided for @reviewFormIntro.
  ///
  /// In en, this message translates to:
  /// **'Share your experience with other customers.'**
  String get reviewFormIntro;

  /// No description provided for @ratingExcellent.
  ///
  /// In en, this message translates to:
  /// **'AMAZING!'**
  String get ratingExcellent;

  /// No description provided for @ratingVeryGood.
  ///
  /// In en, this message translates to:
  /// **'VERY GOOD'**
  String get ratingVeryGood;

  /// No description provided for @ratingOkay.
  ///
  /// In en, this message translates to:
  /// **'OKAY'**
  String get ratingOkay;

  /// No description provided for @ratingPoor.
  ///
  /// In en, this message translates to:
  /// **'POOR'**
  String get ratingPoor;

  /// No description provided for @ratingVeryPoor.
  ///
  /// In en, this message translates to:
  /// **'VERY POOR'**
  String get ratingVeryPoor;

  /// No description provided for @loginFailedFallback.
  ///
  /// In en, this message translates to:
  /// **'Could not log in. Check your email and password.'**
  String get loginFailedFallback;

  /// No description provided for @registerFailedFallback.
  ///
  /// In en, this message translates to:
  /// **'Could not create the account. Check the entered data.'**
  String get registerFailedFallback;

  /// No description provided for @profileUpdateFailedFallback.
  ///
  /// In en, this message translates to:
  /// **'Could not update the profile. Check the entered data.'**
  String get profileUpdateFailedFallback;

  /// No description provided for @addressSaveFailedFallback.
  ///
  /// In en, this message translates to:
  /// **'Could not save the address. Check the entered data.'**
  String get addressSaveFailedFallback;

  /// No description provided for @checkoutErrorIncompleteAddress.
  ///
  /// In en, this message translates to:
  /// **'Complete a valid delivery address.'**
  String get checkoutErrorIncompleteAddress;

  /// No description provided for @checkoutErrorNoShippingMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose a delivery method.'**
  String get checkoutErrorNoShippingMethod;

  /// No description provided for @checkoutErrorNoPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose a payment method.'**
  String get checkoutErrorNoPaymentMethod;

  /// No description provided for @checkoutErrorIncompleteSteps.
  ///
  /// In en, this message translates to:
  /// **'Complete all checkout steps.'**
  String get checkoutErrorIncompleteSteps;

  /// No description provided for @checkoutErrorCartChanged.
  ///
  /// In en, this message translates to:
  /// **'Prices or availability of products have changed. Check your cart.'**
  String get checkoutErrorCartChanged;

  /// No description provided for @voucherRejected.
  ///
  /// In en, this message translates to:
  /// **'The code could not be applied.'**
  String get voucherRejected;

  /// No description provided for @googleLoginInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in was interrupted or the configuration is incorrect.'**
  String get googleLoginInterrupted;

  /// No description provided for @googleLoginUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred during Google sign-in.'**
  String get googleLoginUnexpected;

  /// No description provided for @biometricReason.
  ///
  /// In en, this message translates to:
  /// **'Confirm your identity with fingerprint, Face ID or the device PIN'**
  String get biometricReason;

  /// No description provided for @remindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Replacement reminders'**
  String get remindersTitle;

  /// No description provided for @remindersTileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Products that wear out and need replacing'**
  String get remindersTileSubtitle;

  /// No description provided for @remindersTileDueSoon.
  ///
  /// In en, this message translates to:
  /// **'Due for replacement soon: {count}'**
  String remindersTileDueSoon(int count);

  /// No description provided for @remindersEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have no reminders yet. They appear after you buy products with a set replacement time, such as water filters.'**
  String get remindersEmpty;

  /// No description provided for @remindersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load reminders.'**
  String get remindersLoadError;

  /// No description provided for @reminderDueIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Replace today} =1{Replace tomorrow} other{Replace in {days} days}}'**
  String reminderDueIn(int days);

  /// No description provided for @reminderOverdue.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Overdue by 1 day} other{Overdue by {days} days}}'**
  String reminderOverdue(int days);

  /// No description provided for @reminderLastPurchase.
  ///
  /// In en, this message translates to:
  /// **'Last purchase: {date}'**
  String reminderLastPurchase(String date);

  /// No description provided for @reminderBuyAgain.
  ///
  /// In en, this message translates to:
  /// **'Buy again'**
  String get reminderBuyAgain;

  /// No description provided for @reminderNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to replace a product'**
  String get reminderNotificationTitle;

  /// No description provided for @reminderNotificationSoon.
  ///
  /// In en, this message translates to:
  /// **'The replacement date is coming up: {name}'**
  String reminderNotificationSoon(String name);

  /// No description provided for @reminderNotificationToday.
  ///
  /// In en, this message translates to:
  /// **'Today is the replacement date: {name}'**
  String reminderNotificationToday(String name);

  /// No description provided for @legalTemplateNotice.
  ///
  /// In en, this message translates to:
  /// **'Template document. The seller has to review and complete it before the store goes live.'**
  String get legalTemplateNotice;

  /// No description provided for @legalControllerMissing.
  ///
  /// In en, this message translates to:
  /// **'The seller details have not been provided yet.'**
  String get legalControllerMissing;

  /// No description provided for @privacyControllerTitle.
  ///
  /// In en, this message translates to:
  /// **'Data controller'**
  String get privacyControllerTitle;

  /// No description provided for @privacyDataTitle.
  ///
  /// In en, this message translates to:
  /// **'What data we collect'**
  String get privacyDataTitle;

  /// No description provided for @privacyDataBody.
  ///
  /// In en, this message translates to:
  /// **'For an order: e-mail address, first and last name, delivery address and phone number. With an account also a password and the order history. After you consent: usage statistics and crash reports.'**
  String get privacyDataBody;

  /// No description provided for @privacyPurposeTitle.
  ///
  /// In en, this message translates to:
  /// **'Purposes and legal bases'**
  String get privacyPurposeTitle;

  /// No description provided for @privacyPurposeBody.
  ///
  /// In en, this message translates to:
  /// **'Order fulfilment and account: performance of a contract (art. 6(1)(b) GDPR). Accounting: legal obligation (c). Defence against claims: legitimate interest (f). Analytics and crash reports: consent (a). Providing data is voluntary, but an order cannot be placed without it. No automated decisions are made.'**
  String get privacyPurposeBody;

  /// No description provided for @privacyRecipientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Who receives the data'**
  String get privacyRecipientsTitle;

  /// No description provided for @privacyRecipientsBody.
  ///
  /// In en, this message translates to:
  /// **'The delivery company, the IT providers of the store and Google (sign-in, notifications, address suggestions and, after consent, analytics). The map on the contact screen loads images from OpenStreetMap servers, which see the IP address of the device. Google may process data outside the European Economic Area under chapter V of the GDPR.'**
  String get privacyRecipientsBody;

  /// No description provided for @privacyRetentionTitle.
  ///
  /// In en, this message translates to:
  /// **'How long we keep the data'**
  String get privacyRetentionTitle;

  /// No description provided for @privacyRetentionBody.
  ///
  /// In en, this message translates to:
  /// **'Account data until the account is deleted, order data for the period required by tax law and limitation of claims, analytics data until consent is withdrawn or the retention period of the service ends.'**
  String get privacyRetentionBody;

  /// No description provided for @privacyRightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your rights'**
  String get privacyRightsTitle;

  /// No description provided for @privacyRightsBody.
  ///
  /// In en, this message translates to:
  /// **'You may request access, rectification, erasure, restriction and portability of your data and object to processing. You can withdraw consent at any time in the profile, without affecting earlier processing. You may lodge a complaint with the President of the Personal Data Protection Office. To delete the account or get a copy of your data, contact the seller.'**
  String get privacyRightsBody;

  /// No description provided for @termsSellerTitle.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get termsSellerTitle;

  /// No description provided for @termsOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Order and payment'**
  String get termsOrderTitle;

  /// No description provided for @termsOrderBody.
  ///
  /// In en, this message translates to:
  /// **'Prices include taxes. The total with delivery cost is shown before the order is placed. The contract is concluded by pressing the order button with the obligation to pay. The store sends a confirmation to the given e-mail address. Payment methods are listed at checkout.'**
  String get termsOrderBody;

  /// No description provided for @termsDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get termsDeliveryTitle;

  /// No description provided for @termsDeliveryBody.
  ///
  /// In en, this message translates to:
  /// **'Available delivery methods, their cost and expected time are shown at checkout.'**
  String get termsDeliveryBody;

  /// No description provided for @termsWithdrawalBody.
  ///
  /// In en, this message translates to:
  /// **'A consumer may withdraw within 14 days of receiving the goods without giving a reason by sending the seller a statement, for example by e-mail. The goods are sent back within 14 days and the consumer bears the direct cost of return unless the seller has agreed to cover it. The seller refunds within 14 days of the statement and may wait until the goods or proof of sending arrive. Exceptions are set out in art. 38 of the Polish Consumer Rights Act.'**
  String get termsWithdrawalBody;

  /// No description provided for @termsComplaintTitle.
  ///
  /// In en, this message translates to:
  /// **'Complaints'**
  String get termsComplaintTitle;

  /// No description provided for @termsComplaintBody.
  ///
  /// In en, this message translates to:
  /// **'The seller is liable for conformity of the goods with the contract for 2 years from delivery. A complaint can be sent by e-mail or post. The answer comes within 14 days.'**
  String get termsComplaintBody;

  /// No description provided for @guestFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get guestFullNameLabel;

  /// No description provided for @validationFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your first and last name'**
  String get validationFullName;

  /// No description provided for @requiredFieldsLegend.
  ///
  /// In en, this message translates to:
  /// **'* required field'**
  String get requiredFieldsLegend;

  /// No description provided for @voucherReveal.
  ///
  /// In en, this message translates to:
  /// **'Have a discount code?'**
  String get voucherReveal;

  /// No description provided for @accountOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get accountOfferTitle;

  /// No description provided for @accountOfferBenefits.
  ///
  /// In en, this message translates to:
  /// **'With an account you see the history of your next orders and save your address so you do not type it again. This order will not appear in that history.'**
  String get accountOfferBenefits;

  /// No description provided for @accountOfferButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get accountOfferButton;

  /// No description provided for @accountCreatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your account has been created.'**
  String get accountCreatedMessage;

  /// No description provided for @accountOfferBenefitsWithOrder.
  ///
  /// In en, this message translates to:
  /// **'With an account you see this order and the next ones, and your address is saved so you do not type it again.'**
  String get accountOfferBenefitsWithOrder;

  /// No description provided for @accountCreatedWithOrderMessage.
  ///
  /// In en, this message translates to:
  /// **'Your account has been created. This order is already in your history.'**
  String get accountCreatedWithOrderMessage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pl':
      return AppLocalizationsPl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
