import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class LoginPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isEnabled;
  final Color? backgroundColor;

  const LoginPrimaryButton({
    Key? key,
    required this.text,
    required this.onTap,
    this.isEnabled = true,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: ShapeDecoration(
          color: isEnabled
              ? (backgroundColor ?? AppStyles.primaryBlue)
              : Colors.grey.shade300,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: AppStyles.textStyle14w500colorWhite,
          ),
        ),
      ),
    );
  }
}
