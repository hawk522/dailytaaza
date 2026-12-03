import 'package:material_ui/material_ui.dart';
import '../models/models.dart';

class CatalogData {
  static const int freeDeliveryThreshold = 99;
  static const int deliveryFeeAmount = 29;
  static const int oneRsRoomThreshold = 199;

  static const List<StoreCategory> categories = [
    StoreCategory(
      id: 1,
      name: 'Dairy & Eggs',
      subtitle: 'Milk, paneer & farm eggs',
      itemCount: 4,
      icon: Icons.egg_alt_outlined,
      bgColor: Color(0xFFEAF5EE),
      accentColor: Color(0xFF175432),
    ),
    StoreCategory(
      id: 2,
      name: 'Bakery',
      subtitle: 'Fresh loaves & seeded buns',
      itemCount: 2,
      icon: Icons.bakery_dining_outlined,
      bgColor: Color(0xFFFFF5E9),
      accentColor: Color(0xFFB8620A),
    ),
    StoreCategory(
      id: 3,
      name: 'Fruits & Vegetables',
      subtitle: 'Farm picked this morning',
      itemCount: 5,
      icon: Icons.eco_outlined,
      bgColor: Color(0xFFECF7E8),
      accentColor: Color(0xFF2B6E2A),
    ),
    StoreCategory(
      id: 4,
      name: 'Staples',
      subtitle: 'Atta, rice, dal & cold-pressed oil',
      itemCount: 4,
      icon: Icons.rice_bowl_outlined,
      bgColor: Color(0xFFFAF1E4),
      accentColor: Color(0xFF7A3E00),
    ),
    StoreCategory(
      id: 5,
      name: 'Snacks & Drinks',
      subtitle: 'Assam chai & roasted nuts',
      itemCount: 2,
      icon: Icons.local_cafe_outlined,
      bgColor: Color(0xFFF3EFE8),
      accentColor: Color(0xFF5D4037),
    ),
  ];

