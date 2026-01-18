import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class AppHeader extends StatelessWidget {
  final VoidCallback? onBackPressed;

  const AppHeader({Key? key, this.onBackPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0x0C000000),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing20),
        child: Row(
          children: [
            GestureDetector(
              onTap: onBackPressed ?? () => Navigator.of(context).pop(),
              child: const Icon(
                Icons.arrow_back_ios,
                color: AppStyles.darkBlue,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
