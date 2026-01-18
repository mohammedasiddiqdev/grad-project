import 'package:flutter/material.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/search_input_field.dart';
import '../widgets/product_card.dart';
import '../widgets/filter_sorting_modal.dart';

class CategoryView extends StatefulWidget {
  final String categoryName;
  final GuestViewModel viewModel;

  const CategoryView({
    Key? key,
    required this.categoryName,
    required this.viewModel,
  }) : super(key: key);

  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView> {
  late TextEditingController _searchController;
  List<Map<String, dynamic>> _filteredProducts = [];
  List<String> _selectedCategories = [];
  String _selectedSorting = 'Nama (A-Z)';
  double _minPrice = 0;
  double _maxPrice = 5000000;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _loadCategoryProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadCategoryProducts() {
    // Load all category products
    List<Map<String, dynamic>> allProducts = [
      ...widget.viewModel.bestSellers,
      ...widget.viewModel.newArrivals,
      ...widget.viewModel.topRated,
    ];
    setState(() {
      _filteredProducts = allProducts;
    });
  }

  void _handleSearch(String query) {
    _applyFilters();
  }

  void _applyFilters() {
    List<Map<String, dynamic>> allProducts = [
      ...widget.viewModel.bestSellers,
      ...widget.viewModel.newArrivals,
      ...widget.viewModel.topRated,
    ];

    String searchQuery = _searchController.text.toLowerCase();

    setState(() {
      _filteredProducts = allProducts.where((product) {
        // Search filter
        bool matchesSearch =
            searchQuery.isEmpty ||
            product['title'].toString().toLowerCase().contains(searchQuery);

        // Price filter
        bool matchesPrice = true;
        if (product.containsKey('price')) {
          String priceStr = product['price'].toString().replaceAll(
            RegExp(r'[^\d]'),
            '',
          );
          double price = double.tryParse(priceStr) ?? 0;
          matchesPrice = price >= _minPrice && price <= _maxPrice;
        }

        return matchesSearch && matchesPrice;
      }).toList();

      // Apply sorting
      _applySorting();
    });
  }

  void _applySorting() {
    switch (_selectedSorting) {
      case 'Nama (A-Z)':
        _filteredProducts.sort(
          (a, b) => a['title'].toString().compareTo(b['title'].toString()),
        );
        break;
      case 'Nama (Z-A)':
        _filteredProducts.sort(
          (a, b) => b['title'].toString().compareTo(a['title'].toString()),
        );
        break;
      case 'Price (High-Low)':
        _filteredProducts.sort((a, b) {
          String priceA = a['price'].toString().replaceAll(
            RegExp(r'[^\d]'),
            '',
          );
          String priceB = b['price'].toString().replaceAll(
            RegExp(r'[^\d]'),
            '',
          );
          double numA = double.tryParse(priceA) ?? 0;
          double numB = double.tryParse(priceB) ?? 0;
          return numB.compareTo(numA);
        });
        break;
      case 'Price (Low-High)':
        _filteredProducts.sort((a, b) {
          String priceA = a['price'].toString().replaceAll(
            RegExp(r'[^\d]'),
            '',
          );
          String priceB = b['price'].toString().replaceAll(
            RegExp(r'[^\d]'),
            '',
          );
          double numA = double.tryParse(priceA) ?? 0;
          double numB = double.tryParse(priceB) ?? 0;
          return numA.compareTo(numB);
        });
        break;
    }
  }

  void _showFilterModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => FilterSortingModal(
        categories: ['Handphone', 'Computer', 'Laptop', 'Tablet'],
        selectedCategories: _selectedCategories,
        selectedSorting: _selectedSorting,
        minPrice: 0,
        maxPrice: 5000000,
        currentMinPrice: _minPrice,
        currentMaxPrice: _maxPrice,
        onApply: (categories, sorting, minPrice, maxPrice) {
          setState(() {
            _selectedCategories = categories;
            _selectedSorting = sorting;
            _minPrice = minPrice;
            _maxPrice = maxPrice;
          });
          _applyFilters();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final horizontalPadding = screenWidth * 0.067;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: AppStyles.spacing15,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      color: AppStyles.darkBlue,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.05),
                  Expanded(
                    child: Text(
                      widget.categoryName,
                      style: AppStyles.textStyle16w500colorBlack,
                    ),
                  ),
                  GestureDetector(
                    onTap: _showFilterModal,
                    child: const Icon(
                      Icons.tune,
                      color: AppStyles.red,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
            // Search Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: SearchInputField(
                controller: _searchController,
                onChanged: _handleSearch,
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            // Products
            Expanded(
              child: _filteredProducts.isEmpty
                  ? _buildEmptyState()
                  : SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding,
                          vertical: AppStyles.spacing15,
                        ),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 15,
                                childAspectRatio: 0.75,
                              ),
                          itemCount: _filteredProducts.length,
                          itemBuilder: (context, index) {
                            final product = _filteredProducts[index];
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
                      ),
                    ),
            ),
            // Filter Button
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: AppStyles.spacing15,
              ),
              child: GestureDetector(
                onTap: _showFilterModal,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppStyles.borderRadius10,
                      ),
                      side: const BorderSide(
                        color: AppStyles.primaryBlue,
                        width: 1,
                      ),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Filter & Sorting',
                      style: AppStyles.textStyle14w500colorBlack.copyWith(
                        color: AppStyles.primaryBlue,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('🥺', style: const TextStyle(fontSize: 48)),
          SizedBox(height: AppStyles.spacing15),
          Text(
            'There Are No Suitable Products',
            style: AppStyles.textStyle14w500colorBlack,
          ),
          SizedBox(height: AppStyles.spacing10),
          Text(
            'Please try using other keywords to find the\nproduct here',
            style: AppStyles.textStyle12w400colorGrey,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
