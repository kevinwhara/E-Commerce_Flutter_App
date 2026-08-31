class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.price,
    this.oldPrice,
    this.rating = 4.8,
    this.reviewCount = 120,
    this.description =
        'Produk berkualitas pilihan dengan desain modern dan nyaman digunakan.',
  });

  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final double price;
  final double? oldPrice;
  final double rating;
  final int reviewCount;
  final String description;

  int get discountPercent =>
      oldPrice == null || oldPrice! <= 0 || price >= oldPrice!
      ? 0
      : (((oldPrice! - price) / oldPrice!) * 100).round().clamp(0, 100);
}

class CartItem {
  CartItem({required this.product, this.quantity = 1, this.selected = true});
  final Product product;
  int quantity;
  bool selected;
  double get total => product.price * quantity;
}
