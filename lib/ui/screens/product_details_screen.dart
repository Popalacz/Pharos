import 'package:pharos/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:pharos/core/utils/html_text.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:pharos/data/models/product_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:pharos/core/providers/cart_provider.dart';
import 'package:pharos/core/providers/wishlist_provider.dart';
import 'package:pharos/core/providers/recently_viewed_provider.dart';
import 'package:pharos/data/models/review_model.dart';
import 'package:pharos/data/repositories/review_repository.dart';
import 'package:pharos/data/repositories/product_repository.dart';
import 'package:pharos/core/providers/localization_provider.dart';
import 'package:pharos/ui/widgets/pharos_product_card.dart';

import 'package:pharos/ui/screens/review_form_screen.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/ui/screens/cart_screen.dart';
import 'package:pharos/core/error/failures.dart';
import 'package:shimmer/shimmer.dart';
import 'package:pharos/ui/widgets/pharos_button.dart';
import 'package:pharos/l10n/app_localizations.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductModel product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late ProductModel _product;
  late Future<Either<Failure, List<ReviewModel>>> _reviewsFuture;
  late Future<Either<Failure, List<ProductModel>>> _relatedFuture;
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _product = widget.product;
    _loadFullDetails();
    _reviewsFuture = ReviewRepository(useMockData: false).getProductReviews(_product.id);
    _relatedFuture = context.read<IProductRepository>().getRelatedProducts(_product.id);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<RecentlyViewedProvider>().addProduct(_product);
    });
  }

  /// The list endpoint returns a trimmed product; the details endpoint adds the description, large images and features.
  Future<void> _loadFullDetails() async {
    final result = await context.read<IProductRepository>().getProductDetails(widget.product.id);
    if (!mounted) return;

    result.fold((failure) {}, (fullProduct) => setState(() => _product = fullProduct));
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.watch<LocalizationProvider>();

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildImageGallery(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(loc),
                      const SizedBox(height: AppSpacing.s24),
                      _buildBadges(),
                      const SizedBox(height: AppSpacing.s32),
                      _buildSectionTitle('OPIS PRODUKTU'),
                      const SizedBox(height: AppSpacing.s12),
                      Text(
                        htmlToPlainText(_product.description),
                        style: TextStyle(fontSize: 16, color: AppColors.textSecondary, height: 1.6)
                      ),
                      const SizedBox(height: AppSpacing.s32),
                      _buildTechnicalDetails(),
                      const SizedBox(height: AppSpacing.s48),
                      _buildSectionTitle('PODOBNE PRODUKTY'),
                      const SizedBox(height: AppSpacing.s16),
                      _buildRelatedProducts(),
                      Divider(height: 64, color: AppColors.divider),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildSectionTitle(AppLocalizations.of(context)!.customerReviewsHeading),
                          if (context.watch<UserProvider>().isLoggedIn)
                            TextButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ReviewFormScreen(
                                      productId: _product.id,
                                      title: AppLocalizations.of(context)!.rateProduct,
                                    ),
                                  ),
                                ).then((_) {
                                  setState(() {
                                    _reviewsFuture = ReviewRepository(useMockData: false).getProductReviews(_product.id);
                                  });
                                });
                              },
                              icon: Icon(Icons.add, size: 18, color: AppColors.accentText),
                              label: Text(AppLocalizations.of(context)!.addButton, style: TextStyle(color: AppColors.accentText, fontWeight: FontWeight.bold)),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.s16),
                      _buildReviewsList(),
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          ),
          _buildBottomAction(context),
          _buildBackButton(),
        ],
      ),
    );
  }

  Widget _buildImageGallery() {
    final sizedImages = _product.getSizedImages('large_default');

    return SliverAppBar(
      expandedHeight: 450,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            PageView.builder(
              itemCount: sizedImages.length,
              onPageChanged: (index) => setState(() => _currentImageIndex = index),
              itemBuilder: (context, index) => CachedNetworkImage(
                imageUrl: sizedImages[index],
                fit: BoxFit.cover,
                placeholder: (context, url) => Shimmer.fromColors(
                  baseColor: AppColors.text.withOpacity(0.05),
                  highlightColor: AppColors.text.withOpacity(0.1),
                  child: Container(color: AppColors.black),
                ),
                errorWidget: (context, url, error) => Center(child: Icon(Icons.broken_image, color: AppColors.divider, size: 40)),
              ),
            ),
            if (sizedImages.length > 1)
              Positioned(
                bottom: 20,
                left: 0, right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: sizedImages.asMap().entries.map((entry) {
                    return Container(
                      width: 8, height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentImageIndex == entry.key ? AppColors.accentText : AppColors.border,
                      ),
                    );
                  }).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(LocalizationProvider loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_product.manufacturerName.isNotEmpty)
          Text(
            _product.manufacturerName.toUpperCase(),
            style: TextStyle(color: AppColors.accentText, fontWeight: FontWeight.bold, letterSpacing: 1.5, fontSize: 12)
          ),
        const SizedBox(height: AppSpacing.s8),
        // Fix for bottom overflow: Product name now wrapped in a Flexible/FittedBox and uses maxLines
        LayoutBuilder(
          builder: (context, constraints) => ConstrainedBox(
            constraints: BoxConstraints(maxWidth: constraints.maxWidth),
            child: Text(
              _product.name,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.text),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(loc.formatPrice(_product.price), style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.accentText)),
            if (_product.hasDiscount && _product.priceOld != null) ...[
              const SizedBox(width: AppSpacing.s12),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  loc.formatPrice(_product.priceOld!),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textMuted,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                margin: const EdgeInsets.only(bottom: 4),
                decoration: BoxDecoration(
                  color: AppColors.error,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '-${_product.discountPercentage ?? (((1 - _product.price / _product.priceOld!) * 100).round())}%',
                  style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildBadges() {
    return Row(
      children: [
        _badge(Icons.verified_user_outlined, AppLocalizations.of(context)!.productBadgeOriginal),
        const SizedBox(width: AppSpacing.s12),
        _badge(Icons.local_shipping_outlined, AppLocalizations.of(context)!.productBadgeFastShipping),
        const SizedBox(width: AppSpacing.s12),
        if (_product.isLowStock) _badge(Icons.flash_on, AppLocalizations.of(context)!.productBadgeLastItems, badgeColor: AppColors.error),
      ],
    );
  }

  Widget _badge(IconData icon, String label, {Color? badgeColor}) {
    final Color color = badgeColor ?? AppColors.border;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8), border: Border.all(color: color.withOpacity(0.2))),
      child: Row(
        children: [
          Icon(icon, size: 14, color: color == AppColors.border ? AppColors.textSecondary : color),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 12, color: color == AppColors.border ? AppColors.textSecondary : color, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTechnicalDetails() {
    return Column(
      children: [
        _detailRow(AppLocalizations.of(context)!.productDetailReference, _product.reference),
        _detailRow(AppLocalizations.of(context)!.productDetailAvailability, _product.isAvailable ? AppLocalizations.of(context)!.productDetailInStock : (_product.availableLaterLabel.isNotEmpty ? _product.availableLaterLabel : AppLocalizations.of(context)!.productDetailOnOrder)),
        _detailRow(AppLocalizations.of(context)!.productDetailMinimumQuantity, _product.minimalQuantity.toString()),
      ],
    );
  }

  Widget _detailRow(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: AppColors.textMuted)),
          Text(value, style: TextStyle(color: AppColors.text, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 2, color: AppColors.textMuted));
  }

  Widget _buildRelatedProducts() {
    return FutureBuilder<Either<Failure, List<ProductModel>>>(
      future: _relatedFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox(height: 100);

        return snapshot.data!.fold(
          (_) => const SizedBox.shrink(),
          (products) {
            if (products.isEmpty) return const SizedBox.shrink();
            return SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 160,
                    margin: const EdgeInsets.only(right: 16),
                    child: PharosProductCard(product: products[index], heroTagPrefix: 'related'),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildReviewsList() {
    return FutureBuilder<Either<Failure, List<ReviewModel>>>(
      future: _reviewsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return LinearProgressIndicator(color: AppColors.accentText);
        if (snapshot.hasError || !snapshot.hasData) {
          return Text(AppLocalizations.of(context)!.reviewsLoadError, style: TextStyle(color: AppColors.textMuted));
        }

        return snapshot.data!.fold(
          (failure) => Text(AppLocalizations.of(context)!.reviewsFetchFailed, style: TextStyle(color: AppColors.textMuted)),
          (reviews) {
            if (reviews.isEmpty) {
              return Text(AppLocalizations.of(context)!.noReviews, style: TextStyle(color: AppColors.textMuted));
            }
            return Column(
              children: reviews.map((review) => Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.text.withOpacity(0.03), borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(review.customerName, style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.text)),
                        Row(children: List.generate(5, (i) => Icon(Icons.star, size: 14, color: i < review.rating ? AppColors.warning : AppColors.divider))),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    Text(review.comment, style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                  ],
                ),
              )).toList(),
            );
          },
        );
      },
    );
  }

  Widget _buildBottomAction(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(top: BorderSide(color: AppColors.text.withOpacity(0.05))),
        ),
        child: SafeArea(
          child: Row(
            children: [
              Consumer<WishlistProvider>(
                builder: (context, wishlist, child) {
                  final isFav = wishlist.isFavorite(_product.id);
                  return IconButton(
                    tooltip: isFav ? AppLocalizations.of(context)!.a11yRemoveFromFavorites : AppLocalizations.of(context)!.a11yAddToFavorites,
                    icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? AppColors.error : AppColors.text),
                    onPressed: () => wishlist.toggleWishlist(_product),
                  );
                },
              ),
              const SizedBox(width: AppSpacing.s16),
              Expanded(
                child: _product.canBeAddedToCart
                    ? PharosButton(
                  label: _product.isOnOrder ? AppLocalizations.of(context)!.buyOnOrder : AppLocalizations.of(context)!.addToCartUpper,
                  onPressed: () {
                    context.read<CartProvider>().addItem(_product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(_product.isOnOrder ? AppLocalizations.of(context)!.addedOnOrder : AppLocalizations.of(context)!.addedToCart),
                        backgroundColor: AppColors.successFill,
                        duration: const Duration(seconds: 3),
                        persist: false,
                        action: SnackBarAction(
                          label: AppLocalizations.of(context)!.cartUpper,
                          textColor: AppColors.onAccent,
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
                          },
                        ),
                      ),
                    );
                  },
                )
                    : _product.shouldShowNotifyMe
                    ? PharosButton(
                  style: PharosButtonStyle.outline,
                  label: AppLocalizations.of(context)!.notifyAvailability,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppLocalizations.of(context)!.notifySaved), backgroundColor: AppColors.info),
                    );
                  },
                )
                    : Container(
                  height: 60,
                  alignment: Alignment.center,
                  child: Text(AppLocalizations.of(context)!.productUnavailable, style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return Positioned(
      top: 50, left: 20,
      child: CircleAvatar(
        backgroundColor: AppColors.black.withOpacity(0.5),
        child: IconButton(tooltip: AppLocalizations.of(context)!.a11yBack, icon: Icon(Icons.arrow_back, color: AppColors.onAccent), onPressed: () => Navigator.pop(context)),
      ),
    );
  }
}
