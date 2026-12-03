import 'package:flutter/material.dart';
import '../data/catalog_data.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onOpenProduct});

  final ValueChanged<Product> onOpenProduct;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _heroSearchController = TextEditingController();

  @override
  void dispose() {
    _heroSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final essentials = CatalogData.storeProducts.take(6).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
      children: [
        _buildHeroCard(state),
        const SizedBox(height: 14),
        _buildOffersStrip(),
        const SizedBox(height: 14),
        _buildDeliveryStrip(state),
        const SizedBox(height: 14),
        OneRsRoomSection(onOpenProduct: widget.onOpenProduct),
        const SizedBox(height: 20),
        _sectionHeader(
          title: 'Shop by category',
          subtitle: 'Everything for the week, sorted',
          actionText: 'All aisles',
          onAction: () => state.setTab(2),
        ),
        const SizedBox(height: 10),
        _buildCategoryRow(state),
        const SizedBox(height: 22),
        _sectionHeader(
          title: 'Daily essentials',
          subtitle: 'The things you never want to run out of',
          actionText: 'See all',
          onAction: () => state.openShop(clearFilters: true),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: essentials.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.78,
          ),
          itemBuilder: (context, index) => ProductCard(
            product: essentials[index],
            onOpenDetail: () => widget.onOpenProduct(essentials[index]),
          ),
        ),
        const SizedBox(height: 20),
        _buildFreeDeliveryBanner(state),
        const SizedBox(height: 18),
        _buildValueProps(),
      ],
    );
  }

  Widget _buildHeroCard(AppState state) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceWarm,
        borderRadius: BorderRadius.circular(AppRadii.hero),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.softPeach,
              borderRadius: BorderRadius.circular(AppRadii.pill),
              border: Border.all(color: AppColors.dealBorder),
            ),
            child: const Text(
              'FARM FRESH, EVERY MORNING',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.amber,
                letterSpacing: 0.4,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Roz ka saamaan, ghar tak taaza.',
            style: TextStyle(
              fontSize: 25,
              height: 1.15,
              fontWeight: FontWeight.w800,
              color: AppColors.forestGreen,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Milk, bread, vegetables and everyday staples picked this morning and at your door in 60 minutes.',
            style: TextStyle(
              fontSize: 13.5,
              height: 1.45,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _heroSearchController,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (value) => state.openShop(query: value),
                  decoration: const InputDecoration(
                    hintText: 'Search for essentials…',
                    prefixIcon: Icon(Icons.search, size: 20),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  final q = _heroSearchController.text.trim();
                  state.openShop(query: q, clearFilters: q.isEmpty);
                },
                child: const Text('Shop all'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOffersStrip() {
    const offers = [
      (Icons.local_shipping_outlined, 'Free delivery at 99'),
      (Icons.eco_outlined, 'Dhaniya free at 199'),
      (Icons.stars_outlined, 'Got points on every order'),
      (Icons.savings_outlined, '10 cashback on first order'),
    ];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AAJ KE OFFERS',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
              color: AppColors.amber,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: offers
                .map(
                  (offer) => Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.softMint,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(offer.$1, size: 16, color: AppColors.forestGreen),
                        const SizedBox(width: 6),
                        Text(
                          offer.$2,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.forestGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryStrip(AppState state) {
    return InkWell(
      onTap: () => state.setTab(4),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.softMint,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on_outlined,
                size: 18, color: AppColors.forestGreen),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Delivering to ${state.address.shortLocation}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.forestGreen,
                ),
              ),
            ),
            const Text(
              'Deliver in 60 mins',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.amber,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader({
    required String title,
    required String subtitle,
    required String actionText,
    required VoidCallback onAction,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: onAction,
          child: Text(
            actionText,
            style: const TextStyle(
              color: AppColors.forestGreen,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryRow(AppState state) {
    return SizedBox(
      height: 112,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: CatalogData.categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final cat = CatalogData.categories[index];
          return InkWell(
            onTap: () => state.openShop(categoryId: cat.id),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: 132,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: cat.bgColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(cat.icon, color: cat.accentColor, size: 20),
                  ),
                  const Spacer(),
                  Text(
                    cat.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    '${cat.itemCount} items',
                    style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFreeDeliveryBanner(AppState state) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.forestGreen,
        borderRadius: BorderRadius.circular(AppRadii.hero),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'FREE DELIVERY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.softMint,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'No delivery fee over ₹99',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Fill your basket with the week's essentials and we will bring it to your door for free.",
            style: TextStyle(fontSize: 13, color: Color(0xFFDCECE2)),
          ),
          const SizedBox(height: 6),
          const Text(
            '₹199 ke order pe aapka pasandida dhaniya free',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFFFDE68A),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => state.openShop(clearFilters: true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.forestGreen,
            ),
            child: const Text('Start shopping'),
          ),
        ],
      ),
    );
  }

  Widget _buildValueProps() {
    const props = [
      (
        Icons.wb_sunny_outlined,
        'Picked this morning',
        'Produce comes from growers around the city and is packed the same day.',
      ),
      (
        Icons.timer_outlined,
        '60 minute delivery',
        'Order before 10pm and we will be at your door within the hour.',
      ),
      (
        Icons.payments_outlined,
        'Pay on delivery',
        'Cash on delivery on every order, no card needed.',
      ),
    ];

    return Column(
      children: props
          .map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.softMint,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(item.$1, color: AppColors.forestGreen, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.$2,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.$3,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
