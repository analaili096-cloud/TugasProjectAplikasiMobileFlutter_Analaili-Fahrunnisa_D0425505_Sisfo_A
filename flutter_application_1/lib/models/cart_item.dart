import 'product.dart';

typedef AddToCartCallback = void Function(
  Product product, {
  String? size,
  int? quantity,
  String? sugar,
  String? ice,
});

class CartItem {
  CartItem({
    required this.product,
    required this.size,
    this.sugar = 'Normal',
    this.ice = 'Normal Ice',
    this.quantity = 1,
  });

  final Product product;
  final String size;
  final String sugar;
  final String ice;
  int quantity;

  int get unitPrice {
    switch (size) {
      case 'Large':
        return product.price + 10000;
      case 'Small':
        return product.price - 3000;
      default:
        return product.price;
    }
  }

  int get totalPrice => unitPrice * quantity;
}
