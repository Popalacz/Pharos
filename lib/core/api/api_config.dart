class ApiConfig {
  /// Offline presentation mode: every API request is answered by `DemoApiInterceptor`.
  /// Enable with `--dart-define=PHAROS_DEMO=true`.
  static const bool isDemoMode = bool.fromEnvironment('PHAROS_DEMO', defaultValue: false);

  static const bool forceMockData = false;
  static const String mockProductsJsonAssetPath = 'assets/mock/products_api_response.json';

  /// Shop origin without `/api` suffix (module routes: `/index.php`, images, etc.).
  static const String originUrl = String.fromEnvironment(
    'PHAROS_API_ORIGIN_URL',
    defaultValue: 'https://pharos-api.tech',
  );

}
