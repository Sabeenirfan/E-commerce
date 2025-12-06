import 'product.dart'; // Import the Product model

class CartItem {
  Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}
