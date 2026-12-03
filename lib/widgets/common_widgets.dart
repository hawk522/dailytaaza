import 'package:flutter/material.dart';
import '../data/catalog_data.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

String itemCountLabel(int count) => count == 1 ? '1 item' : '$count items';

void showAppFeedback(BuildContext context, String message, {bool isError = false}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Text(message),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 72),
      duration: const Duration(seconds: 2),
      backgroundColor: isError ? AppColors.error : AppColors.forestGreen,
    ),
  );
}

class DailyTaazaBrandLogo extends StatelessWidget {
  const DailyTaazaBrandLogo({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.softMint,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              Icons.shopping_basket_rounded,
              color: AppColors.forestGreen,
              size: 20,
            ),
          ),
          const SizedBox(width: 8),
          RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
              children: [
                TextSpan(
                  text: 'Daily ',
                  style: TextStyle(color: AppColors.forestGreen),
                ),
                TextSpan(
                  text: 'Taaza',
                  style: TextStyle(color: AppColors.amber),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DailyTaazaHeader extends StatelessWidget {
  const DailyTaazaHeader({
    super.key,
    required this.onLogoTap,
    required this.onProfileTap,
    this.showSearchBar = true,
  });

  final VoidCallback onLogoTap;
  final VoidCallback onProfileTap;
  final bool showSearchBar;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    return Container(
      color: AppColors.surfaceWarm,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      child: Column(
        children: [
          Row(
            children: [
              DailyTaazaBrandLogo(onTap: onLogoTap),
              const Spacer(),
              InkWell(
                onTap: onProfileTap,
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.softMint,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        state.isSignedIn ? Icons.person : Icons.person_outline,
                        size: 18,
                        color: AppColors.forestGreen,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        state.isSignedIn ? state.user!.initial : 'Account',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.forestGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (showSearchBar) ...[
            const SizedBox(height: 10),
            _HeaderSearchField(),
          ],
        ],
      ),
    );
  }
}

class _HeaderSearchField extends StatefulWidget {
  @override
  State<_HeaderSearchField> createState() => _HeaderSearchFieldState();
}

class _HeaderSearchFieldState extends State<_HeaderSearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final q = AppStateScope.of(context).searchQuery;
    if (_controller.text != q) {
      _controller.text = q;
      _controller.selection = TextSelection.collapsed(offset: q.length);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            textInputAction: TextInputAction.search,
            onSubmitted: (value) => state.openShop(query: value),
            onChanged: (value) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search milk, atta, bread…',
              prefixIcon: const Icon(Icons.search, size: 20, color: AppColors.textMuted),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () {
                        _controller.clear();
                        state.clearSearch();
                        setState(() {});
                      },
                    )
                  : null,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            ),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () => state.openShop(query: _controller.text),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          child: const Text('Search'),
        ),
      ],
    );
  }
}

class ProductArtwork extends StatelessWidget {
  const ProductArtwork({
    super.key,
    required this.product,
    this.size = 96,
    this.iconSize = 38,
  });

