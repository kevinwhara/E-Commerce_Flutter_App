import '../models/product.dart';

const categories = ['Semua', 'Outfit', 'Makanan', 'Skincare', 'Elektronik'];

const products = [
  Product(
    id: 'macbook',
    name: 'MacBook Air',
    category: 'Elektronik',
    imageUrl:
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=700',
    price: 1299,
    oldPrice: 1499,
  ),
  Product(
    id: 'ayam',
    name: 'Ayam Bakar Madu',
    category: 'Makanan',
    imageUrl:
        'https://images.unsplash.com/photo-1532550907401-a500c9a57435?w=700',
    price: 65,
    oldPrice: 85,
  ),
  Product(
    id: 'iphone',
    name: 'iPhone Pro Max',
    category: 'Elektronik',
    imageUrl:
        'https://images.unsplash.com/photo-1592286927505-2fd0c0e1f5d6?w=700',
    price: 999,
    oldPrice: 1199,
  ),
  Product(
    id: 'skincare',
    name: 'Daily Glow Set',
    category: 'Skincare',
    imageUrl: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=700',
    price: 42,
  ),
  Product(
    id: 'outfit',
    name: 'Linen Essential Shirt',
    category: 'Outfit',
    imageUrl:
        'https://images.unsplash.com/photo-1445205170230-053b83016050?w=700',
    price: 55,
    oldPrice: 70,
  ),
  Product(
    id: 'camera',
    name: 'Vintage Camera',
    category: 'Elektronik',
    imageUrl:
        'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=700',
    price: 280,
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
