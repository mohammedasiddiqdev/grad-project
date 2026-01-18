import 'package:flutter/material.dart';
import 'package:grad_project/consts/app_assets.dart';
import '../consts/app_styles.dart';
import '../views/login_view.dart';

class LoginAlertDialog extends StatelessWidget {
  final VoidCallback? onLoginTap;
  final VoidCallback? onCloseTap;

  const LoginAlertDialog({Key? key, this.onLoginTap, this.onCloseTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(50),
      child: Container(
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header with title and close button
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppStyles.spacing25,
                  AppStyles.spacing20,
                  AppStyles.spacing20,
                  AppStyles.spacing20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Login Account',
                      style: AppStyles.textStyle16w500colorBlack.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: onCloseTap ?? () => Navigator.of(context).pop(),
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          size: 16,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Content section
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppStyles.spacing25,
                  vertical: AppStyles.spacing10,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icon
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.shade100,
                      ),
                      child: Image.asset(
                        AppAssets.hello,
                        width: 24,
                        height: 24,
                      ),
                    ),
                    const SizedBox(height: AppStyles.spacing20),
                    // Main message
                    Text(
                      'Anda perlu masuk terlebih dahulu',
                      textAlign: TextAlign.center,
                      style: AppStyles.textStyle16w500colorBlack.copyWith(
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: AppStyles.spacing15),
                    // Sub message
                    Text(
                      'Silahkan login/ register telebih dahulu untuk melakukan transaksi',
                      textAlign: TextAlign.center,
                      style: AppStyles.textStyle12w400colorGrey.copyWith(
                        height: 1.29,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppStyles.spacing20),
              // Login button
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppStyles.spacing25,
                  vertical: AppStyles.spacing20,
                ),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const LoginView(),
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: ShapeDecoration(
                      color: AppStyles.primaryBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppStyles.borderRadius10,
                        ),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Login',
                        textAlign: TextAlign.center,
                        style: AppStyles.textStyle14w500colorWhite,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void show(
    BuildContext context, {
    VoidCallback? onLoginTap,
    VoidCallback? onCloseTap,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => LoginAlertDialog(
        onLoginTap: onLoginTap ?? () => Navigator.of(context).pop(),
        onCloseTap: onCloseTap ?? () => Navigator.of(context).pop(),
      ),
    );
  }
}