  /// 17 storefront products in exact Daily Taaza featured display order:
  /// 1, 2, 3, 5, 7, 8, 11, 15, 16, 17, 4, 6, 9, 10, 12, 13, 14
  static const List<Product> storeProducts = [
    Product(
      id: 1,
      name: 'Taaza Doodh 1L',
      categoryId: 1,
      categoryName: 'Dairy & Eggs',
      pack: '1 L · Fresh pouch',
      price: 62,
      description: 'Fresh toned milk in a handy pouch, delivered chilled.',
      icon: Icons.local_drink_outlined,
      bgColor: Color(0xFFEAF5EE),
      iconColor: Color(0xFF175432),
    ),
    Product(
      id: 2,
      name: 'Farm Fresh Eggs',
      categoryId: 1,
      categoryName: 'Dairy & Eggs',
      pack: '6 pcs · Free range',
      price: 80,
      description: 'Clean, protein-rich free-range brown eggs packed daily.',
      icon: Icons.egg_outlined,
      bgColor: Color(0xFFFFF5E9),
      iconColor: Color(0xFFB8620A),
    ),
    Product(
      id: 3,
      name: 'Amul Milk',
      categoryId: 1,
      categoryName: 'Dairy & Eggs',
      pack: '1 kg',
      price: 72,
      description: 'Rich full-cream milk ideal for tea, curd, and desserts.',
      icon: Icons.water_drop_outlined,
      bgColor: Color(0xFFE8F2FA),
      iconColor: Color(0xFF1D4ED8),
    ),
    Product(
      id: 5,
      name: 'Whole Wheat Bread',
      categoryId: 2,
      categoryName: 'Bakery',
      pack: '400 g · Wholegrain',
      price: 45,
      description: 'Soft 100% wholegrain loaf baked fresh every morning.',
      icon: Icons.breakfast_dining_outlined,
      bgColor: Color(0xFFFFF3E0),
      iconColor: Color(0xFF9A4D00),
    ),
    Product(
      id: 7,
      name: 'Fresh Tomatoes',
      categoryId: 3,
      categoryName: 'Fruits & Vegetables',
      pack: '500 g · Farm picked',
      price: 25,
      description: 'Juicy red local tomatoes harvested at peak ripeness.',
      icon: Icons.circle,
      bgColor: Color(0xFFFEECEB),
      iconColor: Color(0xFFC62828),
    ),
    Product(
      id: 8,
      name: 'Bananas',
      categoryId: 3,
      categoryName: 'Fruits & Vegetables',
      pack: '1 kg · Ripe',
      price: 50,
      description: 'Naturally sweet, spot-free yellow bananas for daily energy.',
      icon: Icons.spa_outlined,
      bgColor: Color(0xFFFEF9DB),
      iconColor: Color(0xFFB45309),
    ),
    Product(
      id: 11,
      name: 'Chakki Atta',
      categoryId: 4,
      categoryName: 'Staples',
      pack: '5 kg · Whole wheat',
      price: 250,
      description: 'Stone-ground MP Sharbati wheat flour for soft rotis.',
      icon: Icons.grain,
      bgColor: Color(0xFFF8EFE2),
      iconColor: Color(0xFF7A3E00),
    ),
    Product(
      id: 15,
      name: 'Masala Chai',
      categoryId: 5,
      categoryName: 'Snacks & Drinks',
      pack: '250 g · Assam',
      price: 140,
      description: 'Bold Assam CTC leaves blended with cardamom and ginger.',
      icon: Icons.local_cafe_outlined,
      bgColor: Color(0xFFF3ECE6),
      iconColor: Color(0xFF5D4037),
    ),
    Product(
      id: 16,
      name: 'Roasted Almonds',
      categoryId: 5,
      categoryName: 'Snacks & Drinks',
      pack: '250 g · Lightly salted',
      price: 320,
      description: 'Crunchy California almonds slow-roasted with sea salt.',
      icon: Icons.cookie_outlined,
      bgColor: Color(0xFFFAF0E4),
      iconColor: Color(0xFF8D4E11),
    ),
    Product(
      id: 17,
      name: 'Potato',
      categoryId: 3,
      categoryName: 'Fruits & Vegetables',
      pack: '1 kg',
      price: 9,
      description: 'Clean, firm everyday potatoes washed and sorted by hand.',
      icon: Icons.eco_outlined,
      bgColor: Color(0xFFF5EFE6),
      iconColor: Color(0xFF795548),
    ),
    Product(
      id: 4,
      name: 'Malai Paneer',
      categoryId: 1,
      categoryName: 'Dairy & Eggs',
      pack: '200 g · Fresh',
      price: 95,
      description: 'Soft, creamy cottage cheese block made from fresh milk.',
      icon: Icons.grid_view_rounded,
      bgColor: Color(0xFFEDF7F0),
      iconColor: Color(0xFF175432),
    ),
    Product(
      id: 6,
      name: 'Multigrain Buns',
      categoryId: 2,
      categoryName: 'Bakery',
      pack: '4 pcs · Seeded',
      price: 40,
      description: 'Fluffy buns topped with sesame, flax, and sunflower seeds.',
      icon: Icons.bakery_dining_outlined,
      bgColor: Color(0xFFFFF4E3),
      iconColor: Color(0xFFB8620A),
    ),
    Product(
      id: 9,
      name: 'Onions',
      categoryId: 3,
      categoryName: 'Fruits & Vegetables',
      pack: '1 kg · Nashik',
      price: 38,
      description: 'Crisp, flavourful Nashik red onions for everyday cooking.',
      icon: Icons.adjust_outlined,
      bgColor: Color(0xFFF8ECF5),
      iconColor: Color(0xFF7B1FA2),
    ),
    Product(
      id: 10,
      name: 'Baby Spinach',
      categoryId: 3,
      categoryName: 'Fruits & Vegetables',
      pack: '250 g · Tender',
      price: 30,
      description: 'Tender, triple-washed green spinach leaves picked at dawn.',
      icon: Icons.energy_savings_leaf_outlined,
      bgColor: Color(0xFFE7F5E9),
      iconColor: Color(0xFF1B5E20),
    ),
    Product(
      id: 12,
      name: 'Basmati Rice',
      categoryId: 4,
      categoryName: 'Staples',
      pack: '1 kg · Aged',
      price: 180,
      description: 'Long-grain aromatic aged basmati rice for pulao and biryani.',
      icon: Icons.rice_bowl_outlined,
      bgColor: Color(0xFFFAF4E8),
      iconColor: Color(0xFF7A3E00),
    ),
    Product(
      id: 13,
      name: 'Toor Dal',
      categoryId: 4,
      categoryName: 'Staples',
      pack: '1 kg · Unpolished',
      price: 165,
      description: 'Naturally unpolished arhar dal with rich homestyle taste.',
      icon: Icons.scatter_plot_outlined,
      bgColor: Color(0xFFFEF5E2),
      iconColor: Color(0xFFB45309),
    ),
    Product(
      id: 14,
      name: 'Mustard Oil',
      categoryId: 4,
      categoryName: 'Staples',
      pack: '1 L · Cold pressed',
      price: 210,
      description: 'Kachi ghani cold-pressed mustard oil with authentic aroma.',
      icon: Icons.oil_barrel_outlined,
      bgColor: Color(0xFFFCF4D9),
      iconColor: Color(0xFFA16207),
    ),
  ];

