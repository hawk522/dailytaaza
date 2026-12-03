import 'package:flutter/material.dart';

enum SortOption {
  featured('Featured'),
  priceLowToHigh('Price: low to high'),
  priceHighToLow('Price: high to low'),
  nameAZ('Name A–Z');

  const SortOption(this.label);
  final String label;
}

class StoreCategory {
  const StoreCategory({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.itemCount,
    required this.icon,
    required this.bgColor,
    required this.accentColor,
  });

  final int id;
  final String name;
  final String subtitle;
  final int itemCount;
  final IconData icon;
  final Color bgColor;
  final Color accentColor;
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.categoryName,
    required this.pack,
    required this.price,
    required this.description,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    this.isDeal = false,
  });

  final int id;
  final String name;
  final int categoryId;
  final String categoryName;
  final String pack;
  final int price;
  final String description;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final bool isDeal;
}

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  int get lineTotal => product.price * quantity;

  CartItem copyWith({int? quantity}) =>
      CartItem(product: product, quantity: quantity ?? this.quantity);
}

class DeliveryAddress {
  const DeliveryAddress({
    this.fullName = '',
    this.mobile = '',
    this.house = '',
    this.area = '',
    this.city = '',
    this.pincode = '',
  });

  final String fullName;
  final String mobile;
  final String house;
  final String area;
  final String city;
  final String pincode;

  bool get isComplete =>
      fullName.trim().isNotEmpty &&
      validateMobile(mobile) == null &&
      house.trim().isNotEmpty &&
      area.trim().isNotEmpty &&
      city.trim().isNotEmpty &&
      validatePincode(pincode) == null;

  /// Human-readable one-line summary for Home & Profile (fixes concatenated mobile/house).
  String get formattedSummary {
    final parts = <String>[
      if (fullName.trim().isNotEmpty) fullName.trim(),
      if (mobile.trim().isNotEmpty) mobile.trim(),
      if (house.trim().isNotEmpty) house.trim(),
      if (area.trim().isNotEmpty) area.trim(),
      if (city.trim().isNotEmpty && pincode.trim().isNotEmpty)
        '${city.trim()} ${pincode.trim()}'
      else if (city.trim().isNotEmpty)
        city.trim()
      else if (pincode.trim().isNotEmpty)
        pincode.trim(),
    ];
    return parts.join(', ');
  }

  String get shortLocation {
    if (city.trim().isNotEmpty && pincode.trim().isNotEmpty) {
      return '${city.trim()} ${pincode.trim()}';
    }
    if (city.trim().isNotEmpty) return city.trim();
    return 'Home, Bengaluru 560001';
  }

  static String? validateRequired(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  static String? validateMobile(String? value) {
    final trimmed = value?.trim() ?? '';
    if (!RegExp(r'^[6-9]\d{9}$').hasMatch(trimmed)) {
      return 'Enter a valid 10-digit mobile number';
    }
    return null;
  }

  static String? validatePincode(String? value) {
    final trimmed = value?.trim() ?? '';
    if (!RegExp(r'^\d{6}$').hasMatch(trimmed)) {
      return 'Enter a valid 6-digit pincode';
    }
    return null;
  }
}

class StoreOrder {
  const StoreOrder({
    required this.id,
    required this.createdAt,
    required this.items,
    required this.itemTotal,
    required this.deliveryFee,
    required this.total,
    required this.address,
    required this.paymentMethod,
    this.status = 'Confirmed · Out in 60 mins',
  });

  final String id;
  final DateTime createdAt;
  final List<CartItem> items;
  final int itemTotal;
  final int deliveryFee;
  final int total;
  final DeliveryAddress address;
  final String paymentMethod;
  final String status;

  int get totalUnits => items.fold(0, (sum, item) => sum + item.quantity);
}

class UserAccount {
  const UserAccount({required this.name, required this.email});

  final String name;
  final String email;

  String get initial {
    final trimmed = name.trim();
    return trimmed.isEmpty ? 'U' : trimmed[0].toUpperCase();
  }
}
