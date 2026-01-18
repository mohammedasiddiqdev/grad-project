import 'package:flutter/material.dart';
import '../consts/app_assets.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/search_input_field.dart';
import '../widgets/product_card.dart';
import '../widgets/product_header.dart';

class SearchView extends StatefulWidget {
  final GuestViewModel viewModel;

  const SearchView({Key? key, required this.viewModel}) : super(key: key);

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  late TextEditingController _searchController;
  List<Map<String, dynamic>> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearch(String query) {
    setState(() {
      _searchResults = widget.viewModel.searchProducts(query);
    });
  }

  void _handleSearchSubmit() {
    final query = _searchController.text;
    if (query.isNotEmpty) {
      widget.viewModel.addToSearchHistory(query);
      _handleSearch(query);
    }
  }

  void _handleRemoveHistory(String query) {
    widget.viewModel.removeFromSearchHistory(query);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final horizontalPadding = screenWidth * 0.067;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header using ProductHeader
          ProductHeader(
            title: 'Search in Store',
            onBackPressed: () => Navigator.pop(context),
            actions: [],
          ),

          // Search Input
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: AppStyles.spacing15,
            ),
            child: SearchInputField(
              controller: _searchController,
              onChanged: _handleSearch,
              onSearch: _handleSearchSubmit,
            ),
          ),

          // Content
          Expanded(
            child: _searchResults.isEmpty && _searchController.text.isEmpty
                ? _buildInitialContent(
                    context,
                    horizontalPadding,
                    screenHeight,
                    screenWidth,
                  )
                : _buildSearchResults(horizontalPadding, screenHeight),
          ),
        ],
      ),
    );
  }

  /// Build initial content with seller info and search history
  Widget _buildInitialContent(
    BuildContext context,
    double horizontalPadding,
    double screenHeight,
    double screenWidth,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Seller Info Card
          Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Container(
              padding: const EdgeInsets.all(AppStyles.spacing15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0x0C000000),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage(AppAssets.shopImage),
                  ),
                  SizedBox(width: AppStyles.spacing12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Shop Larson Electronic',
                              style: AppStyles.textStyle14w500colorBlack,
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.verified,
                              size: 16,
                              color: AppStyles.primaryBlue,
                            ),
                          ],
                        ),
                        SizedBox(height: AppStyles.spacing4),
                        Text(
                          'Official Store',
                          style: AppStyles.textStyle12w400colorGrey,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.star, size: 16, color: Colors.amber),
                      SizedBox(width: 4),
                      Text('4.6', style: AppStyles.textStyle12w500colorBlue),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: AppStyles.spacing20),

          // Search History
          if (widget.viewModel.searchHistory.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Text(
                'Terakhir Dicari',
                style: AppStyles.textStyle14w500colorBlack,
              ),
            ),
            SizedBox(height: AppStyles.spacing12),
            ...widget.viewModel.searchHistory.map(
              (query) => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: AppStyles.spacing8,
                ),
                child: Row(
                  children: [
                    Icon(Icons.access_time, size: 20, color: Colors.grey),
                    SizedBox(width: AppStyles.spacing12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          _searchController.text = query;
                          _handleSearch(query);
                        },
                        child: Text(
                          query,
                          style: AppStyles.textStyle14w400colorBlack,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() {
                        _handleRemoveHistory(query);
                      }),
                      child: Icon(Icons.close, size: 20, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: AppStyles.spacing20),
          ],

          // Featured Products
          Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Featured Product',
                  style: AppStyles.textStyle14w500colorBlack,
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'See All',
                    style: AppStyles.textStyle12w400colorGrey.copyWith(
                      color: AppStyles.primaryBlue,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: AppStyles.spacing12),

          // Featured Products Grid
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
              itemCount: widget.viewModel.featuredProducts.length > 4
                  ? 4
                  : widget.viewModel.featuredProducts.length,
              itemBuilder: (context, index) {
                final product = widget.viewModel.featuredProducts[index];
                return ProductCard(
                  imageUrl: product['imageUrl'],
                  title: product['title'],
                  price: product['price'],
                  rating: product['rating'],
                  reviewCount: product['reviews'],
                  isSale: product['isSale'] ?? false,
                  onTap: () {},
                );
              },
            ),
          ),

          SizedBox(height: AppStyles.spacing20),
        ],
      ),
    );
  }

  Widget _buildSearchResults(double horizontalPadding, double screenHeight) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Featured Products
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Featured Product',
                  style: AppStyles.textStyle14w500colorBlack,
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'See All',
                    style: AppStyles.textStyle12w400colorBlack.copyWith(
                      color: AppStyles.primaryBlue,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.02),
            // Products Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 15,
                childAspectRatio: 0.75,
              ),
              itemCount: _searchResults.length > 4 ? 4 : _searchResults.length,
              itemBuilder: (context, index) {
                final product = _searchResults[index];
                return ProductCard(
                  imageUrl: product['imageUrl'] ?? '',
                  title: product['title'] ?? 'Product',
                  price: product['price'] ?? 'Rp. 0',
                  rating: product['rating'] ?? 0.0,
                  reviewCount: product['reviews'] ?? 0,
                  isSale: product['isSale'] ?? false,
                  onTap: () {
                    // Navigate to product details
                  },
                );
              },
            ),
            SizedBox(height: screenHeight * 0.03),
          ],
        ),
      ),
    );
  }
}
