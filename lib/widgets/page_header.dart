import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class PageHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const PageHeader({Key? key, required this.title, required this.subtitle})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppStyles.textStyle20w700colorBlack.copyWith(fontSize: 25),
        ),
        SizedBox(height: screenHeight * 0.045),
        Text(
          subtitle,
          style: AppStyles.textStyle14w400colorGrey.copyWith(height: 1.79),
        ),
      ],
    );
  }
}
