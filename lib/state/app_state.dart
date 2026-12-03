import 'package:flutter/material.dart';
import '../data/catalog_data.dart';
import '../models/models.dart';

class AppState extends ChangeNotifier {
  int _tabIndex = 0;
  String _searchQuery = '';
  int? _selectedCategoryId;
  SortOption _sortOption = SortOption.featured;

  final Map<int, CartItem> _cart = {};
  final List<StoreOrder> _orders = [];

  UserAccount? _user;
  DeliveryAddress _address = const DeliveryAddress();

  int get tabIndex => _tabIndex;
  String get searchQuery => _searchQuery;
  int? get selectedCategoryId => _selectedCategoryId;
  SortOption get sortOption => _sortOption;

  UserAccount? get user => _user;
  bool get isSignedIn => _user != null;
  DeliveryAddress get address => _address;
  List<StoreOrder> get orders => List.unmodifiable(_orders);

  List<CartItem> get cartItems => _cart.values.toList(growable: false);

  /// Total unit count across all items in the basket (used consistently in badges & bills).
  int get totalItemCount =>
      _cart.values.fold(0, (sum, item) => sum + item.quantity);

  int get nonDealSubtotal => _cart.values
      .where((item) => !item.product.isDeal)
      .fold(0, (sum, item) => sum + item.lineTotal);

  int get itemTotal =>
      _cart.values.fold(0, (sum, item) => sum + item.lineTotal);

  int get deliveryFee {
    if (cartItems.isEmpty) return 0;
    return nonDealSubtotal > CatalogData.freeDeliveryThreshold
        ? 0
        : CatalogData.deliveryFeeAmount;
  }

  int get grandTotal => itemTotal + deliveryFee;

  bool get isOneRsRoomUnlocked =>
      nonDealSubtotal >= CatalogData.oneRsRoomThreshold;

  Product? get pickedDealProduct {
    for (final item in _cart.values) {
      if (item.product.isDeal) return item.product;
    }
    return null;
  }

  int quantityOf(int productId) => _cart[productId]?.quantity ?? 0;

  void setTab(int index) {
    if (_tabIndex == index) return;
    _tabIndex = index;
    notifyListeners();
  }

  void openShop({String? query, int? categoryId, bool clearFilters = false}) {
    if (clearFilters) {
      _searchQuery = '';
      _selectedCategoryId = null;
    }
    if (query != null) {
      _searchQuery = query;
    }
    if (categoryId != null) {
      _selectedCategoryId = categoryId;
    }
    _tabIndex = 1;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }

  void selectCategory(int? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  void setSortOption(SortOption option) {
    _sortOption = option;
    notifyListeners();
  }

  List<Product> get filteredShopProducts {
    final q = _searchQuery.trim().toLowerCase();
    var list = CatalogData.storeProducts.where((p) {
      final matchesCategory =
          _selectedCategoryId == null || p.categoryId == _selectedCategoryId;
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.categoryName.toLowerCase().contains(q) ||
          p.pack.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();

    switch (_sortOption) {
      case SortOption.featured:
        break;
      case SortOption.priceLowToHigh:
        list.sort((a, b) => a.price.compareTo(b.price));
      case SortOption.priceHighToLow:
        list.sort((a, b) => b.price.compareTo(a.price));
      case SortOption.nameAZ:
        list.sort((a, b) => a.name.compareTo(b.name));
    }
    return list;
  }

  /// Adds [product] to the cart. Enforces the 1 Rs Room cap of 1 unit total.
  /// Returns null on success, or an explanatory message if blocked by deal rules.
  String? addToCart(Product product) {
    if (product.isDeal) {
      if (!isOneRsRoomUnlocked) {
        return 'Add ₹${CatalogData.oneRsRoomThreshold - nonDealSubtotal} more to unlock the 1 Rs Room.';
      }
      final existingDeal = pickedDealProduct;
      if (existingDeal != null) {
        if (existingDeal.id == product.id) {
          return 'Ek hi 1 Rs Room product le sakte hain.';
        }
        return 'You already picked ${existingDeal.name}. Remove it first to switch.';
      }
      _cart[product.id] = CartItem(product: product, quantity: 1);
      notifyListeners();
      return null;
    }

    final existing = _cart[product.id];
    _cart[product.id] = CartItem(
      product: product,
      quantity: (existing?.quantity ?? 0) + 1,
    );
    notifyListeners();
    return null;
  }

  void incrementItem(int productId) {
    final existing = _cart[productId];
    if (existing == null) return;
    // Enforce the 1-unit limit on 1 Rs Room items inside the cart too.
    if (existing.product.isDeal) return;
    _cart[productId] = existing.copyWith(quantity: existing.quantity + 1);
    notifyListeners();
  }

  void decrementItem(int productId) {
    final existing = _cart[productId];
    if (existing == null) return;
    if (existing.quantity <= 1) {
      _cart.remove(productId);
    } else {
      _cart[productId] = existing.copyWith(quantity: existing.quantity - 1);
    }
    _pruneDealIfLocked();
    notifyListeners();
  }

  void removeItem(int productId) {
    _cart.remove(productId);
    _pruneDealIfLocked();
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  void _pruneDealIfLocked() {
    if (!isOneRsRoomUnlocked) {
      _cart.removeWhere((_, item) => item.product.isDeal);
    }
  }

  void signIn({required String email, String? name}) {
    final cleanEmail = email.trim();
    final derivedName = (name != null && name.trim().isNotEmpty)
        ? name.trim()
        : cleanEmail.split('@').first;
    _user = UserAccount(name: derivedName, email: cleanEmail);
    notifyListeners();
  }

  void signOut() {
    _user = null;
    notifyListeners();
  }

  void saveAddress(DeliveryAddress newAddress) {
    _address = newAddress;
    notifyListeners();
  }

  StoreOrder placeOrder({
    required DeliveryAddress deliveryAddress,
    String paymentMethod = 'Cash on delivery',
  }) {
    _address = deliveryAddress;
    final order = StoreOrder(
      id: 'DT-${1001 + _orders.length}',
      createdAt: DateTime.now(),
      items: cartItems,
      itemTotal: itemTotal,
      deliveryFee: deliveryFee,
      total: grandTotal,
      address: deliveryAddress,
      paymentMethod: paymentMethod,
    );
    _orders.insert(0, order);
    _cart.clear();
    notifyListeners();
    return order;
  }

  void reorder(StoreOrder order) {
    for (final item in order.items) {
      if (item.product.isDeal) continue;
      final existing = _cart[item.product.id];
      _cart[item.product.id] = CartItem(
        product: item.product,
        quantity: (existing?.quantity ?? 0) + item.quantity,
      );
    }
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree');
    return scope!.notifier!;
  }
}
