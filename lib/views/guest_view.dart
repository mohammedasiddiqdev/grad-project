import 'package:flutter/material.dart';
import 'package:grad_project/consts/app_assets.dart';
import 'package:provider/provider.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/product_card.dart';
import '../widgets/news_article_card.dart';
import '../widgets/section_header.dart';
import '../widgets/category_card.dart';
import '../widgets/banner_card.dart';
import '../widgets/promo_banner_card.dart';
import '../widgets/shimmer_widget.dart';
import 'search_view.dart';
import 'login_view.dart';
import 'product_detail_view.dart';

class GuestView extends StatelessWidget {
  final GuestViewModel viewModel;

  const GuestView({Key? key, required this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<GuestViewModel>(
        builder: (context, _, __) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                const SizedBox(height: AppStyles.spacing20),
                _buildHeader(context),
                // Search Bar
                _buildSearchBar(context),
                // Promotional Banner (only show when logged in)
                if (!viewModel.isGuest) ...[
                  SizedBox(height: AppStyles.spacing15),
                  viewModel.isDataLoading
                      ? _buildBannerShimmer()
                      : _buildPromoBanner(context, viewModel),
                  SizedBox(height: AppStyles.spacing20),
                ],
                // Categories
                viewModel.isDataLoading
                    ? _buildCategoriesShimmer()
                    : _buildCategories(context, viewModel),
                SizedBox(height: AppStyles.spacing20),
                // Featured Products Section
                SectionHeader(
                  title: 'Categories',
                  onSeeAll: viewModel.onSeeAllFeatured,
                ),
                SizedBox(height: AppStyles.spacing12),
                viewModel.isDataLoading
                    ? _buildProductsShimmer(context)
                    : _buildProductsGrid(context, viewModel.featuredProducts),
                SizedBox(height: AppStyles.spacing20),
                // Special Banner (only show when logged in)
                if (!viewModel.isGuest) ...[
                  viewModel.isDataLoading
                      ? _buildBannerShimmer()
                      : _buildSpecialBanner(context, viewModel),
                  SizedBox(height: AppStyles.spacing20),
                ],
                // Featured Product Section
                SectionHeader(
                  title: 'Featured Product',
                  onSeeAll: viewModel.onSeeAllFeatured,
                ),
                SizedBox(height: AppStyles.spacing12),
                viewModel.isDataLoading
                    ? _buildProductsShimmer(context)
                    : _buildProductsGrid(context, viewModel.featuredProducts),
                SizedBox(height: AppStyles.spacing20),
                // Best Sellers Section
                SectionHeader(
                  title: 'Best Sellers',
                  onSeeAll: viewModel.onSeeAllBestSellers,
                ),
                SizedBox(height: AppStyles.spacing12),
                viewModel.isDataLoading
                    ? _buildProductsShimmer(context)
                    : _buildProductsGrid(context, viewModel.bestSellers),
                SizedBox(height: AppStyles.spacing20),
                // Best Banner (only show when logged in)
                if (!viewModel.isGuest) ...[
                  viewModel.isDataLoading
                      ? _buildBannerShimmer()
                      : _buildBestBanner(context, viewModel),
                  SizedBox(height: AppStyles.spacing20),
                ],
                // New Arrivals Section
                SectionHeader(
                  title: 'New Arrivals',
                  onSeeAll: viewModel.onSeeAllBestSellers,
                ),
                SizedBox(height: AppStyles.spacing12),
                viewModel.isDataLoading
                    ? _buildProductsShimmer(context)
                    : _buildProductsGrid(context, viewModel.newArrivals),
                SizedBox(height: AppStyles.spacing20),
                // Top Rated Section
                SectionHeader(
                  title: 'Top Rated Product',
                  onSeeAll: viewModel.onSeeAllBestSellers,
                ),
                SizedBox(height: AppStyles.spacing12),
                viewModel.isDataLoading
                    ? _buildProductsShimmer(context)
                    : _buildProductsGrid(context, viewModel.topRated),
                SizedBox(height: AppStyles.spacing20),
                // Special Offers Section
                SectionHeader(
                  title: 'Special Offers',
                  onSeeAll: viewModel.onSeeAllBestSellers,
                ),
                SizedBox(height: AppStyles.spacing12),
                viewModel.isDataLoading
                    ? _buildProductsShimmer(context)
                    : _buildProductsGrid(context, viewModel.specialOffers),
                SizedBox(height: AppStyles.spacing20),
                // Latest News Section (only show when logged in)
                if (!viewModel.isGuest) ...[
                  SectionHeader(
                    title: 'Latest News',
                    onSeeAll: () => viewModel.onSeeAllNews(context),
                  ),
                  SizedBox(height: AppStyles.spacing12),
                  viewModel.isDataLoading
                      ? _buildNewsShimmer()
                      : _buildNewsArticles(context, viewModel),
                  SizedBox(height: AppStyles.spacing20),
                  // See All News Button
                  _buildSeeAllButton(context),
                  SizedBox(height: AppStyles.spacing20),
                ],
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomNav(viewModel),
    );
  }

  // Header Widget
  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0x0C000000),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Mega Mall',
              style: AppStyles.textStyle20w700colorBlack.copyWith(
                color: Color(0xff3669C9),
              ),
            ),
            Row(
              children: [
                Image.asset(AppAssets.notificationIcon, width: 24, height: 24),
                SizedBox(width: AppStyles.spacing12),
                Image.asset(AppAssets.cartIcon, width: 24, height: 24),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Search Bar Widget
  Widget _buildSearchBar(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: AppStyles.spacing12,
      ),
      child: GestureDetector(
        onTap: () {
          final viewModel = context.read<GuestViewModel>();
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => SearchView(viewModel: viewModel)),
          );
        },
        child: Container(
          height: 50,
          decoration: ShapeDecoration(
            color: AppStyles.lightGrey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppStyles.spacing20,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Search Product Name',
                    style: AppStyles.textStyle14w500colorBlack.copyWith(
                      color: AppStyles.grey,
                    ),
                  ),
                ),
                Image.asset(AppAssets.searchIcon, width: 24, height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Promo Banner Widget
  Widget _buildPromoBanner(BuildContext context, GuestViewModel viewModel) {
    // final screenWidth = MediaQuery.of(context).size.width;
    // final horizontalPadding = screenWidth * 0.067;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2),
        child: Row(
          spacing: AppStyles.spacing15,
          children: List.generate(viewModel.promoBanners.length, (index) {
            final banner = viewModel.promoBanners[index];
            return BannerCard(
              imageUrl: banner['imageUrl'],
              title: banner['title'],
              subtitle: banner['subtitle'],
              backgroundColor: banner['backgroundColor'],
              textColor: banner['textColor'],
            );
          }),
        ),
      ),
    );
  }

  // Categories Widget
  Widget _buildCategories(BuildContext context, GuestViewModel viewModel) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding * .5),
        child: Row(
          spacing: AppStyles.spacing10,
          children: List.generate(viewModel.categories.length, (index) {
            final category = viewModel.categories[index];
            final colors = [
              AppStyles.lightPurple,
              AppStyles.lightGrey,
              Colors.yellow.shade100,
              AppStyles.lightBlue,
              AppStyles.lightBlue,
            ];
            return CategoryCard(
              label: category['label'],
              iconAssetPath: category['iconAssetPath'],
              backgroundColor: colors[index % colors.length],
              onTap: () => viewModel.onCategoryTap(category['label']),
            );
          }),
        ),
      ),
    );
  }

  // Products Horizontal List Widget
  Widget _buildProductsGrid(
    BuildContext context,
    List<Map<String, dynamic>> products,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;
    final cardWidth = screenWidth * 0.4; // Each card takes 40% of screen width

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: Row(
          spacing: AppStyles.spacing15,
          children: List.generate(products.length, (index) {
            final product = products[index];
            return SizedBox(
              width: cardWidth,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailView(
                        viewModel: Provider.of<GuestViewModel>(
                          context,
                          listen: false,
                        ),
                        product: product,
                      ),
                    ),
                  );
                },
                child: ProductCard(
                  imageUrl: product['imageUrl'],
                  title: product['title'],
                  price: product['price'],
                  originalPrice: product['originalPrice'],
                  rating: product['rating'],
                  reviewCount: product['reviews'],
                  isSale: product['isSale'] ?? false,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailView(
                          viewModel: Provider.of<GuestViewModel>(
                            context,
                            listen: false,
                          ),
                          product: product,
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // Special Banner
  Widget _buildSpecialBanner(BuildContext context, GuestViewModel viewModel) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: Row(
          spacing: AppStyles.spacing15,
          children: List.generate(viewModel.specialBanners.length, (index) {
            final banner = viewModel.specialBanners[index];
            return PromoBannerCard(
              imageUrl: banner['imageUrl'],
              title: banner['title'],
              subtitle: banner['subtitle'],
              backgroundColor: banner['backgroundColor'],
            );
          }),
        ),
      ),
    );
  }

  // Best Banner
  Widget _buildBestBanner(BuildContext context, GuestViewModel viewModel) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: Row(
          spacing: AppStyles.spacing15,
          children: List.generate(viewModel.bestBanners.length, (index) {
            final banner = viewModel.bestBanners[index];
            return PromoBannerCard(
              imageUrl: banner['imageUrl'],
              title: banner['title'],
              subtitle: banner['subtitle'],
              backgroundColor: banner['backgroundColor'],
            );
          }),
        ),
      ),
    );
  }

  // News Articles Widget
  Widget _buildNewsArticles(BuildContext context, GuestViewModel viewModel) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        spacing: AppStyles.spacing20,
        children: List.generate(viewModel.newsArticles.length, (index) {
          final article = viewModel.newsArticles[index];
          return NewsArticleCard(
            imageUrl: article['imageUrl'],
            title: article['title'],
            subtitle: article['subtitle'],
            date: article['date'],
            onTap: () => viewModel.onNewsArticleTap(context, article),
          );
        }),
      ),
    );
  }

  // See All Button
  Widget _buildSeeAllButton(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: const BorderSide(width: 1, color: AppStyles.darkBlue),
            borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
          ),
        ),
        child: Center(
          child: Text(
            'See All News',
            style: AppStyles.textStyle14w500colorBlack,
          ),
        ),
      ),
    );
  }

  // Bottom Navigation Bar
  Widget _buildBottomNav(GuestViewModel viewModel) {
    return Container(
      height: 60,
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
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _navItem(AppAssets.homeIcon, 'HOME', isActive: true),
          _navItem(AppAssets.wishlistIcon, 'WISHLIST'),
          _navItem(AppAssets.orderIcon, 'ORDER'),
          Builder(
            builder: (context) => GestureDetector(
              onTap: () {
                if (viewModel.isGuest) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginView()),
                  );
                }
              },
              child: _navItem(
                AppAssets.profileIcon,
                viewModel.isGuest ? 'LOGIN' : 'PROFILE',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem(String image, String label, {bool isActive = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          image,
          color: isActive ? AppStyles.primaryBlue : AppStyles.darkBlue,
          width: 24,
          height: 24,
        ),
        SizedBox(height: AppStyles.spacing4),
        Text(
          label,
          style: (isActive
              ? AppStyles.textStyle10w500colorGrey.copyWith(
                  color: AppStyles.primaryBlue,
                )
              : AppStyles.textStyle10w500colorGrey),
        ),
      ],
    );
  }

  // Shimmer Loaders
  Widget _buildBannerShimmer() {
    return Builder(
      builder: (context) {
        final screenWidth = MediaQuery.of(context).size.width;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              spacing: AppStyles.spacing15,
              children: List.generate(3, (index) {
                return ShimmerWidget(
                  width: screenWidth * 0.85,
                  height: 160,
                  borderRadius: AppStyles.borderRadius10,
                );
              }),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoriesShimmer() {
    return Builder(
      builder: (context) {
        final screenWidth = MediaQuery.of(context).size.width;
        final horizontalPadding = screenWidth * 0.067;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding * .5),
            child: Row(
              spacing: AppStyles.spacing10,
              children: List.generate(5, (index) => CategorySkeleton()),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductsShimmer(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;
    final cardWidth = screenWidth * 0.4;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: Row(
          spacing: AppStyles.spacing15,
          children: List.generate(4, (index) {
            return SizedBox(width: cardWidth, child: ProductCardSkeleton());
          }),
        ),
      ),
    );
  }

  Widget _buildNewsShimmer() {
    return Builder(
      builder: (context) {
        final screenWidth = MediaQuery.of(context).size.width;
        final horizontalPadding = screenWidth * 0.067;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            spacing: AppStyles.spacing20,
            children: List.generate(3, (index) => NewsArticleSkeleton()),
          ),
        );
      },
    );
  }
}
