import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

/// Reusable review card for displaying product reviews
/// Used in Product Detail page with consistent styling
class ReviewCard extends StatelessWidget {
  final String reviewerName;
  final String reviewerImage;
  final double rating;
  final String reviewText;
  final String timeAgo;

  const ReviewCard({
    Key? key,
    required this.reviewerName,
    required this.reviewerImage,
    required this.rating,
    required this.reviewText,
    required this.timeAgo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppStyles.spacing15),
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
          // Reviewer Info
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(reviewerImage),
              ),
              SizedBox(width: AppStyles.spacing12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reviewerName,
                      style: AppStyles.textStyle12w500colorBlue.copyWith(
                        color: const Color(0xFF0C1A30),
                      ),
                    ),
                    SizedBox(height: AppStyles.spacing4),
                    Row(
                      children: [
                        ...List.generate(
                          5,
                          (index) => Padding(
                            padding: EdgeInsets.only(right: 2),
                            child: Icon(
                              Icons.star,
                              size: 12,
                              color: index < rating.toInt()
                                  ? Colors.amber
                                  : Colors.grey[300],
                            ),
                          ),
                        ),
                        SizedBox(width: AppStyles.spacing8),
                        Text(
                          timeAgo,
                          style: AppStyles.textStyle10w400colorBlack.copyWith(
                            color: AppStyles.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Review Text
          SizedBox(height: AppStyles.spacing12),
          Text(
            reviewText,
            style: AppStyles.textStyle12w400colorGrey,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
