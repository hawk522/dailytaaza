import 'package:flutter/material.dart';
import '../data/catalog_data.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key, required this.onOpenProduct});

  final ValueChanged<Product> onOpenProduct;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final q = AppStateScope.of(context).searchQuery;
    if (_searchController.text != q) {
      _searchController.text = q;
      _searchController.selection = TextSelection.collapsed(offset: q.length);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final products = state.filteredShopProducts;

    final selectedCat = CatalogData.categories
        .where((c) => c.id == state.selectedCategoryId)
        .firstOrNull;

    final sectionTitle = state.searchQuery.trim().isNotEmpty
        ? 'Results for ${state.searchQuery.trim()}'
        : (selectedCat?.name ?? 'Everything in store');

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
      children: [
        const Text(
          'Fresh today',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.amber,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Shop the whole store',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.forestGreen,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Everyday essentials and seasonal produce, picked this morning and at your door in 60 minutes.',
          style: TextStyle(fontSize: 13, color: AppColors.textMuted),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: state.setSearchQuery,
                decoration: InputDecoration(
                  hintText: 'Search for milk, bread, atta…',
                  prefixIcon: const Icon(Icons.search, size: 20),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            state.clearSearch();
                          },
                        )
                      : null,
                  isDense: true,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.button),
                border: Border.all(color: AppColors.border),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<SortOption>(
                  value: state.sortOption,
                  onChanged: (option) {
                    if (option != null) state.setSortOption(option);
                  },
                  items: SortOption.values
                      .map(
                        (opt) => DropdownMenuItem(
                          value: opt,
                          child: Text(opt.label, style: const TextStyle(fontSize: 13)),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 38,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _categoryChip(
                label: 'All',
                selected: state.selectedCategoryId == null,
                onTap: () => state.selectCategory(null),
              ),
              ...CatalogData.categories.map(
                (cat) => Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: _categoryChip(
                    label: cat.name,
                    selected: state.selectedCategoryId == cat.id,
                    onTap: () => state.selectCategory(cat.id),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                sectionTitle,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Text(
              itemCountLabel(products.length),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (products.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadii.card),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                const Icon(Icons.search_off, size: 36, color: AppColors.textMuted),
                const SizedBox(height: 8),
                const Text(
                  'Nothing matched that search',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Try clearing your search or switching aisles.',
                  style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    _searchController.clear();
                    state.openShop(clearFilters: true);
                  },
                  child: const Text('Reset filters'),
                ),
              ],
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            itemBuilder: (context, index) => ProductCard(
              product: products[index],
              onOpenDetail: () => widget.onOpenProduct(products[index]),
            ),
          ),
      ],
    );
  }

  Widget _categoryChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppColors.forestGreen,
      backgroundColor: AppColors.surface,
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: 12.5,
      ),
      side: BorderSide(
        color: selected ? AppColors.forestGreen : AppColors.border,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      showCheckmark: false,
    );
  }
}
