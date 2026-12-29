import 'package:flutter_test/flutter_test.dart';
import 'package:pharos/core/services/cart_storage.dart';
import 'package:pharos/data/models/cart_model.dart';
import 'package:pharos/data/models/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const product = ProductModel(id: 7, name: 'Headphones', price: 499, stockQuantity: 3);

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('restores items, quantities and cart identifiers', () async {
    await CartStorage().save(
      StoredCart(
        items: [CartItemModel(product: product, attributeId: 2, quantity: 3)],
        idCart: 41,
        cartKey: 'key',
      ),
    );

    final restored = await CartStorage().load();

    expect(restored!.idCart, 41);
    expect(restored.cartKey, 'key');
    expect(restored.items.single.key, '7_2_0');
    expect(restored.items.single.quantity, 3);
    expect(restored.items.single.product.price, 499);
    expect(restored.items.single.product.stockQuantity, 3);
  });

  test('forgets the cart once it is empty', () async {
    final storage = CartStorage();
    await storage.save(StoredCart(items: [CartItemModel(product: product)]));

    await storage.save(const StoredCart(items: []));

    expect(await storage.load(), isNull);
  });

  test('drops a value that cannot be read', () async {
    SharedPreferences.setMockInitialValues({CartStorage.storageKey: 'not json'});

    expect(await CartStorage().load(), isNull);
  });
}
