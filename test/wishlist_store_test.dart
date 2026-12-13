import 'package:flutter_test/flutter_test.dart';
import 'package:online_shopping/model/product.dart';
import 'package:online_shopping/model/wishlist_store.dart';

void main() {
  final store = WishlistStore.instance;

  setUp(() {
    store.clear();
  });

  test('adds and removes a product from the wishlist', () {
    final product = sampleProducts.first;

    store.add(product);

    expect(store.contains(product), isTrue);
    expect(store.products, [product]);

    store.remove(product);

    expect(store.contains(product), isFalse);
    expect(store.products, isEmpty);
  });

  test('does not add the same product twice', () {
    final product = sampleProducts.first;

    store.add(product);
    store.add(product);

    expect(store.products, [product]);
  });
}