  final Product product;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: double.infinity,
      decoration: BoxDecoration(
        color: product.bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: iconSize + 24,
            height: iconSize + 24,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.72),
              shape: BoxShape.circle,
            ),
            child: Icon(product.icon, color: product.iconColor, size: iconSize),
          ),
          if (product.isDeal)
            Positioned(
              top: 6,
              left: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.amber,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  '₹1 Deal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onOpenDetail,
  });

  final Product product;
  final VoidCallback onOpenDetail;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final qty = state.quantityOf(product.id);

    return InkWell(
      onTap: onOpenDetail,
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.card),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductArtwork(product: product, size: 92, iconSize: 36),
            const SizedBox(height: 8),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              product.pack,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹${product.price}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: AppColors.forestGreen,
                  ),
                ),
                if (qty == 0)
                  InkWell(
                    onTap: () {
                      final err = state.addToCart(product);
                      showAppFeedback(
                        context,
                        err ?? '${product.name} added to basket',
                        isError: err != null,
                      );
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 34,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.terracotta,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 18),
                    ),
                  )
                else
                  QuantityStepper(
                    quantity: qty,
                    canIncrement: !product.isDeal,
                    onDecrement: () => state.decrementItem(product.id),
                    onIncrement: () => state.incrementItem(product.id),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
    this.canIncrement = true,
  });

  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final bool canIncrement;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      decoration: BoxDecoration(
        color: AppColors.terracotta,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onDecrement,
            borderRadius: BorderRadius.circular(8),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Icon(Icons.remove, color: Colors.white, size: 16),
            ),
          ),
          Text(
            '$quantity',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
          InkWell(
            onTap: canIncrement ? onIncrement : null,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Icon(
                Icons.add,
                color: canIncrement ? Colors.white : Colors.white38,
                size: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OneRsRoomSection extends StatelessWidget {
  const OneRsRoomSection({
    super.key,
    required this.onOpenProduct,
  });

  final ValueChanged<Product> onOpenProduct;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final unlocked = state.isOneRsRoomUnlocked;
    final picked = state.pickedDealProduct;
    final remaining =
        (CatalogData.oneRsRoomThreshold - state.nonDealSubtotal).clamp(0, 9999);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.softPeach,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.dealBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                '1 Rs Room',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.terracotta,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.amber,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'Deal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              if (picked != null)
                const Text(
                  'Ek pick ho gaya',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.forestGreen,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            unlocked
                ? 'Unlocked! Choose any 1 item below for ₹1.'
                : '₹199 ke cart par ye product available hai (₹$remaining more to unlock)',
            style: const TextStyle(fontSize: 12.5, color: AppColors.terracotta),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 148,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: CatalogData.dealProducts.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final deal = CatalogData.dealProducts[index];
                final isThisPicked = picked?.id == deal.id;
                final canPick = unlocked && picked == null;

                return InkWell(
                  onTap: () => onOpenProduct(deal),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 130,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isThisPicked
                            ? AppColors.forestGreen
                            : AppColors.dealBorder,
                        width: isThisPicked ? 1.5 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProductArtwork(product: deal, size: 54, iconSize: 24),
                        const SizedBox(height: 6),
                        Text(
                          deal.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          deal.pack,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textMuted,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              '₹1',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                                color: AppColors.forestGreen,
                              ),
                            ),
                            if (!unlocked)
                              const Icon(
                                Icons.lock_outline,
                                size: 18,
                                color: AppColors.textMuted,
                              )
                            else if (isThisPicked)
                              const Icon(
                                Icons.check_circle,
                                size: 22,
                                color: AppColors.forestGreen,
                              )
                            else
                              InkWell(
                                onTap: canPick
                                    ? () {
                                        final err = state.addToCart(deal);
                                        showAppFeedback(
                                          context,
                                          err ?? '${deal.name} added for ₹1!',
                                          isError: err != null,
                                        );
                                      }
                                    : () => showAppFeedback(
                                          context,
                                          'Ek hi ₹1 Room product le sakte hain.',
                                          isError: true,
                                        ),
                                borderRadius: BorderRadius.circular(7),
                                child: Container(
                                  width: 28,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    color: canPick
                                        ? AppColors.terracotta
                                        : AppColors.border,
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                  child: Icon(
                                    Icons.add,
                                    size: 16,
                                    color: canPick
                                        ? Colors.white
                                        : AppColors.textMuted,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class FloatingCartBar extends StatelessWidget {
  const FloatingCartBar({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    if (state.totalItemCount == 0) return const SizedBox.shrink();

    return Material(
      color: AppColors.forestGreen,
      borderRadius: BorderRadius.circular(14),
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              const Icon(Icons.shopping_basket, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Text(
                '${itemCountLabel(state.totalItemCount)} · ₹${state.itemTotal}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              const Text(
                'View cart',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
