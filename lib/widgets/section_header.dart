import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const SectionHeader({Key? key, required this.title, this.onSeeAll})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067; // 25/375

    return Container(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: AppStyles.textStyle16w500colorBlack),
          GestureDetector(
            onTap: onSeeAll,
            child: Text('See All', style: AppStyles.textStyle12w500colorBlue),
          ),
        ],
      ),
    );
  }
}
