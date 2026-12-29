import 'package:pharos/core/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:pharos/core/services/analytics_service.dart';
import 'package:pharos/core/services/cart_storage.dart';
import 'package:pharos/data/models/cart_model.dart';
import 'package:pharos/data/models/product_model.dart';
import 'package:pharos/data/repositories/cart_repository.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/core/network/api_service.dart';
import 'package:flutter/services.dart';
import 'dart:async';

enum VoucherFailureReason { emptyCode, emptyCart, rejected }

/// Why a voucher was not applied. [serverMessage] is the shop's own text and, when present, is shown as it is.
class VoucherFailure {
  const VoucherFailure(this.reason, {this.serverMessage});

  final VoucherFailureReason reason;
  final String? serverMessage;
}

class CartProvider extends ChangeNotifier {
  final ICartRepository _repository;
  final AnalyticsService? _analytics;
  final ApiService? _apiService;
  final CartStorage? _storage;
  final Map<String, CartItemModel> _items = {};
  int? _idCart;
  UserProvider? _userProvider;
  Timer? _syncDebounce;

  CartProvider({
    ICartRepository? repository,
    AnalyticsService? analytics,
    ApiService? apiService,
    CartStorage? storage,
  })  : _repository = repository ?? CartRepository(),
        _analytics = analytics,
        _apiService = apiService,
        _storage = storage;

  double _serverTotal = 0.0;
  double _serverProductsTotal = 0.0;
  double _serverShippingTotal = 0.0;
  bool _isSyncing = false;

  Map<String, CartItemModel> get items => {..._items};
  int? get idCart => _idCart;
  bool get isSyncing => _isSyncing;

  int get itemCount => _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount => _serverTotal > 0 ? _serverTotal : (subtotalAmount + shippingAmount);

  double get subtotalAmount => _serverProductsTotal > 0
      ? _serverProductsTotal
      : _items.values.fold(0.0, (sum, item) => sum + (item.product.price * item.quantity));

  double get shippingAmount => _serverShippingTotal;

  /// Brings back the guest cart from the previous launch and asks the shop for current prices.
  Future<void> restore() async {
    final storedCart = await _storage?.load();

    if (storedCart == null || _items.isNotEmpty) {
      return;
    }

    for (final item in storedCart.items) {
      _items[item.key] = item;
    }

    _idCart = storedCart.idCart;
    _apiService?.updateCartId(_idCart);
    ApiService.setCartKey(storedCart.cartKey);
    _triggerSync();
  }

  /// A signed-in customer's cart is not kept on the device.
  Future<void> _persist() async {
    final isLoggedIn = _userProvider?.isLoggedIn ?? false;

    await _storage?.save(
      isLoggedIn
          ? const StoredCart(items: [])
          : StoredCart(items: _items.values.toList(), idCart: _idCart, cartKey: ApiService.cartKey),
    );
  }

  void updateUser(UserProvider userProvider) {
    _userProvider = userProvider;
    if (userProvider.isLoggedIn && _items.isNotEmpty) {
      _triggerSync();
    }
  }

  void addItem(ProductModel product, {int attributeId = 0, int customizationId = 0}) {
    HapticFeedback.lightImpact();
    final String key = '${product.id}_${attributeId}_$customizationId';

    if (_items.containsKey(key)) {
      _items[key]!.quantity += 1;
    } else {
      _items[key] = CartItemModel(
        product: product,
        attributeId: attributeId,
        customizationId: customizationId,
      );
    }

    _analytics?.logAddToCart(
      itemId: product.id.toString(),
      itemName: product.name,
      price: product.price,
    );

    notifyListeners();
    _persist();
    _triggerSync();
  }

  void updateQuantity(String key, int delta) {
    if (!_items.containsKey(key)) return;

    HapticFeedback.selectionClick();
    _items[key]!.quantity += delta;

    if (_items[key]!.quantity <= 0) {
      _items.remove(key);
    }
    notifyListeners();
    _persist();
    _triggerSync();
  }

