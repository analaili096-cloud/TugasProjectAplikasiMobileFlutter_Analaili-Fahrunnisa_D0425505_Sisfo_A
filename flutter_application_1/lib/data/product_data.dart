import '../models/product.dart';

const products = <Product>[
  Product(
    id: 'classic-latte',
    name: 'Classic Matcha Latte',
    description:
        'Matcha ceremonial grade dari Uji, Jepang berpadu dengan susu segar yang lembut.',
    price: 25000,
    category: 'Matcha Latte',
    imageUrl:
        'https://images.unsplash.com/photo-1515823064-d6e0c04616a7?auto=format&fit=crop&w=900&q=85',
    label: 'Best Seller',
  ),
  Product(
    id: 'strawberry-matcha',
    name: 'Strawberry Matcha',
    description:
        'Lapisan stroberi segar yang manis bertemu aroma matcha premium.',
    price: 30000,
    category: 'Strawberry Matcha',
    imageUrl:
        'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=900&q=85',
    label: 'New',
  ),
  Product(
    id: 'pure-matcha',
    name: 'Premium Pure Matcha',
    description:
        'Matcha murni dengan karakter umami yang kaya, dikocok secara tradisional.',
    price: 28000,
    category: 'Pure Matcha',
    imageUrl:
        'https://images.unsplash.com/photo-1544787219-7f47ccb76574?auto=format&fit=crop&w=900&q=85',
  ),
  Product(
    id: 'iced-latte',
    name: 'Iced Matcha Latte',
    description: 'Matcha creamy dengan es yang menyegarkan untuk hari cerah.',
    price: 27000,
    category: 'Matcha Latte',
    imageUrl:
        'https://images.unsplash.com/photo-1576092768241-dec231879fc3?auto=format&fit=crop&w=900&q=85',
  ),
  Product(
    id: 'matcha-frappe',
    name: 'Matcha Frappe',
    description: 'Matcha dingin diblender lembut dengan topping whipped cream.',
    price: 32000,
    category: 'Matcha Frappe',
    imageUrl:
        'https://images.unsplash.com/photo-1546173159-315724a31696?auto=format&fit=crop&w=900&q=85',
    label: 'Favorit',
  ),
  Product(
    id: 'cream-cheese',
    name: 'Matcha Cream Cheese',
    description:
        'Matcha latte khas kami dengan foam cream cheese gurih di atasnya.',
    price: 35000,
    category: 'Matcha Latte',
    imageUrl:
        'https://images.unsplash.com/photo-1517701604599-bb29b565090c?auto=format&fit=crop&w=900&q=85',
  ),
  Product(
    id: 'matcha-croissant',
    name: 'Matcha Croissant',
    description:
        'Pastry berlapis renyah dengan isian krim matcha buatan sendiri.',
    price: 22000,
    category: 'Matcha Snacks',
    imageUrl:
        'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=900&q=85',
  ),
  Product(
    id: 'matcha-cheesecake',
    name: 'Matcha Cheesecake',
    description:
        'Cheesecake lembut dengan sentuhan matcha autentik dan rasa seimbang.',
    price: 38000,
    category: 'Matcha Dessert',
    imageUrl:
        'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=900&q=85',
    label: 'Best Seller',
  ),
];

const categories = [
  'Semua',
  'Matcha Latte',
  'Pure Matcha',
  'Strawberry Matcha',
  'Matcha Frappe',
  'Matcha Dessert',
  'Matcha Snacks',
];
