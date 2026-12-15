import 'package:dio/dio.dart';
import 'package:pharos/core/demo/demo_catalog.dart';
import 'package:pharos/core/demo/demo_store.dart';

/// Answers every request made through `ApiService` without touching the network.
///
/// Active only with `--dart-define=PHAROS_DEMO=true`. Responses mimic the `pharosapi`
/// PrestaShop module and the `/api/configurations` WebService resource.
class DemoApiInterceptor extends Interceptor {
  DemoApiInterceptor({DemoStore? store}) : _store = store ?? DemoStore.instance;

  static const Duration _latency = Duration(milliseconds: 120);

  final DemoStore _store;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    await Future<void>.delayed(_latency);

    final Map<String, dynamic>? payload = _route(options);
    if (payload == null) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: options,
            statusCode: 404,
            data: {'status': 'error', 'message': 'Demo: nieobsługiwane żądanie ${options.path}'},
          ),
        ),
      );

      return;
    }

    handler.resolve(
      Response<dynamic>(requestOptions: options, statusCode: 200, data: payload),
    );
  }

  Map<String, dynamic>? _route(RequestOptions options) {
    final Map<String, dynamic> query = options.queryParameters;
    final Map<String, dynamic> body = _readBody(options.data);

    if (options.path.contains('/api/configurations')) {
      return _configurations(query);
    }

    if (query['module'] != 'pharosapi') {
      return null;
    }

    final String controller = '${query['controller'] ?? ''}';
    final String action = '${query['action'] ?? body['action'] ?? ''}';

    switch (controller) {
      case 'config':
        return _config();
      case 'home':
        return _home(query);
      case 'products':
        return _products(action, query);
      case 'categories':
        return _success({'data': DemoCatalog.categories.map((category) => category.toJson()).toList()});
      case 'cart':
        return _cart(action, query, body);
      case 'order':
        return _order(action, query, body);
      case 'auth':
        return _auth(action, query, body);
      case 'address':
        return _address(action, query, body);
      case 'wishlist':
        return _wishlist(action, query, body);
      case 'reminders':
        return _reminders();
      case 'reviews':
        return _reviews(action, query, body);
      case 'fcmtoken':
        return {'success': true};
    }

    return null;
  }

  Map<String, dynamic> _readBody(dynamic data) {
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }

    return {};
  }

  Map<String, dynamic> _success(Map<String, dynamic> extra) => {'status': 'success', 'success': true, ...extra};

  Map<String, dynamic> _failure(String message) => {'status': 'error', 'success': false, 'message': message};

  int _readInt(dynamic value, [int fallback = 0]) => int.tryParse('$value') ?? fallback;

  double _roundMoney(double amount) => (amount * 100).roundToDouble() / 100;

  // -- configuration -------------------------------------------------------------------

  Map<String, dynamic> _configurations(Map<String, dynamic> query) {
    final Map<String, String> known = {
      'PS_SHOP_NAME': DemoCatalog.storeName,
      'PS_SHOP_EMAIL': 'demo@pharos.example',
      'PS_SHOP_PHONE': '+48 22 000 00 00',
      'PS_SHOP_ADDR1': 'ul. Latarniowa 1',
      'PS_SHOP_ADDR2': '',
      'PS_SHOP_CODE': '00-001',
      'PS_SHOP_CITY': 'Warszawa',
    };

    final String rawFilter = '${query['filter[name]'] ?? ''}'.replaceAll('[', '').replaceAll(']', '');
    final List<Map<String, String>> configurations = [];

    for (final String name in rawFilter.split('|')) {
      final String? value = known[name];
      if (value == null) {
        continue;
      }

      configurations.add({'name': name, 'value': value});
    }

    return {'configurations': configurations};
  }

  Map<String, dynamic> _config() => {
        'store_info': {
          'name': DemoCatalog.storeName,
          'primary_color': '#FF9800',
          'email': 'demo@pharos.example',
          'phone': '+48 22 000 00 00',
          'address': 'ul. Latarniowa 1, 00-001 Warszawa',
        },
        'public_calendar': {
          'enabled': true,
          'embed_url': 'https://calendar.google.com/calendar/embed?src=6e67e8f88d83544199fb89c68454ba7c48aadf1f85e1fc86e0c56be537dc9670%40group.calendar.google.com&ctz=Europe%2FWarsaw',
          'title': {'pl': 'Kalendarz wydarzeń', 'en': 'Events calendar'},
        },
        'contact_config': {
          'map_enabled': true,
          'latitude': 52.2297,
          'longitude': 21.0122,
          'opening_hours': {
            'pl': [
              {'day': 'Poniedziałek - Piątek', 'time': '9:00 - 17:00'},
              {'day': 'Sobota', 'time': '10:00 - 14:00'},
              {'day': 'Niedziela', 'time': 'Nieczynne'},
            ],
          },
        },
        'app_config': {
          'growth_experience': {
            'recently_viewed': {'enabled': true},
            'cart_recovery_banner': {'enabled': true},
            'low_stock_badge': {'enabled': true},
          },
        },
        'localization': {
          'languages': [
            {'id': 1, 'name': 'Polski', 'iso_code': 'pl', 'language_code': 'pl-pl'},
          ],
          'currencies': [
            {'id': 1, 'name': 'Złoty', 'iso_code': 'PLN', 'symbol': 'zł', 'conversion_rate': 1.0},
            {'id': 2, 'name': 'Euro', 'iso_code': 'EUR', 'symbol': '€', 'conversion_rate': 0.23},
            {'id': 3, 'name': 'Dolar amerykański', 'iso_code': 'USD', 'symbol': '\$', 'conversion_rate': 0.25},
          ],
          'current_language_id': 1,
          'current_currency_id': 1,
        },
        'free_shipping_threshold': DemoCatalog.freeShippingThreshold,
        'vouchers_enabled': true,
        'carriers': DemoCatalog.carriers.map((carrier) => carrier.toJson()).toList(),
        'payments': DemoCatalog.paymentMethods,
      };

  // -- home and catalog ----------------------------------------------------------------

  Map<String, dynamic> _home(Map<String, dynamic> query) {
    final int? categoryId = query['id_category'] == null ? null : _readInt(query['id_category']);
    final List<DemoProduct> visibleProducts = DemoCatalog.products
        .where((product) => categoryId == null || product.categoryId == categoryId)
        .toList();
    final List<DemoProduct> recommended = DemoCatalog.products
        .where((product) => product.priceOld != null)
        .toList();

    return _success({
      'cart_count': 0,
      'sections': [
        {
          'type': 'BANNER_SLIDER',
          'data': {
            'items': [
              {'image': DemoCatalog.assetUrl('banner1.jpg'), 'title': 'Nowa kolekcja Audio'},
              {'image': DemoCatalog.assetUrl('banner2.jpg'), 'title': 'Smart Home -20%'},
              {'image': DemoCatalog.assetUrl('banner3.jpg'), 'title': 'Światło, które pracuje'},
            ],
          },
        },
        {
          'type': 'CATEGORY_CHIPS',
          'data': {'items': DemoCatalog.categories.map((category) => category.toJson()).toList()},
        },
        {
          'type': 'SECTION_HEADER',
          'data': {'title': 'Bestsellery'},
        },
        {
          'type': 'PRODUCT_GRID',
          'data': {'items': visibleProducts.map((product) => product.toJson()).toList()},
        },
        if (categoryId == null)
          {
            'type': 'RECOMMENDATIONS',
            'data': {
              'title': 'Okazje',
              'items': recommended.map((product) => product.toJson()).toList(),
            },
          },
      ],
    });
  }

  Map<String, dynamic>? _products(String action, Map<String, dynamic> query) {
    switch (action) {
      case 'list':
        return _success({'data': _listProducts(query)});
      case 'search':
        return _success({'data': _searchProducts(query)});
      case 'details':
        final DemoProduct? product = DemoCatalog.findProduct(_readInt(query['id_product']));
        if (product == null) {
          return _failure('Nie znaleziono produktu.');
        }

        return _success({'product': product.toJson()});
      case 'related':
        return _success({'data': _relatedProducts(_readInt(query['id_product']))});
      case 'filters':
        return _success({'data': _filterGroups()});
    }

    return null;
  }

  List<Map<String, dynamic>> _listProducts(Map<String, dynamic> query) {
    List<DemoProduct> products = DemoCatalog.products.toList();

    if (query['id_category'] != null) {
      final int categoryId = _readInt(query['id_category']);
      products = products.where((product) => product.categoryId == categoryId).toList();
    }

    final double? priceMin = double.tryParse('${query['price_min'] ?? ''}');
    final double? priceMax = double.tryParse('${query['price_max'] ?? ''}');
    products = products.where((product) {
      if (priceMin != null && product.price < priceMin) {
        return false;
      }

      return priceMax == null || product.price <= priceMax;
    }).toList();

    products = _applyFeatureFilters(products, query);
    _sortProducts(products, '${query['order_by'] ?? ''}', '${query['order_way'] ?? 'DESC'}');

    final int limit = _readInt(query['limit'], products.length);

    return products.take(limit).map((product) => product.toJson()).toList();
  }

  List<Map<String, dynamic>> _searchProducts(Map<String, dynamic> query) {
    final String phrase = '${query['query'] ?? ''}'.trim().toLowerCase();
    final List<DemoProduct> matches = DemoCatalog.products.where((product) {
      if (phrase.isEmpty) {
        return true;
      }

      final String haystack = '${product.name} ${product.manufacturer} ${product.description}'.toLowerCase();

      return haystack.contains(phrase);
    }).toList();

    return _applyFeatureFilters(matches, query).map((product) => product.toJson()).toList();
  }

  List<Map<String, dynamic>> _relatedProducts(int productId) {
    final DemoProduct? current = DemoCatalog.findProduct(productId);
    final List<DemoProduct> others = DemoCatalog.products.where((product) => product.id != productId).toList();
    final List<DemoProduct> sameCategory =
        others.where((product) => current != null && product.categoryId == current.categoryId).toList();
    final List<DemoProduct> rest = others.where((product) => !sameCategory.contains(product)).toList();

    return [...sameCategory, ...rest].take(4).map((product) => product.toJson()).toList();
  }

  void _sortProducts(List<DemoProduct> products, String orderBy, String orderWay) {
    final bool isAscending = orderWay.toUpperCase() == 'ASC';
    int Function(DemoProduct, DemoProduct) comparator;

    switch (orderBy) {
      case 'price':
        comparator = (first, second) => first.price.compareTo(second.price);
      case 'name':
        comparator = (first, second) => first.name.compareTo(second.name);
      default:
        comparator = (first, second) => first.id.compareTo(second.id);
    }

    products.sort((first, second) => isAscending ? comparator(first, second) : comparator(second, first));
  }

  static const Map<String, List<String>> _brandNames = {
    '1': ['Pharos'],
    '2': ['Lumio'],
    '3': ['Sonora'],
  };

  static const Map<String, String> _colorNames = {'1': 'Czarny', '2': 'Biały', '3': 'Złoty'};

  List<DemoProduct> _applyFeatureFilters(List<DemoProduct> products, Map<String, dynamic> query) {
    final List<String> brandIds = _readFilterIds(query['feature_1']);
    final List<String> colorIds = _readFilterIds(query['feature_2']);

    return products.where((product) {
      final bool brandMatches = brandIds.isEmpty ||
          brandIds.any((id) => (_brandNames[id] ?? const []).contains(product.manufacturer));
      final bool colorMatches = colorIds.isEmpty || colorIds.any((id) => _colorNames[id] == product.color);

      return brandMatches && colorMatches;
    }).toList();
  }

  List<String> _readFilterIds(dynamic rawValue) {
    if (rawValue == null) {
      return const [];
    }

    return '$rawValue'.split(',').where((id) => id.isNotEmpty).toList();
  }

  List<Map<String, dynamic>> _filterGroups() => [
        {
          'id': 'feature_1',
          'name': 'Marka',
          'allow_multiple': true,
          'values': [
            {'id': '1', 'name': 'Pharos'},
            {'id': '2', 'name': 'Lumio'},
            {'id': '3', 'name': 'Sonora'},
          ],
        },
        {
          'id': 'feature_2',
          'name': 'Kolor',
          'allow_multiple': true,
          'values': [
            {'id': '1', 'name': 'Czarny', 'color': '212121'},
            {'id': '2', 'name': 'Biały', 'color': 'FAFAFA'},
            {'id': '3', 'name': 'Złoty', 'color': 'D4AF37'},
          ],
        },
      ];

  // -- cart ----------------------------------------------------------------------------

  Map<String, dynamic>? _cart(String action, Map<String, dynamic> query, Map<String, dynamic> body) {
    switch (action) {
      case 'sync':
        final List rawItems = body['items'] is List ? body['items'] as List : const [];
        final DemoCart cart = _store.syncCart(
          cartId: body['id_cart'] == null ? null : _readInt(body['id_cart']),
          items: rawItems
              .whereType<Map>()
              .map((item) => MapEntry(_readInt(item['id_product']), _readInt(item['quantity'], 1)))
              .toList(),
        );

        return _cartTotals(cart);
      case 'get':
        final DemoCart? cart = _store.findCart(_readInt(query['id_cart']));
        if (cart == null) {
          return _failure('Koszyk nie istnieje.');
        }

        return _cartTotals(cart);
      case 'apply_voucher':
        final DemoCart? cart = _store.findCart(_readInt(body['id_cart']));
        if (cart == null) {
          return _failure('Koszyk nie istnieje.');
        }

        final String code = '${body['code'] ?? ''}'.trim().toUpperCase();
        if (code != DemoCatalog.voucherCode) {
          return _failure('Nieprawidłowy kod rabatowy. W demo użyj ${DemoCatalog.voucherCode}.');
        }

        cart.voucherCode = code;

        return _cartTotals(cart);
      case 'remove_voucher':
        final DemoCart? cart = _store.findCart(_readInt(body['id_cart']));
        if (cart == null) {
          return _failure('Koszyk nie istnieje.');
        }

        cart.voucherCode = null;

        return _cartTotals(cart);
      case 'get_shipping_costs':
        final DemoCart? cart = _store.findCart(_readInt(query['id_cart']));
        if (cart == null) {
          return _failure('Koszyk nie istnieje.');
        }

        final DemoCarrier? carrier = DemoCatalog.findCarrier(_readInt(query['id_carrier']));
        final double shippingCost = _shippingCost(cart, carrier);

        return _success({
          'shipping_cost': shippingCost,
          'total_with_shipping': _roundMoney(cart.total + shippingCost),
        });
    }

    return null;
  }

  double _shippingCost(DemoCart cart, DemoCarrier? carrier) {
    if (carrier == null || cart.total >= DemoCatalog.freeShippingThreshold) {
      return 0.0;
    }

    return carrier.price;
  }

  Map<String, dynamic> _cartTotals(DemoCart cart) => _success({
        'id_cart': cart.id,
        'total': _roundMoney(cart.total),
        'total_products': _roundMoney(cart.subtotal),
        'total_shipping': 0.0,
        'discount_amount': _roundMoney(cart.discount),
        'cart_rules': [
          if (cart.voucherCode != null) {'id_cart_rule': 1, 'name': 'Kod rabatowy', 'code': cart.voucherCode},
        ],
      });

  // -- orders --------------------------------------------------------------------------

  Map<String, dynamic>? _order(String action, Map<String, dynamic> query, Map<String, dynamic> body) {
    switch (action) {
      case 'create':
        final DemoCart? cart = _store.findCart(_readInt(body['id_cart']));
        if (cart == null || cart.quantities.isEmpty) {
          return _failure('Koszyk jest pusty.');
        }

        final DemoCarrier? carrier = DemoCatalog.findCarrier(_readInt(body['id_carrier']));
        final double totalPaid = _roundMoney(cart.total + _shippingCost(cart, carrier));
        final Map<String, dynamic> order = _store.createOrder(
          cart: cart,
          customerId: body['id_customer'] == null ? null : _readInt(body['id_customer']),
          totalPaid: totalPaid,
          paymentName: _paymentName('${body['payment_module'] ?? ''}'),
        );

        return _success({
          'id_order': order['id'],
          'reference': order['reference'],
          'total_paid': totalPaid,
        });
      case 'list':
        return _success({'orders': _store.ordersFor(_readInt(query['id_customer']))});
      case 'details':
        final Map<String, dynamic>? order = _store.findOrder(_readInt(query['id_order']));
        if (order == null) {
          return _failure('Nie znaleziono zamówienia.');
        }

        return _success({'order': order});
    }

    return null;
  }

  String _paymentName(String code) {
    for (final Map<String, String> method in DemoCatalog.paymentMethods) {
      if (method['code'] == code) {
        return method['name'] ?? code;
      }
    }

    return code;
  }

  // -- account -------------------------------------------------------------------------

  Map<String, dynamic>? _auth(String action, Map<String, dynamic> query, Map<String, dynamic> body) {
    switch (action) {
      case 'login':
        final String email = '${body['email'] ?? ''}'.trim();
        if (email.isEmpty || '${body['password'] ?? ''}'.isEmpty) {
          return _failure('Podaj e-mail i hasło.');
        }

        return _success({
          'customer': _customer(email: email, firstname: 'Anna', lastname: 'Kowalska'),
        });
      case 'register':
        return _success({
          'customer': _customer(
            email: '${body['email'] ?? ''}',
            firstname: '${body['firstname'] ?? ''}',
            lastname: '${body['lastname'] ?? ''}',
          ),
        });
      case 'google_login':
        return _success({
          'customer': _customer(email: '${body['email'] ?? ''}', firstname: 'Anna', lastname: 'Kowalska'),
        });
      case 'update_profile':
      case 'change_password':
        return _success({});
    }

    return null;
  }

  Map<String, dynamic> _customer({
    required String email,
    required String firstname,
    required String lastname,
  }) =>
      {
        'id': 1,
        'email': email,
        'firstname': firstname,
        'lastname': lastname,
        'newsletter': false,
      };

  Map<String, dynamic>? _address(String action, Map<String, dynamic> query, Map<String, dynamic> body) {
    switch (action) {
      case 'list':
        return _success({'addresses': _store.addressesFor(_readInt(query['id_customer']))});
      case 'add':
        final int addressId = _store.addAddress(_readInt(body['id_customer']), body);

        return _success({'id': addressId});
      case 'update':
        _store.updateAddress(body);

        return _success({'id': _readInt(body['id'])});
      case 'delete':
        _store.deleteAddress(_readInt(body['id_address']));

        return _success({});
    }

    return null;
  }

  /// Two demo reminders: one due soon and one overdue, counted from today so they always look current.
  Map<String, dynamic> _reminders() {
    final today = DateTime.now();
    final seeds = <({int productId, int intervalDays, int daysLeft})>[
      (productId: 5, intervalDays: 365, daysLeft: 12),
      (productId: 4, intervalDays: 180, daysLeft: -5),
    ];
    String isoDate(DateTime date) => '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    return _success({
      'reminders': [
        for (final seed in seeds)
          if (DemoCatalog.findProduct(seed.productId) case final DemoProduct product)
            {
              'product': product.toJson(),
              'last_purchase': isoDate(today.add(Duration(days: seed.daysLeft - seed.intervalDays))),
              'interval_days': seed.intervalDays,
              'due_date': isoDate(today.add(Duration(days: seed.daysLeft))),
              'days_left': seed.daysLeft,
            },
      ],
    });
  }

  Map<String, dynamic>? _wishlist(String action, Map<String, dynamic> query, Map<String, dynamic> body) {
    switch (action) {
      case 'get':
        final List<int> productIds = _store.wishlistFor(_readInt(query['id_customer']));

        return _success({
          'products': productIds
              .map(DemoCatalog.findProduct)
              .whereType<DemoProduct>()
              .map((product) => product.toJson())
              .toList(),
        });
      case 'toggle':
        final bool isInWishlist = _store.toggleWishlist(_readInt(body['id_customer']), _readInt(body['id_product']));

        return _success({'in_wishlist': isInWishlist});
    }

    return null;
  }

  Map<String, dynamic>? _reviews(String action, Map<String, dynamic> query, Map<String, dynamic> body) {
    switch (action) {
      case 'get_product_reviews':
        return _success({'reviews': _store.reviewsFor(_readInt(query['id_product']))});
      case 'add_product_review':
        _store.addReview(
          productId: _readInt(body['id_product']),
          grade: _readInt(body['grade'], 5),
          content: '${body['content'] ?? ''}',
        );

        return _success({});
      case 'add_order_review':
        return _success({});
    }

    return null;
  }
}
