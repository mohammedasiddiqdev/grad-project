import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

/// Reusable header for detail pages (Product Detail, Seller Info, etc)
/// Provides consistent design across all detail views
class ProductHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions; // Right side action buttons
  final Color backgroundColor;
  final bool showShadow;

  const ProductHeader({
    Key? key,
    required this.title,
    this.onBackPressed,
    this.actions,
    this.backgroundColor = Colors.white,
    this.showShadow = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: backgroundColor,
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: const Color(0x0C000000),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ]
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Back button
            if (onBackPressed != null)
              GestureDetector(
                onTap: onBackPressed,
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 24,
                  color: AppStyles.darkBlue,
                ),
              )
            else
              SizedBox(width: 24),

            // Title
            Expanded(
              child: Center(
                child: Text(
                  title,
                  style: AppStyles.textStyle16w500colorBlack,
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // Actions (right side)
            if (actions != null && actions!.isNotEmpty)
              Row(spacing: AppStyles.spacing12, children: actions!)
            else
              SizedBox(width: 24),
          ],
        ),
      ),
    );
  }
}