  void removeItem(String key) {
    HapticFeedback.mediumImpact();
    _items.remove(key);
    notifyListeners();
    _persist();
    _triggerSync();
  }

  void clear() {
    _items.clear();
    _idCart = null;
    _serverTotal = 0.0;
    _serverProductsTotal = 0.0;
    _serverShippingTotal = 0.0;
    _apiService?.updateCartId(null);
    ApiService.setCartKey(null);
    notifyListeners();
    _persist();
  }

  void updateServerTotals({double? total, double? subtotal, double? shipping}) {
    if (total != null) _serverTotal = total;
    if (subtotal != null) _serverProductsTotal = subtotal;
    if (shipping != null) _serverShippingTotal = shipping;
    notifyListeners();
  }

  Future<VoucherFailure?> applyVoucher(String code) async {
    if (code.trim().isEmpty) return const VoucherFailure(VoucherFailureReason.emptyCode);
    if (_idCart == null) return const VoucherFailure(VoucherFailureReason.emptyCart);
    final result = await _repository.applyVoucher(cartId: _idCart!, code: code.trim());
    return result.fold(
      (failure) => VoucherFailure(VoucherFailureReason.rejected, serverMessage: failure.message),
      (data) {
        if (data['success'] == true) {
          _updateTotalsFromResponse(data);
          notifyListeners();
          return null;
        }
        return VoucherFailure(VoucherFailureReason.rejected, serverMessage: data['message']?.toString());
      },
    );
  }

  void _updateTotalsFromResponse(Map<String, dynamic> data) {
    if (data['total'] != null) {
      _serverTotal = double.tryParse(data['total'].toString()) ?? _serverTotal;
    }
    if (data['total_products'] != null) {
      _serverProductsTotal = double.tryParse(data['total_products'].toString()) ?? _serverProductsTotal;
    }
    if (data['total_shipping'] != null) {
      _serverShippingTotal = double.tryParse(data['total_shipping'].toString()) ?? _serverShippingTotal;
    }
  }

  List<Map<String, dynamic>> _buildSyncItemsPayload() {
    return _items.values
        .map((item) => {
              'id_product': item.product.id,
              'id_product_attribute': item.attributeId,
              'id_customization': item.customizationId,
              'quantity': item.quantity,
            })
        .toList();
  }

  Future<bool> syncCartImmediately({int? customerId, bool isRetry = false}) async {
    if (_syncDebounce?.isActive ?? false) {
      _syncDebounce!.cancel();
    }

    _isSyncing = true;
    notifyListeners();

    final result = await _repository.syncCart(
      cartId: _idCart,
      customerId: customerId ?? _userProvider?.user?.id,
      items: _buildSyncItemsPayload(),
    );

    _isSyncing = false;

    final isSuccessful = result.fold(
      (failure) {
        AppLog.e('CART SYNC FAILURE: $failure');
        return false;
      },
      (data) {
        if (data['success'] == true) {
          if (data['id_cart'] != null) {
            _idCart = int.tryParse(data['id_cart'].toString());
            _apiService?.updateCartId(_idCart);
          }
          final String? cartKey = data['cart_key']?.toString();
          if (cartKey != null && cartKey.isNotEmpty) {
            ApiService.setCartKey(cartKey);
          }
          _updateTotalsFromResponse(data);
          _persist();
          return true;
        }
        return false;
      },
    );

    final bool wasRejected = result.fold((failure) => failure.code == 403, (_) => false);
    if (!isSuccessful && wasRejected && !isRetry) {
      // The shop no longer accepts this cart id or key (for example an old guest cart): start a fresh cart once.
      _idCart = null;
      _apiService?.updateCartId(null);
      ApiService.setCartKey(null);

      return syncCartImmediately(customerId: customerId, isRetry: true);
    }

    notifyListeners();
    return isSuccessful;
  }

  void _triggerSync() {
    if (_syncDebounce?.isActive ?? false) _syncDebounce!.cancel();

    _isSyncing = true;
    notifyListeners();

    _syncDebounce = Timer(const Duration(milliseconds: 800), () async {
      await syncCartImmediately();
    });
  }
}
