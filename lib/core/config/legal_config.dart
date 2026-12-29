import 'package:pharos/core/api/api_config.dart';

/// Store legal data shown in the checkout and on the legal screens.
///
/// The URLs default to the CMS pages of the configured shop. Another shop can override them, e.g.:
/// flutter run --dart-define=TERMS_URL=https://shop.example/terms
/// When a page cannot be opened, the application shows its own template document.
class LegalConfig {
  LegalConfig._();

  static const String _cmsPageUrl = '${ApiConfig.originUrl}/index.php?controller=cms&id_cms=';

  static const String termsUrl = String.fromEnvironment(
    'TERMS_URL',
    defaultValue: '${_cmsPageUrl}3',
  );

  static const String privacyUrl = String.fromEnvironment(
    'PRIVACY_URL',
    defaultValue: '${_cmsPageUrl}6',
  );

  static const String withdrawalUrl = String.fromEnvironment(
    'WITHDRAWAL_URL',
    defaultValue: '${_cmsPageUrl}7',
  );

  static const String _controllerName = String.fromEnvironment('CONTROLLER_NAME');
  static const String _controllerAddress = String.fromEnvironment('CONTROLLER_ADDRESS');
  static const String _controllerEmail = String.fromEnvironment('CONTROLLER_EMAIL');

  static const String _demoController =
      'Sklep Przykładowy (dane demonstracyjne)\nul. Przykładowa 1, 00-000 Warszawa\nkontakt@example.com';

  /// Name, address and e-mail of the data controller (the seller); empty unless all three are configured.
  /// The demo mode shows clearly marked sample data.
  static String get controllerDetails {
    const details = [_controllerName, _controllerAddress, _controllerEmail];

    if (details.every((value) => value.isNotEmpty)) {
      return details.join('\n');
    }

    return ApiConfig.isDemoMode ? _demoController : '';
  }
}
