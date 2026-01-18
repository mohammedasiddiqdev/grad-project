import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/search_input_field.dart';
import '../widgets/banner_card.dart';
import '../widgets/product_card.dart';
import '../widgets/news_article_card.dart';
import '../widgets/shimmer_widget.dart';
import 'category_view.dart';
import 'search_view.dart';
import 'login_view.dart';
import 'product_detail_view.dart';

class HomeView extends StatefulWidget {
  final GuestViewModel viewModel;

  const HomeView({Key? key, required this.viewModel}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late TextEditingController _searchController;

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

  void _handleSearchTap() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchView(viewModel: widget.viewModel),
      ),
    );
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              widget.viewModel.logout();
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginView()),
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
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
      body: Consumer<GuestViewModel>(
        builder: (context, viewModel, _) {
          if (viewModel.isDataLoading) {
            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Shimmer Header
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: AppStyles.spacing15,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ShimmerWidget(width: 100, height: 16),
                          ShimmerWidget(
                            width: 40,
                            height: 40,
                            borderRadius: 20,
                          ),
                        ],
                      ),
                    ),
                    // Shimmer Search Bar
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: ShimmerWidget(
                        width: double.infinity,
                        height: 45,
                        borderRadius: AppStyles.borderRadius10,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    // Shimmer Banners
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: BannerSkeleton(),
                    ),
                    SizedBox(height: screenHeight * 0.025),
                    // Shimmer Categories
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: SizedBox(
                        height: screenHeight * 0.12,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 5,
                          itemBuilder: (context, index) => Padding(
                            padding: EdgeInsets.only(
                              right: AppStyles.spacing15,
                            ),
                            child: const CategorySkeleton(),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.025),
                    // Shimmer Products Section Title
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: ShimmerWidget(width: 100, height: 14),
                    ),
                    SizedBox(height: AppStyles.spacing10),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: SizedBox(
                        height: screenHeight * 0.28,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(
                              2,
                              (index) => Padding(
                                padding: EdgeInsets.only(
                                  right: AppStyles.spacing15,
                                ),
                                child: SizedBox(
                                  width: screenWidth * 0.4,
                                  child: const ProductCardSkeleton(),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.025),
                    // Shimmer News Section
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: Column(
                        children: List.generate(
                          2,
                          (index) => Padding(
                            padding: EdgeInsets.only(
                              bottom: AppStyles.spacing15,
                            ),
                            child: const NewsArticleSkeleton(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status Bar with user profile
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: AppStyles.spacing15,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome,',
                              style: AppStyles.textStyle12w400colorGrey,
                            ),
                            Text(
                              viewModel.userFullName,
                              style: AppStyles.textStyle16w500colorBlack,
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: _handleLogout,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppStyles.primaryBlue.withOpacity(0.1),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: const Icon(
                              Icons.logout,
                              color: AppStyles.primaryBlue,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Search Bar
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: GestureDetector(
                      onTap: _handleSearchTap,
                      child: AbsorbPointer(
                        child: SearchInputField(
                          controller: _searchController,
                          onChanged: (_) {},
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  // Promo Banners
                  SizedBox(
                    height: screenHeight * 0.18,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      itemCount: viewModel.promoBanners.length,
                      itemBuilder: (context, index) {
                        final banner = viewModel.promoBanners[index];
                        return Padding(
                          padding: EdgeInsets.only(
                            right: index < viewModel.promoBanners.length - 1
                                ? AppStyles.spacing10
                                : 0,
                          ),
                          child: BannerCard(
                            imageUrl: banner['imageUrl'],
                            title: banner['title'],
                            subtitle: banner['subtitle'],
                            backgroundColor: banner['backgroundColor'],
                            textColor: banner['textColor'],
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.025),
                  // Categories
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: SizedBox(
                      height: screenHeight * 0.12,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: viewModel.categories.length,
                        itemBuilder: (context, index) {
                          final category = viewModel.categories[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              right: AppStyles.spacing15,
                            ),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CategoryView(
                                      categoryName: category['label'],
                                      viewModel: viewModel,
                                    ),
                                  ),
                                );
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: AppStyles.primaryBlue.withOpacity(
                                        0.1,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.asset(
                                      category['iconAssetPath'],
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  SizedBox(height: AppStyles.spacing10),
                                  SizedBox(
                                    width: 70,
                                    child: Text(
                                      category['label'],
                                      style: AppStyles.textStyle12w400colorGrey,
                                      textAlign: TextAlign.center,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.025),
                  // Best Sellers Section
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Best Sellers',
                          style: AppStyles.textStyle14w500colorBlack,
                        ),
                        GestureDetector(
                          onTap: () {
                            // See all best sellers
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
                  ),
                  SizedBox(height: AppStyles.spacing10),
                  SizedBox(
                    height: screenHeight * 0.28,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: Row(
                        children: List.generate(viewModel.bestSellers.length, (
                          index,
                        ) {
                          final product = viewModel.bestSellers[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              right: AppStyles.spacing15,
                            ),
                            child: SizedBox(
                              width: screenWidth * 0.4,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductDetailView(
                                        viewModel: widget.viewModel,
                                        product: product,
                                      ),
                                    ),
                                  );
                                },
                                child: ProductCard(
                                  imageUrl: product['imageUrl'],
                                  title: product['title'],
                                  price: product['price'],
                                  rating: product['rating'],
                                  reviewCount: product['reviews'],
                                  isSale: product['isSale'] ?? false,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProductDetailView(
                                          viewModel: widget.viewModel,
                                          product: product,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.025),
                  // New Arrivals Section
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'New Arrivals',
                          style: AppStyles.textStyle14w500colorBlack,
                        ),
                        GestureDetector(
                          onTap: () {
                            // See all new arrivals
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
                  ),
                  SizedBox(height: AppStyles.spacing10),
                  SizedBox(
                    height: screenHeight * 0.28,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: Row(
                        children: List.generate(viewModel.newArrivals.length, (
                          index,
                        ) {
                          final product = viewModel.newArrivals[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              right: AppStyles.spacing15,
                            ),
                            child: SizedBox(
                              width: screenWidth * 0.4,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductDetailView(
                                        viewModel: widget.viewModel,
                                        product: product,
                                      ),
                                    ),
                                  );
                                },
                                child: ProductCard(
                                  imageUrl: product['imageUrl'],
                                  title: product['title'],
                                  price: product['price'],
                                  rating: product['rating'],
                                  reviewCount: product['reviews'],
                                  isSale: product['isSale'] ?? false,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProductDetailView(
                                          viewModel: widget.viewModel,
                                          product: product,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.025),
                  // Latest News Section
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Latest News',
                          style: AppStyles.textStyle14w500colorBlack,
                        ),
                        GestureDetector(
                          onTap: () => viewModel.onSeeAllNews(context),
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
                  SizedBox(height: AppStyles.spacing10),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Column(
                      children: List.generate(viewModel.newsArticles.length, (
                        index,
                      ) {
                        final article = viewModel.newsArticles[index];
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: index < viewModel.newsArticles.length - 1
                                ? AppStyles.spacing15
                                : AppStyles.spacing25,
                          ),
                          child: NewsArticleCard(
                            imageUrl: article['imageUrl'],
                            title: article['title'],
                            subtitle: article['subtitle'],
                            date: article['date'],
                            onTap: () =>
                                viewModel.onNewsArticleTap(context, article),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
