import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class CategoryCard extends StatelessWidget {
  final String label;
  final String iconAssetPath;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const CategoryCard({
    Key? key,
    required this.label,
    required this.iconAssetPath,
    required this.backgroundColor,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        height: 76,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: AppStyles.spacing4,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: ShapeDecoration(
                color: backgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
                ),
              ),
              child: Image.asset(iconAssetPath, height: 24, width: 24),
              // child: Icon(icon, color: AppStyles.darkBlue, size: 24),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppStyles.textStyle14w400colorBlack,
            ),
          ],
        ),
      ),
    );
  }
}
