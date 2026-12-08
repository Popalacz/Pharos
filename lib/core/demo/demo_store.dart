import 'package:pharos/core/demo/demo_catalog.dart';

/// Mutable in-memory state of the demo store: carts, orders, addresses, wishlists, reviews.
///
/// Everything resets when the page is reloaded.
class DemoStore {
  DemoStore._();

  static final DemoStore instance = DemoStore._();

  static const int _firstCartId = 1001;
  static const int _firstOrderId = 5001;
  static const int _firstAddressId = 100;

  int _nextCartId = _firstCartId;
  int _nextOrderId = _firstOrderId;
  int _nextAddressId = _firstAddressId;

  final Map<int, DemoCart> _carts = {};
  final List<Map<String, dynamic>> _createdOrders = [];
  final Map<int, List<Map<String, dynamic>>> _addresses = {};
  final Map<int, List<int>> _wishlists = {};
  final Map<int, List<Map<String, dynamic>>> _addedReviews = {};

  // -- carts ---------------------------------------------------------------------------

  DemoCart? findCart(int cartId) => _carts[cartId];

  DemoCart syncCart({int? cartId, required List<MapEntry<int, int>> items}) {
    final DemoCart cart = (cartId != null ? _carts[cartId] : null) ?? DemoCart(id: _nextCartId++);
    _carts[cart.id] = cart;

    cart.quantities.clear();
    for (final MapEntry<int, int> item in items) {
      if (DemoCatalog.findProduct(item.key) == null || item.value <= 0) {
        continue;
      }

      cart.quantities[item.key] = (cart.quantities[item.key] ?? 0) + item.value;
    }

    return cart;
  }

  // -- orders --------------------------------------------------------------------------

  Map<String, dynamic> createOrder({
    required DemoCart cart,
    required int? customerId,
    required double totalPaid,
    required String paymentName,
  }) {
    final int orderId = _nextOrderId++;
    final Map<String, dynamic> order = {
      'id': orderId,
      'reference': 'PHDEMO$orderId',
      'date_add': DateTime.now().toIso8601String().substring(0, 19).replaceFirst('T', ' '),
      'total_paid': totalPaid,
      'status_name': 'Płatność zaakceptowana',
      'payment': paymentName,
      'id_customer': customerId,
    };

    _createdOrders.add(order);
    _carts.remove(cart.id);

    return order;
  }

  List<Map<String, dynamic>> ordersFor(int customerId) {
    final List<Map<String, dynamic>> created = _createdOrders.where((order) => order['id_customer'] == customerId).toList();

    return [...created.reversed, ..._seedOrders];
  }

  Map<String, dynamic>? findOrder(int orderId) {
    for (final Map<String, dynamic> order in [..._createdOrders, ..._seedOrders]) {
      if (order['id'] == orderId) {
        return order;
      }
    }

    return null;
  }

  static const List<Map<String, dynamic>> _seedOrders = [
    {
      'id': 4002,
      'reference': 'PHDEMO4002',
      'date_add': '2026-11-20 14:32:10',
      'total_paid': 449.0,
      'status_name': 'W drodze',
      'payment': 'BLIK',
    },
    {
      'id': 4001,
      'reference': 'PHDEMO4001',
      'date_add': '2026-10-03 09:12:45',
      'total_paid': 149.99,
      'status_name': 'Dostarczone',
      'payment': 'Przelew tradycyjny',
    },
  ];

  // -- addresses -----------------------------------------------------------------------

  List<Map<String, dynamic>> addressesFor(int customerId) =>
      _addresses.putIfAbsent(customerId, () => [_seedAddress()]);

  int addAddress(int customerId, Map<String, dynamic> payload) {
    final int addressId = _nextAddressId++;
    addressesFor(customerId).add(_normalizeAddress({...payload, 'id': addressId}));

    return addressId;
  }

  void updateAddress(Map<String, dynamic> payload) {
    final int addressId = int.tryParse('${payload['id']}') ?? 0;

    for (final List<Map<String, dynamic>> addresses in _addresses.values) {
      final int index = addresses.indexWhere((address) => address['id'] == addressId);
      if (index >= 0) {
        addresses[index] = _normalizeAddress({...payload, 'id': addressId});
      }
    }
  }

  void deleteAddress(int addressId) {
    for (final List<Map<String, dynamic>> addresses in _addresses.values) {
      addresses.removeWhere((address) => address['id'] == addressId);
    }
  }

  Map<String, dynamic> _seedAddress() => {
        'id': _nextAddressId++,
        'alias': 'Dom',
        'firstname': 'Anna',
        'lastname': 'Kowalska',
        'address1': 'ul. Latarniowa 1/5',
        'address2': null,
        'postcode': '00-001',
        'city': 'Warszawa',
        'country_name': 'Polska',
        'phone': '500600700',
      };

  Map<String, dynamic> _normalizeAddress(Map<String, dynamic> payload) => {
        'id': payload['id'],
        'alias': payload['alias'] ?? 'Adres',
        'firstname': payload['firstname'] ?? '',
        'lastname': payload['lastname'] ?? '',
        'address1': payload['address1'] ?? '',
        'address2': payload['address2'],
        'postcode': payload['postcode'] ?? '',
        'city': payload['city'] ?? '',
        'country_name': 'Polska',
        'phone': payload['phone'],
      };

  // -- wishlist ------------------------------------------------------------------------

  List<int> wishlistFor(int customerId) => _wishlists.putIfAbsent(customerId, () => []);

  /// Returns true when the product is in the wishlist after the toggle.
  bool toggleWishlist(int customerId, int productId) {
    final List<int> productIds = wishlistFor(customerId);
    if (productIds.remove(productId)) {
      return false;
    }

    productIds.add(productId);

    return true;
  }

  // -- reviews -------------------------------------------------------------------------

  List<Map<String, dynamic>> reviewsFor(int productId) {
    final List<Map<String, dynamic>> seeded = [];

    for (int index = 0; index < DemoCatalog.reviewSeeds.length; index++) {
      final Map<String, String> seed = DemoCatalog.reviewSeeds[index];
      seeded.add({
        'id': productId * 100 + index,
        'customer_name': seed['author'],
        'grade': seed['grade'],
        'content': seed['content'],
        'date_add': seed['date'],
      });
    }

    return [...(_addedReviews[productId] ?? const []), ...seeded];
  }

  void addReview({required int productId, required int grade, required String content}) {
    _addedReviews.putIfAbsent(productId, () => []).insert(0, {
      'id': 90000 + (_addedReviews[productId]?.length ?? 0),
      'customer_name': 'Anna K.',
      'grade': grade,
      'content': content,
      'date_add': DateTime.now().toIso8601String().substring(0, 10),
    });
  }
}

class DemoCart {
  DemoCart({required this.id});

  final int id;
  final Map<int, int> quantities = {};
  String? voucherCode;

  double get subtotal {
    double sum = 0;
    quantities.forEach((productId, quantity) {
      sum += (DemoCatalog.findProduct(productId)?.price ?? 0) * quantity;
    });

    return sum;
  }

  double get discount => voucherCode == null ? 0 : subtotal * DemoCatalog.voucherRate;

  double get total => subtotal - discount;
}
