// Renders the main app screens on a Pixel 7 sized viewport from mock data (documentation screenshots).
// Run: SHOT_OUT=out FLUTTER_FONTS=<flutter>/bin/cache/artifacts/material_fonts flutter test tool/doc_screens_test.dart
// This is a widget-test simulation, not a recording from a device. Not part of the application test suite.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pharos/core/error/failures.dart';
import 'package:pharos/core/network/api_service.dart';
import 'package:pharos/core/providers/cart_provider.dart';
import 'package:pharos/core/providers/localization_provider.dart';
import 'package:pharos/core/providers/recently_viewed_provider.dart';
import 'package:pharos/core/providers/search_provider.dart';
import 'package:pharos/core/providers/settings_provider.dart';
import 'package:pharos/core/providers/ui_feedback_provider.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/core/providers/wishlist_provider.dart';
import 'package:pharos/core/theme/app_theme.dart';
import 'package:pharos/data/models/category_model.dart';
import 'package:pharos/data/models/filter_model.dart';
import 'package:pharos/data/models/product_model.dart';
import 'package:pharos/data/repositories/cart_repository.dart';
import 'package:pharos/data/repositories/category_repository.dart';
import 'package:pharos/data/repositories/filter_repository.dart';
import 'package:pharos/data/repositories/product_repository.dart';
import 'package:pharos/data/repositories/user_repository.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:pharos/ui/screens/cart_screen.dart';
import 'package:pharos/ui/screens/catalog_screen.dart';
import 'package:pharos/ui/screens/home_screen.dart';
import 'package:pharos/ui/screens/order_confirmation_screen.dart';
import 'package:pharos/ui/screens/product_details_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final String _outputDirectory = Platform.environment['SHOT_OUT'] ?? 'out';
final String _fontsDirectory = Platform.environment['FLUTTER_FONTS'] ?? '';
final GlobalKey _repaintKey = GlobalKey();

const double _width = 412;
const double _height = 915;


/// Answers the home screen layout request with the layout from the mock data, everything else goes through the real client.
class _DocApiService extends ApiService {
  static const String _homeJson =
      '{"success": true, "sections": [{"type": "BANNER_SLIDER", "data": [{"image": "", "title": "Nowa Kolekcja Audio"}, {"image": "", "title": "Smartwatche -20%"}]},'
      ' {"type": "CATEGORY_CHIPS", "data": [{"id": 1, "name": "Oświetlenie"}, {"id": 2, "name": "Smart Home"}, {"id": 3, "name": "Audio"}, {"id": 4, "name": "Akcesoria"}]},'
      ' {"type": "SECTION_HEADER", "data": {"title": "Bestsellery", "show_all": true}}, {"type": "PRODUCT_GRID", "data": "all_products"}]}';

  @override
  Future<Either<Failure, T>> getSafe<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    required T Function(dynamic json) mapper,
  }) async {
    if (queryParameters?['controller'] == 'home') {
      return Right(mapper(jsonDecode(_homeJson)));
    }

    return super.getSafe(path, queryParameters: queryParameters, options: options, mapper: mapper);
  }
}

/// Cart repository with totals that match the single item in the cart (the built-in mock returns 100 per item).
class _DocCartRepository extends CartRepository {
  _DocCartRepository(ApiService api) : super(apiService: api, useMockData: true);

  @override
  Future<Either<Failure, Map<String, dynamic>>> syncCart({
    int? cartId,
    int? customerId,
    required List<Map<String, dynamic>> items,
  }) async {
    return const Right({'success': true, 'id_cart': 999, 'total': 249.0});
  }
}

class _NoFilters implements IFilterRepository {
  @override
  Future<Either<Failure, List<FilterGroup>>> getCatalogFilters() async => const Right(<FilterGroup>[]);
}

class _NoCategories implements ICategoryRepository {
  @override
  Future<Either<Failure, List<CategoryModel>>> getCategories() async => const Right(<CategoryModel>[]);
}

