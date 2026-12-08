import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/core/utils/app_logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:pharos/data/models/category_model.dart';
import 'package:pharos/data/models/product_model.dart';
import 'package:pharos/ui/widgets/pharos_product_card.dart';
import 'package:pharos/l10n/app_localizations.dart';

List<ProductModel> _parseProductItems(List items) {
  final products = <ProductModel>[];
  for (final item in items) {
    if (item is! Map) continue;
    try {
      products.add(ProductModel.fromJson(Map<String, dynamic>.from(item)));
    } catch (error, stackTrace) {
      if (kDebugMode) {
        AppLog.e('ProductGridSection: skip invalid product item: $error\n$stackTrace');
      }
    }
  }
  return products;
}

class BannerSliderSection extends StatefulWidget {
  final Map<String, dynamic> data;
  final ValueChanged<int?>? onCategorySelected;

  const BannerSliderSection({super.key, required this.data, this.onCategorySelected});

  @override
  State<BannerSliderSection> createState() => _BannerSliderSectionState();
}

class _BannerSliderSectionState extends State<BannerSliderSection> {
  static const double _bannerHeight = 160;

  final PageController _pageController = PageController(viewportFraction: 0.94);
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final banners = (widget.data['items'] as List? ?? [])
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
    if (banners.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(
          height: _bannerHeight + AppSpacing.s16,
          child: PageView.builder(
            controller: _pageController,
            itemCount: banners.length,
            onPageChanged: (page) => setState(() => _currentPage = page),
            itemBuilder: (context, index) => _buildBanner(banners[index]),
          ),
        ),
        if (banners.length > 1) _buildPageDots(banners.length),
      ],
    );
  }

  Widget _buildBanner(Map<String, dynamic> banner) {
    final kicker = banner['kicker']?.toString() ?? '';
    final title = banner['title']?.toString() ?? '';
    final subtitle = banner['subtitle']?.toString() ?? '';
    final imageUrl = banner['image']?.toString() ?? '';
    final categoryId = int.tryParse(banner['category_id']?.toString() ?? '');
    final fallback = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.accent, AppColors.accentText]),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: AppSpacing.s8),
      child: Semantics(
        button: categoryId != null,
        label: [kicker, title, subtitle].where((text) => text.isNotEmpty).join('. '),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: categoryId == null ? null : () => widget.onCategorySelected?.call(categoryId),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (imageUrl.isEmpty)
                  fallback
                else
                  Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                    errorBuilder: (context, error, stackTrace) => fallback,
                    loadingBuilder: (context, child, progress) => progress == null ? child : fallback,
                  ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [AppColors.black.withOpacity(0.55), Colors.transparent],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (kicker.isNotEmpty)
                        Text(kicker, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                      if (title.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2, bottom: 6),
                          child: Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w700, height: 1.15),
                          ),
                        ),
                      if (subtitle.isNotEmpty)
                        Text(subtitle, style: const TextStyle(color: Colors.white, fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPageDots(int count) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(count, (index) {
          final isActive = index == _currentPage;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: isActive ? 20 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: isActive ? AppColors.accentText : AppColors.inputBorder,
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }),
      ),
    );
  }
}

class CategoryChipsSection extends StatelessWidget {
  final Map<String, dynamic> data;
  final int? selectedCategoryId;
  final ValueChanged<int?> onCategorySelected;

  const CategoryChipsSection({
    super.key,
    required this.data,
    this.selectedCategoryId,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final items = data['items'] as List? ?? [];
    if (items.isEmpty) return const SizedBox.shrink();

    final categories = items.map((item) {
      if (item is Map) {
        return CategoryModel.fromJson(Map<String, dynamic>.from(item));
      }
      return null;
    }).whereType<CategoryModel>().toList();

    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: categories.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildChip('Wszystko', null);
          }
          final category = categories[index - 1];
          return _buildChip(category.name, category.id);
        },
      ),
    );
  }

  Widget _buildChip(String label, int? id) {
    final isSelected = selectedCategoryId == id;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onCategorySelected(id),
        selectedColor: AppColors.accent,
        backgroundColor: AppColors.fill,
        labelStyle: TextStyle(color: isSelected ? AppColors.onAccent : AppColors.textSecondary, fontWeight: FontWeight.bold),
        showCheckmark: false,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide.none),
      ),
    );
  }
}

class SectionHeaderWidget extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback? onSeeAll;

  const SectionHeaderWidget({super.key, required this.data, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    final title = data['title']?.toString() ?? 'Sekcja';
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.text)),
          if (onSeeAll != null)
            InkWell(
              onTap: onSeeAll,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(AppLocalizations.of(context)!.seeAll, style: TextStyle(color: AppColors.accentText, fontWeight: FontWeight.bold)),
              ),
            ),
        ],
      ),
    );
  }
}

class ProductGridSection extends StatelessWidget {
  final Map<String, dynamic> data;
  final String heroTagPrefix;

  const ProductGridSection({
    super.key,
    required this.data,
    this.heroTagPrefix = 'home',
  });

  @override
  Widget build(BuildContext context) {
    final items = data['items'] as List? ?? [];
    if (items.isEmpty) return const SizedBox.shrink();

    final products = _parseProductItems(items);
    if (products.isEmpty) return const SizedBox.shrink();

    final title = data['title']?.toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null && title.isNotEmpty) SectionHeaderWidget(data: {'title': title}),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.55,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) => PharosProductCard(product: products[index], heroTagPrefix: heroTagPrefix),
          ),
        ),
      ],
    );
  }
}

class RecommendationsSection extends StatelessWidget {
  final Map<String, dynamic> data;

  const RecommendationsSection({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final items = data['items'] as List? ?? [];
    if (items.isEmpty) return const SizedBox.shrink();

    final products = _parseProductItems(items);
    if (products.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeaderWidget(data: {'title': data['title']?.toString() ?? 'Polecane'}),
        SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 16),
                child: PharosProductCard(product: products[index], heroTagPrefix: 'reco'),
              );
            },
          ),
        ),
      ],
    );
  }
}
