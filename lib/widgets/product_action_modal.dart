import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class ProductActionModal extends StatelessWidget {
  final VoidCallback onAddToWishlist;
  final VoidCallback onShareProduct;
  final VoidCallback onAddToCart;

  const ProductActionModal({
    Key? key,
    required this.onAddToWishlist,
    required this.onShareProduct,
    required this.onAddToCart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppStyles.spacing20,
          vertical: AppStyles.spacing20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with close button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Product Action',
                  style: AppStyles.textStyle16w500colorBlack,
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.close,
                    size: 24,
                    color: AppStyles.darkBlue,
                  ),
                ),
              ],
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.04),
            // Add to Wishlist
            GestureDetector(
              onTap: () {
                onAddToWishlist();
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppStyles.spacing12,
                ),
                child: Text(
                  'Add to Wishlist',
                  style: AppStyles.textStyle14w400colorBlack,
                ),
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE0E0E0)),
            // Share Product
            GestureDetector(
              onTap: () {
                onShareProduct();
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppStyles.spacing12,
                ),
                child: Text(
                  'Share Product',
                  style: AppStyles.textStyle14w400colorBlack,
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.04),
            // Add To Cart Button
            GestureDetector(
              onTap: () {
                onAddToCart();
                Navigator.pop(context);
              },
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: ShapeDecoration(
                  color: AppStyles.primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppStyles.borderRadius10,
                    ),
                  ),
                ),
                child: Center(
                  child: Text(
                    'Add To Cart',
                    style: AppStyles.textStyle14w500colorWhite,
                  ),
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          ],
        ),
      ),
    );
  }
}
