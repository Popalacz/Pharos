import 'dart:convert';

import 'package:pharos/core/utils/app_logger.dart';
import 'package:pharos/data/models/cart_model.dart';
import 'package:pharos/data/models/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A guest cart as it is kept between app launches.
class StoredCart {
  const StoredCart({required this.items, this.idCart, this.cartKey});

  final List<CartItemModel> items;
  final int? idCart;
  final String? cartKey;
}

/// Keeps the guest cart on the device. Only products, quantities and the shop's cart
/// identifiers are written, never the personal data typed in the checkout form.
class CartStorage {
  static const String storageKey = 'guest_cart_v1';

  Future<void> save(StoredCart cart) async {
    final preferences = await SharedPreferences.getInstance();

    if (cart.items.isEmpty) {
      await preferences.remove(storageKey);
      return;
    }

    await preferences.setString(
      storageKey,
      jsonEncode({
        'id_cart': cart.idCart,
        'cart_key': cart.cartKey,
        'items': [
          for (final item in cart.items)
            {
              'product': item.product.toJson(),
              'id_product_attribute': item.attributeId,
              'id_customization': item.customizationId,
              'quantity': item.quantity,
            },
        ],
      }),
    );
  }

  Future<StoredCart?> load() async {
    final preferences = await SharedPreferences.getInstance();
    final storedValue = preferences.getString(storageKey);

    if (storedValue == null) {
      return null;
    }

    try {
      final json = jsonDecode(storedValue) as Map<String, dynamic>;

      return StoredCart(
        idCart: json['id_cart'] as int?,
        cartKey: json['cart_key'] as String?,
        items: [
          for (final item in (json['items'] as List).cast<Map<String, dynamic>>())
            CartItemModel(
              product: ProductModel.fromJson(item['product'] as Map<String, dynamic>),
              attributeId: item['id_product_attribute'] as int,
              customizationId: item['id_customization'] as int,
              quantity: item['quantity'] as int,
            ),
        ],
      );
    } catch (exception) {
      AppLog.e('CART RESTORE FAILURE: $exception');
      await preferences.remove(storageKey);

      return null;
    }
  }
}
