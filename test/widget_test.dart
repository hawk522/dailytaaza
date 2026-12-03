import 'package:daily_taaza/data/catalog_data.dart';
import 'package:daily_taaza/main.dart';
import 'package:daily_taaza/models/models.dart';
import 'package:daily_taaza/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppState catalog, cart & 1 Rs Room rules', () {
    test('catalog has 17 store products and 5 deal items', () {
      expect(CatalogData.storeProducts.length, 17);
      expect(CatalogData.dealProducts.length, 5);
      expect(CatalogData.categories.length, 5);
    });

    test('delivery fee is 29 up to 99 and FREE above 99', () {
      final state = AppState();
      final milk = CatalogData.findById(1)!; // ₹62
      expect(state.addToCart(milk), isNull);
      expect(state.itemTotal, 62);
      expect(state.deliveryFee, 29);
      expect(state.grandTotal, 91);

      state.incrementItem(milk.id); // ₹124
      expect(state.itemTotal, 124);
      expect(state.deliveryFee, 0);
      expect(state.grandTotal, 124);
    });

    test('1 Rs Room unlocks at 199, caps at 1 unit, and auto-prunes below 199', () {
      final state = AppState();
      final milk = CatalogData.findById(1)!; // ₹62
      final gobhi = CatalogData.findById(18)!; // ₹1 deal
      final dhaniya = CatalogData.findById(19)!; // ₹1 deal

      state.addToCart(milk);
      expect(state.isOneRsRoomUnlocked, isFalse);
      expect(state.addToCart(gobhi), isNotNull);

      // Reach ₹248 (4 x ₹62)
      state.incrementItem(milk.id);
      state.incrementItem(milk.id);
      state.incrementItem(milk.id);
      expect(state.isOneRsRoomUnlocked, isTrue);

      // Pick 1 deal item
      expect(state.addToCart(gobhi), isNull);
      expect(state.quantityOf(gobhi.id), 1);

      // Incrementing deal item in cart is blocked (stays at 1)
      state.incrementItem(gobhi.id);
      expect(state.quantityOf(gobhi.id), 1);

      // Picking a second deal item is blocked
      expect(state.addToCart(dhaniya), isNotNull);

      // Dropping below ₹199 auto-removes deal item
      state.decrementItem(milk.id); // ₹186
      expect(state.isOneRsRoomUnlocked, isFalse);
      expect(state.quantityOf(gobhi.id), 0);
    });

    test('search, category filter, and sorting work accurately', () {
      final state = AppState();
      state.setSearchQuery('paneer');
      expect(state.filteredShopProducts.map((p) => p.name), ['Malai Paneer']);

      state.clearSearch();
      state.selectCategory(2); // Bakery
      expect(state.filteredShopProducts.length, 2);

      state.selectCategory(null);
      state.setSortOption(SortOption.priceLowToHigh);
      expect(state.filteredShopProducts.first.name, 'Potato');
      expect(state.filteredShopProducts.last.name, 'Roasted Almonds');
    });
  });

  group('DailyTaazaApp widget flows', () {
    testWidgets('Home hero search filters Shop and adding item updates Basket', (
      WidgetTester tester,
    ) async {
      final state = AppState();
      await tester.pumpWidget(DailyTaazaApp(state: state));

      expect(find.text('Roz ka saamaan, ghar tak taaza.'), findsOneWidget);

      // Enter query in Home hero search and tap Shop all
      final heroSearch = find.widgetWithText(TextField, 'Search for essentials…');
      await tester.enterText(heroSearch, 'paneer');
      await tester.tap(find.text('Shop all'));
      await tester.pumpAndSettle();

      expect(find.text('Results for paneer'), findsOneWidget);
      expect(find.text('Malai Paneer'), findsOneWidget);

      // Scroll add button into view and add Malai Paneer to cart
      final addButton = find.byIcon(Icons.add).first;
      await tester.ensureVisible(addButton);
      await tester.pumpAndSettle();
      await tester.tap(addButton);
      await tester.pumpAndSettle();

      expect(find.text('1 item · ₹95'), findsOneWidget);

      // Open Basket tab
      await tester.tap(find.text('View cart'));
      await tester.pumpAndSettle();

      expect(find.text('My basket'), findsOneWidget);

      // Scroll down to Checkout button and verify validation prevents empty submit
      final checkoutBtn = find.text('Proceed to checkout · ₹124');
      await tester.scrollUntilVisible(
        checkoutBtn,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(checkoutBtn, findsOneWidget);
      await tester.tap(checkoutBtn);
      await tester.pumpAndSettle();

      expect(find.text('Checkout'), findsOneWidget);
      final placeOrderBtn = find.text('Place order · ₹124');
      await tester.scrollUntilVisible(
        placeOrderBtn,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(placeOrderBtn);
      await tester.pumpAndSettle();

      expect(find.text('Full name is required'), findsOneWidget);
    });
  });
}
