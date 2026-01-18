import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import 'login_alert_dialog.dart';
import 'product_action_modal.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String price;
  final String? originalPrice;
  final double rating;
  final int reviewCount;
  final bool isSale;
  final VoidCallback? onTap;

  const ProductCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviewCount,
    this.isSale = false,
    this.onTap,
  }) : super(key: key);

  void _handleTap(BuildContext context, GuestViewModel viewModel) {
    if (viewModel.isGuest) {
      LoginAlertDialog.show(
        context,
        onLoginTap: () {
          Navigator.of(context).pop();
          // Navigate to login page
        },
      );
    } else {
      onTap?.call();
    }
  }

  void _handleLongPress(BuildContext context, GuestViewModel viewModel) {
    if (viewModel.isGuest) {
      LoginAlertDialog.show(
        context,
        onLoginTap: () {
          Navigator.of(context).pop();
          // Navigate to login page
        },
      );
    } else {
      showModalBottomSheet(
        context: context,
        builder: (context) => ProductActionModal(
          onAddToWishlist: () {
            viewModel.addToWishlist({
              'imageUrl': imageUrl,
              'title': title,
              'price': price,
              'rating': rating,
              'reviews': reviewCount,
              'isSale': isSale,
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Added to Wishlist'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          onShareProduct: () {
            viewModel.shareProduct({
              'imageUrl': imageUrl,
              'title': title,
              'price': price,
              'rating': rating,
              'reviews': reviewCount,
              'isSale': isSale,
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Product shared'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          onAddToCart: () {
            viewModel.addToCart({
              'imageUrl': imageUrl,
              'title': title,
              'price': price,
              'rating': rating,
              'reviews': reviewCount,
              'isSale': isSale,
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Added to Cart'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GuestViewModel>(
      builder: (context, viewModel, _) {
        return GestureDetector(
          onTap: () => _handleTap(context, viewModel),
          onLongPress: () => _handleLongPress(context, viewModel),
          child: Container(
            padding: const EdgeInsets.all(AppStyles.spacing10),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
              ),
              shadows: [
                BoxShadow(
                  color: const Color(0x0C000000),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: AppStyles.spacing20,
              children: [
                // Image Container with Sale Badge
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          AppStyles.borderRadius10,
                        ),
                        child: Image.asset(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey.shade200,
                              alignment: Alignment.center,
                              child: Icon(
                                Icons.broken_image_outlined,
                                color: Colors.grey.shade500,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    if (isSale)
                      Positioned(
                        top: AppStyles.spacing8,
                        right: AppStyles.spacing8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppStyles.spacing8,
                            vertical: AppStyles.spacing4,
                          ),
                          decoration: ShapeDecoration(
                            color: AppStyles.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppStyles.borderRadius10 / 2,
                              ),
                            ),
                          ),
                          child: Text(
                            'SALE',
                            style: AppStyles.textStyle10w400colorBlack,
                          ),
                        ),
                      ),
                  ],
                ),
                // Product Info
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppStyles.spacing10,
                  children: [
                    // Title and Price
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppStyles.spacing4,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppStyles.textStyle14w500colorBlack,
                        ),
                        Text(price, style: AppStyles.textStyle12w700colorRed),
                        if (originalPrice != null)
                          Text(
                            originalPrice!,
                            style: AppStyles.textStyle10w500colorGrey.copyWith(
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                      ],
                    ),
                    // Rating and Review
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: AppStyles.spacing10,
                          children: [
                            const Icon(
                              Icons.star,
                              size: 11,
                              color: AppStyles.red,
                            ),
                            Text(
                              rating.toString(),
                              style: AppStyles.textStyle10w400colorBlack,
                            ),
                            Text(
                              '$reviewCount Reviews',
                              style: AppStyles.textStyle10w400colorBlack,
                            ),
                          ],
                        ),
                        const Icon(
                          Icons.favorite_outline,
                          size: 14,
                          color: AppStyles.darkBlue,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
