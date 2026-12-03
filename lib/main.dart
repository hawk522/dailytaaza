import 'package:flutter/material.dart';
import 'models/models.dart';
import 'screens/cart_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/home_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/shop_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';
import 'widgets/common_widgets.dart';

void main() {
  runApp(const DailyTaazaApp());
}

class DailyTaazaApp extends StatefulWidget {
  const DailyTaazaApp({super.key, this.state});

  final AppState? state;

  @override
  State<DailyTaazaApp> createState() => _DailyTaazaAppState();
}

class _DailyTaazaAppState extends State<DailyTaazaApp> {
  late final AppState _appState = widget.state ?? AppState();

  @override
  void dispose() {
    if (widget.state == null) {
      _appState.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      state: _appState,
      child: MaterialApp(
        title: 'Daily Taaza',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const MainShell(),
      ),
    );
  }
}

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  void _openProduct(BuildContext context, AppState state, Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(
          product: product,
          onViewBasket: () => state.setTab(3),
        ),
      ),
    );
  }

  void _handleOrderPlaced(
    BuildContext context,
    AppState state,
    StoreOrder order,
  ) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Order ${order.id} confirmed!'),
        content: Text(
          'Your order of ₹${order.total} (${order.paymentMethod}) will arrive in 60 minutes.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              state.setTab(0);
            },
            child: const Text('Back to Home'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => OrderDetailScreen(order: order),
                ),
              );
            },
            child: const Text('Track order'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final tab = state.tabIndex;

    final body = switch (tab) {
      0 => HomeScreen(onOpenProduct: (p) => _openProduct(context, state, p)),
      1 => ShopScreen(onOpenProduct: (p) => _openProduct(context, state, p)),
      2 => const CategoriesScreen(),
      3 => CartScreen(
          onOpenProduct: (p) => _openProduct(context, state, p),
          onOrderPlaced: (o) => _handleOrderPlaced(context, state, o),
        ),
      _ => const ProfileScreen(),
    };

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            DailyTaazaHeader(
              onLogoTap: () => state.setTab(0),
              onProfileTap: () => state.setTab(4),
              showSearchBar: tab <= 2,
            ),
            Expanded(
              child: Stack(
                children: [
                  body,
                  if (tab < 3)
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 12,
                      child: FloatingCartBar(onTap: () => state.setTab(3)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: state.setTab,
        backgroundColor: AppColors.surfaceWarm,
        indicatorColor: AppColors.softMint,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppColors.forestGreen),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront, color: AppColors.forestGreen),
            label: 'Shop',
          ),
          const NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view, color: AppColors.forestGreen),
            label: 'Categories',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: state.totalItemCount > 0,
              label: Text('${state.totalItemCount}'),
              backgroundColor: AppColors.terracotta,
              child: const Icon(Icons.shopping_basket_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: state.totalItemCount > 0,
              label: Text('${state.totalItemCount}'),
              backgroundColor: AppColors.terracotta,
              child: const Icon(Icons.shopping_basket,
                  color: AppColors.forestGreen),
            ),
            label: 'Basket',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppColors.forestGreen),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
