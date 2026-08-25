import 'package:flutter/foundation.dart';
import '../data/mock_catalog.dart';
import '../models/product.dart';

class ShopState extends ChangeNotifier {
  ShopState._();
  static final instance = ShopState._();

  final List<CartItem> cart = [];
  final Set<String> wishlist = {};

  int get cartCount => cart.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal => cart
      .where((item) => item.selected)
      .fold(0, (sum, item) => sum + item.total);
  double get shipping => subtotal == 0 || subtotal > 100 ? 0 : 8;
  double get total => subtotal + shipping;
  bool isFavorite(Product product) => wishlist.contains(product.id);

  void toggleFavorite(Product product) {
    wishlist.contains(product.id)
        ? wishlist.remove(product.id)
        : wishlist.add(product.id);
    notifyListeners();
  }

  void addToCart(Product product) {
    final existing = cart
        .where((item) => item.product.id == product.id)
        .firstOrNull;
    if (existing == null)
      cart.add(CartItem(product: product));
    else
      existing.quantity++;
    notifyListeners();
  }

  void updateQuantity(CartItem item, int quantity) {
    if (quantity <= 0)
      cart.remove(item);
    else
      item.quantity = quantity;
    notifyListeners();
  }

  void toggleSelected(CartItem item) {
    item.selected = !item.selected;
    notifyListeners();
  }

  void remove(CartItem item) {
    cart.remove(item);
    notifyListeners();
  }

  void clearCart() {
    cart.clear();
    notifyListeners();
  }

  List<Product> get favoriteProducts =>
      products.where((product) => wishlist.contains(product.id)).toList();
}
