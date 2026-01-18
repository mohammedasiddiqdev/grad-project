import 'package:flutter/material.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/product_header.dart';

class NewsDetailView extends StatelessWidget {
  final GuestViewModel viewModel;
  final Map<String, dynamic> news;

  const NewsDetailView({Key? key, required this.viewModel, required this.news})
    : super(key: key);

  void _shareNews() {
    // Share functionality would go here
    // Could use share_plus package if added to pubspec.yaml
  }

  @override
  Widget build(BuildContext context) {
    final title = news['title']?.toString() ?? '';
    final date = news['date']?.toString() ?? '';
    final imageUrl = news['imageUrl']?.toString() ?? '';
    final content = news['content']?.toString() ?? '';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            ProductHeader(
              title: 'Detail News',
              onBackPressed: () => Navigator.pop(context),
              actions: [
                GestureDetector(
                  onTap: _shareNews,
                  child: Padding(
                    padding: const EdgeInsets.only(right: AppStyles.spacing20),
                    child: Icon(
                      Icons.share_outlined,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppStyles.spacing15),
                    // Featured Image
                    _buildFeaturedImage(imageUrl),
                    const SizedBox(height: AppStyles.spacing20),
                    // Title and Date
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppStyles.spacing25,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: AppStyles.textStyle20w700colorBlack,
                          ),
                          const SizedBox(height: AppStyles.spacing10),
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_today,
                                size: 14,
                                color: AppStyles.grey,
                              ),
                              SizedBox(width: AppStyles.spacing8),
                              Text(
                                date,
                                style: AppStyles.textStyle12w400colorGrey,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppStyles.spacing20),
                    // Article Content
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppStyles.spacing25,
                      ),
                      child: Text(
                        content,
                        style: AppStyles.textStyle14w400colorBlack.copyWith(
                          height: 1.6,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppStyles.spacing25),
                    // Other News Section
                    _buildOtherNewsSection(context),
                    const SizedBox(height: AppStyles.spacing25),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedImage(String imageUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing25),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppStyles.borderRadius15),
        child: Image.network(
          imageUrl,
          width: double.infinity,
          height: 200,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: double.infinity,
              height: 200,
              color: AppStyles.lightGrey,
              child: Icon(Icons.image, color: AppStyles.grey, size: 60),
            );
          },
        ),
      ),
    );
  }

  Widget _buildOtherNewsSection(BuildContext context) {
    // Get other news (exclude current)
    final otherNews = viewModel.newsArticles
        .where((item) => item['id'] != news['id'])
        .take(2)
        .toList();

    if (otherNews.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing25),
          child: Text('Other News', style: AppStyles.textStyle16w500colorBlack),
        ),
        const SizedBox(height: AppStyles.spacing15),
        // Other News List
        ...otherNews.map((item) => _buildOtherNewsItem(context, item)),
        const SizedBox(height: AppStyles.spacing15),
        // See All News Button
        _buildSeeAllButton(context),
      ],
    );
  }

  Widget _buildOtherNewsItem(BuildContext context, Map<String, dynamic> item) {
    final title = item['title']?.toString() ?? '';
    final subtitle = item['subtitle']?.toString() ?? '';
    final date = item['date']?.toString() ?? '';
    final imageUrl = item['imageUrl']?.toString() ?? '';

    return GestureDetector(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                NewsDetailView(viewModel: viewModel, news: item),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppStyles.spacing25,
          vertical: AppStyles.spacing10,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    title,
                    style: AppStyles.textStyle14w500colorBlack,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppStyles.spacing4),
                  // Subtitle
                  Text(
                    subtitle,
                    style: AppStyles.textStyle12w400colorGrey,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppStyles.spacing8),
                  // Date
                  Text(date, style: AppStyles.textStyle10w400colorGrey),
                ],
              ),
            ),
            const SizedBox(width: AppStyles.spacing15),
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
              child: Image.network(
                imageUrl,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 70,
                    height: 70,
                    color: AppStyles.lightGrey,
                    child: Icon(Icons.image, color: AppStyles.grey, size: 24),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeeAllButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing25),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: OutlinedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: AppStyles.primaryBlue, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
            ),
          ),
          child: Text(
            'See All News',
            style: AppStyles.textStyle16w500colorBlack.copyWith(
              color: AppStyles.primaryBlue,
            ),
          ),
        ),
      ),
    );
  }
}