Future<void> _loadFonts() async {
  Future<ByteData> read(String name) async => ByteData.sublistView(await File('$_fontsDirectory/$name').readAsBytes());

  await (FontLoader('Roboto')
        ..addFont(read('Roboto-Regular.ttf'))
        ..addFont(read('Roboto-Medium.ttf'))
        ..addFont(read('Roboto-Bold.ttf')))
      .load();
  await (FontLoader('MaterialIcons')..addFont(read('MaterialIcons-Regular.otf'))).load();
}

Future<void> _snapshot(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final boundary = _repaintKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);

    await File('$_outputDirectory/$name.png').writeAsBytes(bytes!.buffer.asUint8List());
  });
}

Future<void> _show(WidgetTester tester, String name, Widget screen, {bool withCart = false, int settleRounds = 6}) async {
  tester.view.physicalSize = const Size(_width * 2, _height * 2);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);

  final api = _DocApiService();
  final productRepository = ProductRepository(apiService: api, useMockData: true);
  // Warm up the asset bundle so the mock catalog loads without waiting for real I/O inside the widget tree.
  await tester.runAsync(() => productRepository.getProducts());
  final cart = CartProvider(repository: _DocCartRepository(api), apiService: api);
  if (withCart) {
    cart.addItem(const ProductModel(id: 1, name: 'Zegarek Pharos Classic', price: 249.0, stockQuantity: 10, allowOutOfStockOrders: true));
  }
  final user = UserProvider(apiService: api, repository: UserRepository(apiService: api, useMockData: true));

  await tester.pumpWidget(MultiProvider(
    providers: [
      Provider<ApiService>.value(value: api),
      ChangeNotifierProvider(create: (_) => SettingsProvider(apiService: api)),
      Provider<IProductRepository>.value(value: productRepository),
      Provider<ICategoryRepository>(create: (_) => _NoCategories()),
      Provider<IFilterRepository>(create: (_) => _NoFilters()),
      ChangeNotifierProvider(create: (_) => LocalizationProvider(apiService: api)),
      ChangeNotifierProvider.value(value: user),
      ChangeNotifierProvider.value(value: cart),
      ChangeNotifierProvider(create: (_) => WishlistProvider(apiService: api)),
      ChangeNotifierProvider(create: (_) => RecentlyViewedProvider()),
      ChangeNotifierProvider(create: (_) => UiFeedbackProvider()),
      ChangeNotifierProvider(
        create: (context) => SearchProvider(
          productRepository,
          categoryRepository: context.read<ICategoryRepository>(),
          filterRepository: context.read<IFilterRepository>(),
        ),
      ),
    ],
    child: RepaintBoundary(
      key: _repaintKey,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark.copyWith(textTheme: AppTheme.dark.textTheme.apply(fontFamily: 'Roboto')),
        locale: const Locale('pl'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: screen,
      ),
    ),
  ));

  for (var attempt = 0; attempt < settleRounds; attempt++) {
    await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 500)));
    await tester.pump(const Duration(milliseconds: 500));
  }
  await _snapshot(tester, name);
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await _loadFonts();
    Directory(_outputDirectory).createSync(recursive: true);
  });

  testWidgets('home', (tester) async {
    await _show(tester, 'pixel7-home', const HomeScreen());
  });

  testWidgets('catalog', (tester) async {
    await _show(tester, 'pixel7-catalog', const CatalogScreen(), settleRounds: 16);
  });

  testWidgets('product details', (tester) async {
    const product = ProductModel(
      id: 1,
      name: 'Lampa biurkowa LED Pharos',
      description: 'Lampa biurkowa LED z regulacją jasności i barwy światła. Idealna do pracy przy komputerze.',
      price: 149.99,
      reference: 'PH-LED-001',
      stockQuantity: 12,
      allowOutOfStockOrders: true,
    );

    await _show(tester, 'pixel7-product', const ProductDetailsScreen(product: product));
  });

  testWidgets('cart', (tester) async {
    await _show(tester, 'pixel7-cart', const CartScreen(), withCart: true);
  });

  testWidgets('order confirmation', (tester) async {
    await _show(tester, 'pixel7-confirmation', const OrderConfirmationScreen(orderReference: 'KRXTESTAB', totalAmount: 249.0));
  });
}
