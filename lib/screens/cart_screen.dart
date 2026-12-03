import 'package:flutter/material.dart';
import '../data/catalog_data.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({
    super.key,
    required this.onOpenProduct,
    required this.onOrderPlaced,
  });

  final ValueChanged<Product> onOpenProduct;
  final ValueChanged<StoreOrder> onOrderPlaced;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final items = state.cartItems;

    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.softMint,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.shopping_basket_outlined,
                  size: 36,
                  color: AppColors.forestGreen,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Your basket is empty',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Add fresh milk, bread, vegetables, or daily staples to get started.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.5, color: AppColors.textMuted),
              ),
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: () => state.openShop(clearFilters: true),
                child: const Text('Start shopping'),
              ),
            ],
          ),
        ),
      );
    }

    final remainingFreeDelivery =
        (CatalogData.freeDeliveryThreshold + 1 - state.nonDealSubtotal)
            .clamp(0, 999);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'My basket',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColors.forestGreen,
                    ),
                  ),
                  Text(
                    '${itemCountLabel(state.totalItemCount)} in your basket',
                    style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {
                state.clearCart();
                showAppFeedback(context, 'Basket cleared');
              },
              child: const Text(
                'Clear basket',
                style: TextStyle(
                  color: AppColors.error,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (state.deliveryFee > 0)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.softMint,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              'Add ₹$remainingFreeDelivery more for FREE delivery (currently ₹${CatalogData.deliveryFeeAmount}).',
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppColors.forestGreen,
              ),
            ),
          ),
        ...items.map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadii.card),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 64,
                  child: ProductArtwork(
                    product: item.product,
                    size: 64,
                    iconSize: 26,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.product.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        item.product.pack,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '₹${item.lineTotal}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14.5,
                          color: AppColors.forestGreen,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    IconButton(
                      tooltip: 'Remove from basket',
                      visualDensity: VisualDensity.compact,
                      onPressed: () => state.removeItem(item.product.id),
                      icon: const Icon(
                        Icons.delete_outline,
                        size: 20,
                        color: AppColors.textMuted,
                      ),
                    ),
                    QuantityStepper(
                      quantity: item.quantity,
                      canIncrement: !item.product.isDeal,
                      onDecrement: () => state.decrementItem(item.product.id),
                      onIncrement: () => state.incrementItem(item.product.id),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        OneRsRoomSection(onOpenProduct: onOpenProduct),
        const SizedBox(height: 16),
        BillDetailsCard(state: state),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () async {
            final placed = await Navigator.of(context).push<StoreOrder>(
              MaterialPageRoute(builder: (_) => const CheckoutScreen()),
            );
            if (placed != null) {
              onOrderPlaced(placed);
            }
          },
          child: Text('Proceed to checkout · ₹${state.grandTotal}'),
        ),
      ],
    );
  }
}

class BillDetailsCard extends StatelessWidget {
  const BillDetailsCard({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Bill details',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 16,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          _billRow(
            'Item total (${itemCountLabel(state.totalItemCount)})',
            '₹${state.itemTotal}',
          ),
          const SizedBox(height: 6),
          _billRow(
            'Delivery fee',
            state.deliveryFee == 0 ? 'FREE' : '₹${state.deliveryFee}',
            highlightValue: state.deliveryFee == 0,
          ),
          const Divider(height: 20, color: AppColors.border),
          _billRow(
            'To pay',
            '₹${state.grandTotal}',
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _billRow(
    String label,
    String value, {
    bool isBold = false,
    bool highlightValue = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 15 : 13.5,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
            color: isBold ? AppColors.textPrimary : AppColors.textMuted,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16 : 13.5,
            fontWeight: isBold || highlightValue ? FontWeight.w800 : FontWeight.w600,
            color: highlightValue || isBold
                ? AppColors.forestGreen
                : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
