import 'package:flutter/material.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/product_header.dart';
import 'news_detail_view.dart';

class NewsListView extends StatefulWidget {
  final GuestViewModel viewModel;

  const NewsListView({Key? key, required this.viewModel}) : super(key: key);

  @override
  State<NewsListView> createState() => _NewsListViewState();
}

class _NewsListViewState extends State<NewsListView> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _filteredNews = [];

  @override
  void initState() {
    super.initState();
    _filteredNews = widget.viewModel.newsArticles;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterNews(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredNews = widget.viewModel.newsArticles;
      } else {
        _filteredNews = widget.viewModel.newsArticles.where((news) {
          final title = news['title']?.toString().toLowerCase() ?? '';
          final content = news['subtitle']?.toString().toLowerCase() ?? '';
          final searchLower = query.toLowerCase();
          return title.contains(searchLower) || content.contains(searchLower);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            ProductHeader(
              title: 'News',
              onBackPressed: () => Navigator.pop(context),
            ),
            const SizedBox(height: AppStyles.spacing15),
            // Search Bar
            _buildSearchBar(),
            const SizedBox(height: AppStyles.spacing15),
            // News List
            Expanded(
              child: _filteredNews.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppStyles.spacing25,
                      ),
                      itemCount: _filteredNews.length,
                      itemBuilder: (context, index) {
                        final news = _filteredNews[index];
                        return _buildNewsItem(news, index);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing25),
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          color: AppStyles.lightGrey,
          borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
        ),
        child: TextField(
          controller: _searchController,
          onChanged: _filterNews,
          decoration: InputDecoration(
            hintText: 'Search News',
            hintStyle: AppStyles.textStyle14w400colorGrey,
            prefixIcon: Icon(Icons.search, color: AppStyles.grey, size: 20),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppStyles.spacing15,
              vertical: 12,
            ),
          ),
          style: AppStyles.textStyle14w400colorBlack,
        ),
      ),
    );
  }

  Widget _buildNewsItem(Map<String, dynamic> news, int index) {
    final title = news['title']?.toString() ?? '';
    final subtitle = news['subtitle']?.toString() ?? '';
    final date = news['date']?.toString() ?? '';
    final imageUrl = news['imageUrl']?.toString() ?? '';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                NewsDetailView(viewModel: widget.viewModel, news: news),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(
          bottom: index < _filteredNews.length - 1
              ? AppStyles.spacing15
              : AppStyles.spacing25,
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
                    style: AppStyles.textStyle16w500colorBlack,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppStyles.spacing8),
                  // Subtitle
                  Text(
                    subtitle,
                    style: AppStyles.textStyle12w400colorGrey,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppStyles.spacing8),
                  // Date
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 12,
                        color: AppStyles.grey,
                      ),
                      const SizedBox(width: AppStyles.spacing4),
                      Text(date, style: AppStyles.textStyle10w400colorGrey),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppStyles.spacing15),
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
              child: Image.network(
                imageUrl,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 90,
                    height: 90,
                    color: AppStyles.lightGrey,
                    child: Icon(Icons.image, color: AppStyles.grey, size: 30),
                  );
                },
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
          Icon(
            Icons.article_outlined,
            size: 80,
            color: AppStyles.grey.withOpacity(0.5),
          ),
          const SizedBox(height: AppStyles.spacing15),
          Text(
            'No news found',
            style: AppStyles.textStyle16w500colorBlack.copyWith(
              color: AppStyles.grey,
            ),
          ),
          const SizedBox(height: AppStyles.spacing8),
          Text(
            'Try a different search term',
            style: AppStyles.textStyle14w400colorGrey,
          ),
        ],
      ),
    );
  }
}
