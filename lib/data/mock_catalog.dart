import '../models/product.dart';

const categories = ['Semua', 'Outfit', 'Makanan', 'Skincare', 'Elektronik'];

const products = [
  Product(
    id: 'macbook',
    name: 'MacBook Air',
    category: 'Elektronik',
    imageUrl:
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=700',
    price: 12990000,
    oldPrice: 14990000,
  ),
  Product(
    id: 'ayam',
    name: 'Ayam Bakar Madu',
    category: 'Makanan',
    imageUrl:
        'https://images.unsplash.com/photo-1532550907401-a500c9a57435?w=700',
    price: 65000,
    oldPrice: 85000,
  ),
  Product(
    id: 'iphone',
    name: 'iPhone Pro Max',
    category: 'Elektronik',
    imageUrl:
        'https://images.unsplash.com/photo-1726587912121-ea21fcc57ff8?q=80&w=1760&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    price: 9990000,
    oldPrice: 11990000,
  ),
  Product(
    id: 'skincare',
    name: 'Daily Glow Set',
    category: 'Skincare',
    imageUrl: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=700',
    price: 42000,
  ),
  Product(
    id: 'outfit',
    name: 'Linen Essential Shirt',
    category: 'Outfit',
    imageUrl:
        'https://images.unsplash.com/photo-1445205170230-053b83016050?w=700',
    price: 55000,
    oldPrice: 70000,
  ),
  Product(
    id: 'camera',
    name: 'Vintage Camera',
    category: 'Elektronik',
    imageUrl:
        'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=700',
    price: 280000,
  ),
  Product(
    id: 'sneakers',
    name: 'Everyday Runner Sneakers',
    category: 'Outfit',
    imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=700',
    price: 89000,
    oldPrice: 120000,
  ),
  Product(
    id: 'hoodie',
    name: 'Essential Cotton Hoodie',
    category: 'Outfit',
    imageUrl: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=700',
    price: 68000,
  ),
  Product(
    id: 'sushi',
    name: 'Fresh Sushi Platter',
    category: 'Makanan',
    imageUrl:
        'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=700',
    price: 32000,
    oldPrice: 40000,
  ),
  Product(
    id: 'coffee',
    name: 'Roasted Coffee Beans',
    category: 'Makanan',
    imageUrl:
        'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=700',
    price: 18000,
  ),
  Product(
    id: 'cake',
    name: 'Strawberry Cream Cake',
    category: 'Makanan',
    imageUrl:
        'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=700',
    price: 25000,
  ),
  Product(
    id: 'serum',
    name: 'Hydrating Face Serum',
    category: 'Skincare',
    imageUrl:
        'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=700',
    price: 35000,
    oldPrice: 45000,
  ),
  Product(
    id: 'sunscreen',
    name: 'Daily UV Sunscreen',
    category: 'Skincare',
    imageUrl: 'https://images.unsplash.com/photo-1556229010-6c3f2c9ca5f8?w=700',
    price: 22000,
  ),
  Product(
    id: 'headphones',
    name: 'Wireless Studio Headphones',
    category: 'Elektronik',
    imageUrl:
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=700',
    price: 149000,
    oldPrice: 180000,
  ),
  Product(
    id: 'watch',
    name: 'Minimal Smart Watch',
    category: 'Elektronik',
    imageUrl:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=700',
    price: 199000,
  ),
  Product(
    id: 'keyboard',
    name: 'Compact Mechanical Keyboard',
    category: 'Elektronik',
    imageUrl:
        'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=700',
    price: 75000,
    oldPrice: 95000,
  ),
];

const categoryImages = {
  'Outfit':
      'https://images.unsplash.com/photo-1445205170230-053b83016050?w=300',
  'Makanan':
      'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=300',
  'Skincare': 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=300',
  'Elektronik':
      'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=300',
};
