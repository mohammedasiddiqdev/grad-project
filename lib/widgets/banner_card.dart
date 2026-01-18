import 'package:flutter/material.dart';
import 'package:grad_project/consts/app_assets.dart';
import 'package:provider/provider.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import 'login_alert_dialog.dart';

class BannerCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback? onTap;

  const BannerCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
    required this.textColor,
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

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive sizing based on screen width
    // Original design: 350x177, aspect ratio: 1.977
    final containerWidth = screenWidth * 0.8;
    final containerHeight = containerWidth / 1.977;

    return Consumer<GuestViewModel>(
      builder: (context, viewModel, _) {
        return GestureDetector(
          onTap: () => _handleTap(context, viewModel),
          child: Container(
            width: containerWidth,
            height: containerHeight,
            child: Stack(
              children: [
                // Bottom shadow/accent bar
                Positioned(
                  left: containerWidth * 0.22,
                  top: containerHeight * 0.7,
                  child: Container(
                    width: containerWidth * 0.65,
                    height: containerHeight * 0.09,
                    decoration: BoxDecoration(color: const Color(0xCC0C1A30)),
                  ),
                ),
                // Light background container (right side)
                // Positioned(
                //   left: containerWidth * 0.07,
                //   top: 0,
                //   child: Container(
                //     width: containerWidth * 0.6,
                //     height: containerHeight * 0.85,
                //     decoration: ShapeDecoration(
                //       color: const Color(0xFFF8F9F6),
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(
                //           AppStyles.borderRadius10,
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                // Network image positioned on right
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: containerWidth * 0.60,
                    height: containerHeight * 0.85,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppAssets.bannerImage),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // Colored background shape with curved right edge
                Positioned(
                  left: containerWidth * 0.07,
                  top: 0,
                  child: Container(
                    width: containerWidth * 0.54,
                    height: containerHeight * 0.85,
                    decoration: ShapeDecoration(
                      color: backgroundColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(AppStyles.borderRadius10),
                          topRight: Radius.circular(containerHeight * 0.5),
                          bottomLeft: Radius.circular(AppStyles.borderRadius10),
                          bottomRight: Radius.circular(containerHeight * 0.5),
                        ),
                      ),
                    ),
                  ),
                ),
                // Title text
                Positioned(
                  left: containerWidth * 0.13,
                  top: containerHeight * 0.19,
                  child: SizedBox(
                    width: containerWidth * 0.32,
                    child: Text(
                      title,
                      style: AppStyles.textStyle20w700colorBlack.copyWith(
                        color: textColor,
                        height: 1.5,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                // Subtitle text
                Positioned(
                  left: containerWidth * 0.13,
                  top: containerHeight * 0.59,
                  child: SizedBox(
                    width: containerWidth * 0.28,
                    child: Text(
                      subtitle,
                      style: AppStyles.textStyle10w400colorBlack.copyWith(
                        color: textColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
