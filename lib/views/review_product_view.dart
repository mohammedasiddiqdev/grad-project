import 'package:flutter/material.dart';
import '../consts/app_assets.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/product_header.dart';
import '../widgets/review_card.dart';

/// Review Product Page
/// Shows all product reviews with rating breakdown
class ReviewProductView extends StatefulWidget {
  final GuestViewModel viewModel;
  final Map<String, dynamic> product;

  const ReviewProductView({
    Key? key,
    required this.viewModel,
    required this.product,
  }) : super(key: key);

  @override
  State<ReviewProductView> createState() => _ReviewProductViewState();
}

class _ReviewProductViewState extends State<ReviewProductView> {
  final List<Map<String, dynamic>> _reviews = [
    {
      'name': 'Yelena Belova',
      'image': AppAssets.reviewerImage1,
      'rating': 5.0,
      'text':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'timeAgo': '2 Minggu yang lalu',
    },
    {
      'name': 'Stephan Strange',
      'image': AppAssets.reviewerImage2,
      'rating': 4.0,
      'text':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'timeAgo': '1 Bulan yang lalu',
    },
    {
      'name': 'Peter Parker',
      'image': AppAssets.reviewerImage1,
      'rating': 4.0,
      'text':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'timeAgo': '2 Bulan yang lalu',
    },
    {
      'name': "T'challa",
      'image': AppAssets.reviewerImage2,
      'rating': 3.0,
      'text':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'timeAgo': '1 Bulan yang lalu',
    },
    {
      'name': 'Tony Stark',
      'image': AppAssets.reviewerImage1,
      'rating': 5.0,
      'text':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'timeAgo': '2 Bulan yang lalu',
    },
    {
      'name': 'Peter Quill',
      'image': AppAssets.reviewerImage2,
      'rating': 4.0,
      'text':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'timeAgo': '1 Bulan yang lalu',
    },
    {
      'name': 'Wanda Maximof',
      'image': AppAssets.reviewerImage1,
      'rating': 5.0,
      'text':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'timeAgo': '2 Bulan yang lalu',
    },
  ];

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
              title: 'Review Product',
              onBackPressed: () => Navigator.pop(context),
              actions: [],
            ),

            SizedBox(height: AppStyles.spacing20),

            // Rating Summary
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                children: [
                  // Overall Rating
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Rating Number
                      Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '4.6',
                                style: AppStyles.textStyle20w700colorBlack
                                    .copyWith(fontSize: 48),
                              ),
                              Text(
                                '/5',
                                style: AppStyles.textStyle14w400colorGrey,
                              ),
                            ],
                          ),
                          SizedBox(height: AppStyles.spacing4),
                          Text(
                            '86 Reviews',
                            style: AppStyles.textStyle12w400colorGrey,
                          ),
                        ],
                      ),

                      SizedBox(width: AppStyles.spacing25),

                      // Rating Bars
                      Expanded(
                        child: Column(
                          children: [
                            _buildRatingBar(5, 70),
                            SizedBox(height: AppStyles.spacing8),
                            _buildRatingBar(4, 8),
                            SizedBox(height: AppStyles.spacing8),
                            _buildRatingBar(3, 8),
                            SizedBox(height: AppStyles.spacing8),
                            _buildRatingBar(2, 2),
                            SizedBox(height: AppStyles.spacing8),
                            _buildRatingBar(1, 1),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing25),

            // Reviews List
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                children: List.generate(_reviews.length, (index) {
                  final review = _reviews[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: AppStyles.spacing15),
                    child: ReviewCard(
                      reviewerName: review['name'],
                      reviewerImage: review['image'],
                      rating: review['rating'],
                      reviewText: review['text'],
                      timeAgo: review['timeAgo'],
                    ),
                  );
                }),
              ),
            ),

            SizedBox(height: AppStyles.spacing20),
          ],
        ),
      ),
    );
  }

  /// Build rating bar
  Widget _buildRatingBar(int stars, int percentage) {
    return Row(
      children: [
        // Stars
        Row(
          children: List.generate(5, (index) {
            return Icon(
              index < stars ? Icons.star : Icons.star_border,
              size: 16,
              color: index < stars ? Colors.amber : Colors.grey[300],
            );
          }),
        ),
        SizedBox(width: AppStyles.spacing8),

        // Progress Bar
        Expanded(
          child: Stack(
            children: [
              // Background
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(AppStyles.borderRadius6),
                ),
              ),
              // Progress
              FractionallySizedBox(
                widthFactor: percentage / 100,
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(
                      AppStyles.borderRadius6,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(width: AppStyles.spacing8),

        // Percentage
        SizedBox(
          width: 20,
          child: Text(
            '$percentage',
            style: AppStyles.textStyle12w400colorGrey,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