  /// 5 "1 Rs Room" deal items shown in exact order: Lemon (22), Gobhi (18), Dhaniya (19), Palak (20), Potato (21).
  static const List<Product> dealProducts = [
    Product(
      id: 22,
      name: 'Lemon',
      categoryId: 3,
      categoryName: '1 Rs Room',
      pack: '100 g',
      price: 1,
      description:
          '₹1 Room pack — Home page ke 1 Rs Room se milta hai, jab cart ₹199 ho jaye. Ek hi product le sakte hain.',
      icon: Icons.brightness_5_outlined,
      bgColor: Color(0xFFFEF9D9),
      iconColor: Color(0xFFB45309),
      isDeal: true,
    ),
    Product(
      id: 18,
      name: 'Gobhi',
      categoryId: 3,
      categoryName: '1 Rs Room',
      pack: '500 g · Fresh',
      price: 1,
      description:
          '₹1 Room pack — Home page ke 1 Rs Room se milta hai, jab cart ₹199 ho jaye. Ek hi product le sakte hain.',
      icon: Icons.filter_vintage_outlined,
      bgColor: Color(0xFFEAF5EE),
      iconColor: Color(0xFF175432),
      isDeal: true,
    ),
    Product(
      id: 19,
      name: 'Dhaniya',
      categoryId: 3,
      categoryName: '1 Rs Room',
      pack: '100 g · Fresh',
      price: 1,
      description:
          '₹1 Room pack — Home page ke 1 Rs Room se milta hai, jab cart ₹199 ho jaye. Ek hi product le sakte hain.',
      icon: Icons.eco_outlined,
      bgColor: Color(0xFFE7F5E9),
      iconColor: Color(0xFF1B5E20),
      isDeal: true,
    ),
    Product(
      id: 20,
      name: 'Palak',
      categoryId: 3,
      categoryName: '1 Rs Room',
      pack: '100 g · Fresh',
      price: 1,
      description:
          '₹1 Room pack — Home page ke 1 Rs Room se milta hai, jab cart ₹199 ho jaye. Ek hi product le sakte hain.',
      icon: Icons.energy_savings_leaf_outlined,
      bgColor: Color(0xFFEAF5EE),
      iconColor: Color(0xFF2E7D32),
      isDeal: true,
    ),
    Product(
      id: 21,
      name: 'Potato',
      categoryId: 3,
      categoryName: '1 Rs Room',
      pack: '500 g · Fresh',
      price: 1,
      description:
          '₹1 Room pack — Home page ke 1 Rs Room se milta hai, jab cart ₹199 ho jaye. Ek hi product le sakte hain.',
      icon: Icons.circle_outlined,
      bgColor: Color(0xFFF5EFE6),
      iconColor: Color(0xFF7A3E00),
      isDeal: true,
    ),
  ];

  static List<Product> get allProducts => [...storeProducts, ...dealProducts];

  static Product? findById(int id) {
    for (final product in allProducts) {
      if (product.id == id) return product;
    }
    return null;
  }

  static List<Product> relatedFor(Product product) {
    final sameCategory = storeProducts
        .where((p) => p.id != product.id && p.categoryId == product.categoryId)
        .toList();
    if (sameCategory.length >= 3) return sameCategory.take(3).toList();
    final others = storeProducts
        .where((p) => p.id != product.id && p.categoryId != product.categoryId)
        .take(3 - sameCategory.length);
    return [...sameCategory, ...others];
  }
}
