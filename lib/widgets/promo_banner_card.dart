import 'package:flutter/material.dart';
import 'package:grad_project/consts/app_assets.dart';
import '../consts/app_styles.dart';

class PromoBannerCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String? subtitle;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const PromoBannerCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    this.subtitle,
    required this.backgroundColor,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final containerWidth = screenWidth - AppStyles.spacing25 * 2;
    final containerHeight = containerWidth * 0.5;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: containerWidth,
        height: containerHeight,
        padding: const EdgeInsets.symmetric(
          horizontal: AppStyles.spacing24,
          vertical: AppStyles.spacing20,
        ),
        decoration: ShapeDecoration(
          color: backgroundColor,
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
        child: Stack(
          children: [
            // Text Content
            Positioned(
              left: AppStyles.spacing24,
              top: AppStyles.spacing20,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppStyles.spacing10,
                children: [
                  SizedBox(
                    width: containerWidth * 0.35,
                    child: Text(
                      title,
                      style: AppStyles.textStyle20w700colorBlack.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: AppStyles.textStyle14w500colorBlack.copyWith(
                        color: Colors.white,
                      ),
                    ),
                ],
              ),
            ),
            // Image
            Positioned(
              right: -containerWidth * 0.1,
              bottom: -containerHeight * 0.1,
              child: Container(
                width: containerWidth * 0.45,
                height: containerHeight * 0.8,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.powerDeviceImage),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x4C000000),
                      blurRadius: 20,
                      offset: const Offset(20, 10),
                      spreadRadius: 0,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
