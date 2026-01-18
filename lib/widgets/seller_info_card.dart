import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

/// Reusable seller info card used in Product Detail and Seller Info pages
/// Maintains consistent design across all seller displays
class SellerInfoCard extends StatelessWidget {
  final String sellerName;
  final String sellerImage;
  final String? rating;
  final String? location;
  final VoidCallback? onTap;
  final bool showFollowButton;

  const SellerInfoCard({
    Key? key,
    required this.sellerName,
    required this.sellerImage,
    this.rating,
    this.location,
    this.onTap,
    this.showFollowButton = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
        child: Row(
          children: [
            // Seller Avatar
            CircleAvatar(radius: 28, backgroundImage: AssetImage(sellerImage)),
            SizedBox(width: AppStyles.spacing12),

            // Seller Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sellerName,
                    style: AppStyles.textStyle14w500colorBlack,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (location != null) ...[
                    SizedBox(height: AppStyles.spacing4),
                    Text(
                      location!,
                      style: AppStyles.textStyle12w400colorGrey,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (rating != null) ...[
                    SizedBox(height: AppStyles.spacing4),
                    Row(
                      children: [
                        Icon(Icons.star, size: 14, color: Colors.amber),
                        SizedBox(width: 4),
                        Text(
                          rating!,
                          style: AppStyles.textStyle12w500colorBlue,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            // Follow Button
            if (showFollowButton)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppStyles.spacing12,
                  vertical: AppStyles.spacing8,
                ),
                decoration: ShapeDecoration(
                  color: AppStyles.primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppStyles.borderRadius6,
                    ),
                  ),
                ),
                child: Text(
                  'Follow',
                  style: AppStyles.textStyle12w500colorBlue.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
