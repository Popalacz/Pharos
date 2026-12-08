import 'package:pharos/core/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pharos/data/models/localization_models.dart';
import '../network/api_service.dart';

class LocalizationProvider extends ChangeNotifier {
  final ApiService _apiService;

  LocalizationProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService() {
    _loadFromPrestaShop();
  }
  List<LanguageModel> _languages = [];
  List<CurrencyModel> _currencies = [];

  LanguageModel? _currentLanguage;
  CurrencyModel? _currentCurrency;
  bool _isLoading = true;

  List<LanguageModel> get languages => _languages;
  List<CurrencyModel> get currencies => _currencies;
  LanguageModel? get currentLanguage => _currentLanguage;
  CurrencyModel? get currentCurrency => _currentCurrency;
  bool get isLoading => _isLoading;
  bool get showLanguageSelector => _languages.length > 1;
  bool get showCurrencySelector => _currencies.length > 1;

  Locale get locale {
    final languageCode = _currentLanguage?.languageCode ?? 'pl';
    return Locale(languageCode.split('-').first);
  }

  String get currentLanguageCode => _currentLanguage?.languageCode ?? 'pl';

  Future<void> reload() => _loadFromPrestaShop();

  Future<void> _loadFromPrestaShop() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _apiService.dio.get('/index.php', queryParameters: {
        'fc': 'module',
        'module': 'pharosapi',
        'controller': 'config',
      });

      if (response.data['localization'] != null) {
        final locData = response.data['localization'];

        _languages = (locData['languages'] as List)
            .map((e) => LanguageModel.fromJson(e))
            .toList();

        _currencies = (locData['currencies'] as List)
            .map((e) => CurrencyModel.fromJson(e))
            .toList();

        final int serverLangId = int.tryParse(locData['current_language_id']?.toString() ?? '') ?? 0;
        final int serverCurrId = int.tryParse(locData['current_currency_id']?.toString() ?? '') ?? 0;

        if (_languages.isNotEmpty) {
          if (_currentLanguage != null) {
             _currentLanguage = _languages.firstWhere(
              (l) => l.id == _currentLanguage!.id,
              orElse: () => _languages.first,
            );
          } else {
            // Polish is the app's primary language; the shop default is only a fallback.
            _currentLanguage = _languages.firstWhere(
              (l) => l.languageCode.toLowerCase().startsWith('pl'),
              orElse: () => _languages.firstWhere(
                (l) => l.id == serverLangId,
                orElse: () => _languages.first,
              ),
            );
          }

          if (_currentLanguage != null) {
            ApiService.defaultLanguageId = _currentLanguage!.id;
          }
        }

        if (_currencies.isNotEmpty) {
          _currentCurrency = _currencies.firstWhere(
            (c) => c.id == serverCurrId,
            orElse: () => _currencies.first,
          );
        }
      }
    } catch (e) {
      AppLog.e('Localization Load Error: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> setLanguage(LanguageModel lang) async {
    AppLog.d('Switching language to: ${lang.name} (${lang.languageCode})');
    _currentLanguage = lang;
    ApiService.defaultLanguageId = lang.id;
    notifyListeners();
  }

  void setCurrency(CurrencyModel curr) {
    _currentCurrency = curr;
    notifyListeners();
  }

  String formatPrice(double price) {
    if (_currentCurrency == null) return price.toStringAsFixed(2);
    final double converted = price * _currentCurrency!.conversionRate;
    final String amount = NumberFormat.decimalPatternDigits(locale: locale.languageCode, decimalDigits: 2).format(converted);
    return '$amount\u00A0${_currentCurrency!.symbol}';
  }
}
