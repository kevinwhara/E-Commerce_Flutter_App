import 'package:flutter/foundation.dart';
import '../data/mock_catalog.dart';
import '../models/product.dart';
import '../models/wallet.dart';

class ShopState extends ChangeNotifier {
  ShopState._();
  static final instance = ShopState._();

  final List<CartItem> cart = [];
  final Set<String> wishlist = {};
  double walletBalance = 1250000;
  final List<WalletTransaction> transactions = [
    WalletTransaction(
      id: 'SP1001',
      type: TransactionType.topUp,
      title: 'Top Up',
      description: 'Saldo awal SpherePay',
      amount: 1250000,
      date: _initialDate,
    ),
  ];

  static final _initialDate = DateTime.now();

  int get cartCount => cart.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal => cart
      .where((item) => item.selected)
      .fold(0, (sum, item) => sum + item.total);
  double get shipping => subtotal == 0 || subtotal > 100000 ? 0 : 8000;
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

  void topUp(double amount, String method) {
    walletBalance += amount;
    transactions.insert(
      0,
      WalletTransaction(
        id: 'SP${DateTime.now().millisecondsSinceEpoch}',
        type: TransactionType.topUp,
        title: 'Top Up',
        description: method,
        amount: amount,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  bool payWithWallet(double amount, String description) {
    if (amount > walletBalance) return false;
    walletBalance -= amount;
    transactions.insert(
      0,
      WalletTransaction(
        id: 'SP${DateTime.now().millisecondsSinceEpoch}',
        type: TransactionType.purchase,
        title: 'Purchase',
        description: description,
        amount: amount,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
    return true;
  }

  bool sendMoney(double amount, String recipient) {
    if (amount > walletBalance) return false;
    walletBalance -= amount;
    transactions.insert(
      0,
      WalletTransaction(
        id: 'SP${DateTime.now().millisecondsSinceEpoch}',
        type: TransactionType.send,
        title: 'Send Money',
        description: 'Kepada $recipient',
        amount: amount,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
    return true;
  }
}
