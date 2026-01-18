import 'package:flutter/material.dart';
import '../consts/app_assets.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/product_header.dart';
import '../widgets/seller_info_card.dart';
import '../widgets/product_card.dart';
import '../widgets/cta_button.dart';
import '../widgets/filter_bottom_sheet.dart';

/// Seller Info Page
/// Shows seller information, shipping support, and product grid
class SellerInfoView extends StatefulWidget {
  final GuestViewModel viewModel;
  final Map<String, dynamic> seller;

  const SellerInfoView({
    Key? key,
    required this.viewModel,
    required this.seller,
  }) : super(key: key);

  @override
  State<SellerInfoView> createState() => _SellerInfoViewState();
}

class _SellerInfoViewState extends State<SellerInfoView> {
  String _selectedSortOption = 'newest';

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
              title: 'Info Seller',
              onBackPressed: () => Navigator.pop(context),
              actions: [
                GestureDetector(
                  onTap: () {
                    // Search products from seller
                  },
                  child: const Icon(Icons.search, size: 24),
                ),
                GestureDetector(
                  onTap: () {
                    // Cart
                  },
                  child: const Icon(Icons.shopping_cart, size: 24),
                ),
              ],
            ),

            SizedBox(height: AppStyles.spacing20),

            // Seller Info Card
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: SellerInfoCard(
                sellerName: widget.seller['name'] ?? 'Shop Larson Electronic',
                sellerImage: AppAssets.shopImage,
                rating: widget.seller['rating'] ?? '4.6',
                location: widget.seller['location'] ?? 'Jawa Barat, Bandung',
                showFollowButton: true,
                onTap: () {
                  // Seller details
                },
              ),
            ),

            SizedBox(height: AppStyles.spacing15),

            // Seller Stats
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem('23 Rb', 'Pengikut'),
                  _buildStatItem('150 Item', 'Produk'),
                  _buildStatItem('20 Okt 2021', 'Bergabung'),
                ],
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
                  Row(
                    spacing: AppStyles.spacing12,
                    children: [
                      _buildShippingOption('J&T', 'Regular Express'),
                      _buildShippingOption('JNE', 'REG YES'),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing25),

            // Sorting and Filter Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _showSortingModal(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppStyles.spacing15,
                          vertical: AppStyles.spacing12,
                        ),
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppStyles.borderRadius10,
                            ),
                            side: const BorderSide(
                              color: Color(0xFFE0E0E0),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.sort, size: 18),
                            SizedBox(width: AppStyles.spacing8),
                            Text(
                              'Sorting',
                              style: AppStyles.textStyle12w500colorBlue,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppStyles.spacing12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _showFilterModal(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppStyles.spacing15,
                          vertical: AppStyles.spacing12,
                        ),
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppStyles.borderRadius10,
                            ),
                            side: const BorderSide(
                              color: Color(0xFFE0E0E0),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.filter_list, size: 18),
                            SizedBox(width: AppStyles.spacing8),
                            Text(
                              'Filter',
                              style: AppStyles.textStyle12w500colorBlue,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing15),

            // Products Grid
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppStyles.spacing15,
                  mainAxisSpacing: AppStyles.spacing15,
                  childAspectRatio: 0.54,
                ),
                itemCount: widget.viewModel.featuredProducts.length,
                itemBuilder: (context, index) {
                  final product = widget.viewModel.featuredProducts[index];
                  return ProductCard(
                    imageUrl: product['imageUrl'],
                    title: product['title'],
                    price: product['price'],
                    rating: product['rating'],
                    reviewCount: product['reviews'],
                    isSale: product['isSale'] ?? false,
                    onTap: () {
                      // Navigate to product detail
                    },
                  );
                },
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Follow Button (Fixed)
            Padding(
              padding: EdgeInsets.all(AppStyles.spacing15),
              child: Row(
                spacing: AppStyles.spacing12,
                children: [
                  Expanded(
                    child: CtaButton(
                      text: 'Sorting',
                      onPressed: () {
                        _showSortingModal(context);
                      },
                      variant: ButtonVariant.outlined,
                    ),
                  ),
                  Expanded(
                    child: CtaButton(
                      text: 'Follow',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Seller followed!'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      variant: ButtonVariant.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build individual stat item
  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: AppStyles.textStyle14w500colorBlack),
        SizedBox(height: AppStyles.spacing4),
        Text(label, style: AppStyles.textStyle12w400colorGrey),
      ],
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

  /// Show sorting modal
  void _showSortingModal(BuildContext context) {
    final sortOptions = [
      FilterOption(value: 'newest', label: 'Name (A-Z)', subtitle: ''),
      FilterOption(value: 'oldest', label: 'Name (Z-A)', subtitle: ''),
      FilterOption(
        value: 'price_high',
        label: 'Price (High-Low)',
        subtitle: '',
      ),
      FilterOption(value: 'price_low', label: 'Price (Low-High)', subtitle: ''),
    ];

    FilterBottomSheet.show(
      context,
      title: 'Sorting',
      options: sortOptions,
      selectedValue: _selectedSortOption,
      onSelected: (value) {
        setState(() {
          _selectedSortOption = value;
        });
      },
      onApply: () {
        Navigator.pop(context);
        // Apply sorting logic
      },
      onReset: () {
        setState(() {
          _selectedSortOption = 'newest';
        });
      },
    );
  }

  /// Show filter modal
  void _showFilterModal(BuildContext context) {
    final filterOptions = [
      FilterOption(value: 'all', label: 'All Products', subtitle: ''),
      FilterOption(value: 'sale', label: 'On Sale', subtitle: ''),
      FilterOption(value: 'new', label: 'New Arrivals', subtitle: ''),
      FilterOption(value: 'top_rated', label: 'Top Rated', subtitle: ''),
    ];

    FilterBottomSheet.show(
      context,
      title: 'Filter',
      options: filterOptions,
      onSelected: (value) {
        // Filter logic
      },
      onApply: () {
        Navigator.pop(context);
      },
      onReset: () {
        // Reset filter
      },
    );
  }
}
