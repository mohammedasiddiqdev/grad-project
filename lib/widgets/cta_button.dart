import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

/// Reusable button component for consistent CTAs across all pages
/// Supports multiple variants: primary, secondary, outlined
class CtaButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final double? width;
  final bool isEnabled;
  final bool isLoading;

  const CtaButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.variant = ButtonVariant.primary,
    this.width,
    this.isEnabled = true,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled && !isLoading ? onPressed : null,
      child: Container(
        width: width ?? double.infinity,
        height: 50,
        decoration: ShapeDecoration(
          color: _getBackgroundColor(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
            side: variant == ButtonVariant.outlined
                ? BorderSide(color: AppStyles.primaryBlue, width: 1)
                : BorderSide.none,
          ),
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation(
                      variant == ButtonVariant.outlined
                          ? AppStyles.primaryBlue
                          : Colors.white,
                    ),
                  ),
                )
              : Text(text, style: _getTextStyle()),
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    if (!isEnabled) return Colors.grey[300]!;
    switch (variant) {
      case ButtonVariant.primary:
        return AppStyles.primaryBlue;
      case ButtonVariant.secondary:
        return const Color(0xFFFE3A30);
      case ButtonVariant.outlined:
        return Colors.white;
    }
  }

  TextStyle _getTextStyle() {
    final baseStyle = AppStyles.textStyle14w500colorWhite;
    if (!isEnabled) {
      return baseStyle.copyWith(color: Colors.grey[600]);
    }
    switch (variant) {
      case ButtonVariant.primary:
        return baseStyle;
      case ButtonVariant.secondary:
        return baseStyle;
      case ButtonVariant.outlined:
        return baseStyle.copyWith(color: AppStyles.primaryBlue);
    }
  }
}

enum ButtonVariant { primary, secondary, outlined }
