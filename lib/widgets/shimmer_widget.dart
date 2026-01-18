import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class ShimmerWidget extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerWidget({
    Key? key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  }) : super(key: key);

  @override
  State<ShimmerWidget> createState() => _ShimmerWidgetState();
}

class _ShimmerWidgetState extends State<ShimmerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [Colors.grey[300]!, Colors.grey[200]!, Colors.grey[300]!],
              stops: [
                _controller.value - 0.3,
                _controller.value,
                _controller.value + 0.3,
              ],
            ),
          ),
        );
      },
    );
  }
}

// Product Card Skeleton Loader
class ProductCardSkeleton extends StatelessWidget {
  const ProductCardSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShimmerWidget(
          width: double.infinity,
          height: 150,
          borderRadius: AppStyles.borderRadius10,
        ),
        SizedBox(height: AppStyles.spacing10),
        ShimmerWidget(width: double.infinity, height: 12, borderRadius: 4),
        SizedBox(height: AppStyles.spacing8),
        ShimmerWidget(width: 80, height: 10, borderRadius: 4),
        SizedBox(height: AppStyles.spacing8),
        Row(
          children: [
            ShimmerWidget(width: 40, height: 10, borderRadius: 4),
            SizedBox(width: AppStyles.spacing8),
            ShimmerWidget(width: 50, height: 10, borderRadius: 4),
          ],
        ),
      ],
    );
  }
}

// Banner Skeleton Loader
class BannerSkeleton extends StatelessWidget {
  const BannerSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return ShimmerWidget(
      width: screenWidth * 0.85,
      height: 160,
      borderRadius: AppStyles.borderRadius10,
    );
  }
}

// Category Skeleton Loader
class CategorySkeleton extends StatelessWidget {
  const CategorySkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ShimmerWidget(width: 60, height: 60, borderRadius: 30),
        SizedBox(height: AppStyles.spacing10),
        ShimmerWidget(width: 70, height: 10, borderRadius: 4),
      ],
    );
  }
}

// News Article Skeleton Loader
class NewsArticleSkeleton extends StatelessWidget {
  const NewsArticleSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ShimmerWidget(
          width: 100,
          height: 100,
          borderRadius: AppStyles.borderRadius10,
        ),
        SizedBox(width: AppStyles.spacing15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerWidget(
                width: double.infinity,
                height: 12,
                borderRadius: 4,
              ),
              SizedBox(height: AppStyles.spacing10),
              ShimmerWidget(width: 150, height: 10, borderRadius: 4),
              SizedBox(height: AppStyles.spacing10),
              ShimmerWidget(width: 80, height: 10, borderRadius: 4),
            ],
          ),
        ),
      ],
    );
  }
}
