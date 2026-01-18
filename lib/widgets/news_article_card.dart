import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import 'login_alert_dialog.dart';

class NewsArticleCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String date;
  final VoidCallback? onTap;

  const NewsArticleCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.date,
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
    final containerWidth = screenWidth - AppStyles.spacing25 * 2;
    final imageWidth = containerWidth * 0.5;

    return Consumer<GuestViewModel>(
      builder: (context, viewModel, _) {
        return GestureDetector(
          onTap: () => _handleTap(context, viewModel),
          child: Container(
            width: containerWidth,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppStyles.spacing20,
              children: [
                // Content
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppStyles.spacing10,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppStyles.textStyle14w500colorBlack,
                      ),
                      Text(
                        subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppStyles.textStyle12w400colorBlack,
                      ),
                      Text(date, style: AppStyles.textStyle12w400colorGrey),
                    ],
                  ),
                ),
                // Image
                Container(
                  width: imageWidth * 0.4,
                  height: imageWidth * 0.4,
                  decoration: ShapeDecoration(
                    image: DecorationImage(
                      image: AssetImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppStyles.borderRadius10,
                      ),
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
