import 'package:flutter/material.dart';
import '../consts/app_assets.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/product_header.dart';
import '../widgets/seller_info_card.dart';
import '../widgets/review_card.dart';
import '../widgets/product_card.dart';
import '../widgets/cta_button.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/add_to_cart_modal.dart';
import 'seller_info_view.dart';
import 'review_product_view.dart';

/// Product Detail Page Example
/// Demonstrates consistent design patterns across detail pages
class ProductDetailView extends StatefulWidget {
  final GuestViewModel viewModel;
  final Map<String, dynamic> product;

  const ProductDetailView({
    Key? key,
    required this.viewModel,
    required this.product,
  }) : super(key: key);

  @override
  State<ProductDetailView> createState() => _ProductDetailViewState();
}

class _ProductDetailViewState extends State<ProductDetailView> {
  late PageController _imageController;

  @override
  void initState() {
    super.initState();
    _imageController = PageController();
  }

  @override
  void dispose() {
    _imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            ProductHeader(
              title: 'Detail Product',
              onBackPressed: () => Navigator.pop(context),
              actions: [
                Image.asset(AppAssets.shareLogo, width: 24, height: 24),
                Image.asset(AppAssets.wishlistIcon, width: 24, height: 24),
              ],
            ),

            SizedBox(height: AppStyles.spacing20),

            // Product Image
            Container(
              width: double.infinity,
              height: 250,
              color: AppStyles.lightGrey,
              child: Center(
                child: Image.asset(
                  widget.product['imageUrl'],
                  fit: BoxFit.contain,
                ),
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Product Info
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Price
                  Text(
                    widget.product['title'] ?? 'Product Name',
                    style: AppStyles.textStyle20w700colorBlack,
                  ),
                  SizedBox(height: AppStyles.spacing8),

                  // Price
                  Text(
                    widget.product['price'] ?? 'Rp. 0',
                    style: AppStyles.textStyle16w500colorBlack.copyWith(
                      color: AppStyles.red,
                    ),
                  ),
                  SizedBox(height: AppStyles.spacing12),

                  // Rating
                  Row(
                    children: [
                      ...List.generate(5, (index) {
                        final rating = widget.product['rating'] ?? 0.0;
                        return Icon(
                          Icons.star,
                          size: 16,
                          color: index < rating.toInt()
                              ? Colors.amber
                              : Colors.grey[300],
                        );
                      }),
                      SizedBox(width: AppStyles.spacing8),
                      Text(
                        '${widget.product['rating']} (${widget.product['reviews']} Reviews)',
                        style: AppStyles.textStyle12w400colorGrey,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Seller Info Card
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: SellerInfoCard(
                sellerName: 'Shop Lazada Electronics',
                sellerImage: AppAssets.shopImage,
                rating: '4.6',
                location: 'Jakarta Pusat',
                showFollowButton: true,
                onTap: () {
                  final seller = {
                    'name': 'Shop Lazada Electronics',
                    'rating': '4.6',
                    'location': 'Jakarta Pusat',
                  };
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SellerInfoView(
                        viewModel: widget.viewModel,
                        seller: seller,
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Shipping Support Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dukungan Pengiriman',
                    style: AppStyles.textStyle14w500colorBlack,
                  ),
                  SizedBox(height: AppStyles.spacing12),
                  GestureDetector(
                    onTap: () {
                      _showShippingModal(context);
                    },
                    child: Row(
                      spacing: AppStyles.spacing12,
                      children: [
                        _buildShippingOption('J&T', 'Regular Express'),
                        _buildShippingOption('JNE', 'REG YES'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Description
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Description Product',
                    style: AppStyles.textStyle14w500colorBlack,
                  ),
                  SizedBox(height: AppStyles.spacing12),
                  Container(
                    padding: const EdgeInsets.all(AppStyles.spacing15),
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppStyles.borderRadius10,
                        ),
                      ),
                      shadows: [
                        BoxShadow(
                          color: const Color(0x0C000000),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Text(
                      'The earcup unit contains a diaphragm that is precisely grown from DMAG Audio sub-columns, making it offer...',
                      style: AppStyles.textStyle14w400colorBlack,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Reviews Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Review (86)',
                        style: AppStyles.textStyle14w500colorBlack,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReviewProductView(
                                viewModel: widget.viewModel,
                                product: widget.product,
                              ),
                            ),
                          );
                        },
                        child: Text(
                          'See All',
                          style: AppStyles.textStyle12w400colorGrey.copyWith(
                            color: AppStyles.primaryBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppStyles.spacing12),
                  ReviewCard(
                    reviewerName: 'Tatiana Belozzo',
                    reviewerImage: AppAssets.reviewerImage1,
                    rating: 4.6,
                    reviewText:
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit...',
                    timeAgo: '5 Hari yang lalu',
                  ),
                  SizedBox(height: AppStyles.spacing12),
                  ReviewCard(
                    reviewerName: 'Stephen Strauger',
                    reviewerImage: AppAssets.reviewerImage2,
                    rating: 4.0,
                    reviewText:
                        'In one general sense, philosophy is assigned to address topics...',
                    timeAgo: '3 Hari yang lalu',
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Featured Products
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Featured Product',
                        style: AppStyles.textStyle14w500colorBlack,
                      ),
                      GestureDetector(
                        onTap: () {
                          // See all products
                        },
                        child: Text(
                          'See All',
                          style: AppStyles.textStyle12w400colorGrey.copyWith(
                            color: AppStyles.primaryBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppStyles.spacing12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: AppStyles.spacing15,
                      children: List.generate(3, (index) {
                        final product =
                            widget.viewModel.featuredProducts[index];
                        return SizedBox(
                          width: screenWidth * 0.4,
                          child: ProductCard(
                            imageUrl: product['imageUrl'],
                            title: product['title'],
                            price: product['price'],
                            rating: product['rating'],
                            reviewCount: product['reviews'],
                            onTap: () {
                              // Navigate to product detail
                            },
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),
          ],
        ),
      ),

      // Bottom Action Buttons (Fixed)
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(AppStyles.spacing15),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: const Color(0x0C000000),
              blurRadius: 4,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        child: Row(
          spacing: AppStyles.spacing12,
          children: [
            Expanded(
              child: CtaButton(
                text: 'Add to Wishlist',
                onPressed: () {
                  widget.viewModel.addToWishlist(widget.product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Added to Wishlist'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                variant: ButtonVariant.outlined,
              ),
            ),
            Expanded(
              child: CtaButton(
                text: 'Add to Cart',
                onPressed: () {
                  AddToCartModal.show(
                    context,
                    product: widget.product,
                    onAddToCart: (cartItem) {
                      widget.viewModel.addToCart(cartItem);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Added to Cart'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  );
                },
                variant: ButtonVariant.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build shipping option card
  Widget _buildShippingOption(String name, String subtitle) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppStyles.spacing12,
          vertical: AppStyles.spacing10,
        ),
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
          ),
          shadows: [
            BoxShadow(
              color: const Color(0x0C000000),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: AppStyles.textStyle14w500colorBlack),
            SizedBox(height: AppStyles.spacing4),
            Text(
              subtitle,
              style: AppStyles.textStyle10w400colorGrey,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  /// Show shipping modal
  void _showShippingModal(BuildContext context) {
    final shippingOptions = [
      FilterOption(value: 'j_t', label: 'J&T', subtitle: 'Regular Express'),
      FilterOption(value: 'jne', label: 'JNE', subtitle: 'REG YES'),
    ];

    FilterBottomSheet.show(
      context,
      title: 'Dukungan Pengiriman',
      options: shippingOptions,
      onSelected: (value) {
        // Shipping selection logic
      },
      onApply: () {
        Navigator.pop(context);
      },
    );
  }
}
