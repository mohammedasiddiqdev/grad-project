import 'package:flutter/material.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/status_bar.dart';
import '../widgets/app_header.dart';
import '../widgets/page_header.dart';
import '../widgets/text_input_field.dart';
import '../widgets/login_primary_button.dart';
import 'verification_view.dart';

class RegisterView extends StatefulWidget {
  final GuestViewModel viewModel;

  const RegisterView({Key? key, required this.viewModel}) : super(key: key);

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  late TextEditingController _emailController;
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _emailController.addListener(_checkButtonState);
  }

  void _checkButtonState() {
    setState(() {
      _isButtonEnabled = _emailController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email/Phone is required';
    }
    if (!RegExp(
          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
        ).hasMatch(value) &&
        !RegExp(r'^[0-9]{10,}$').hasMatch(value)) {
      return 'Enter valid email or phone number';
    }
    return null;
  }

  void _handleContinue() {
    final emailError = _validateEmail(_emailController.text);
    if (emailError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(emailError),
          backgroundColor: const Color(0xFFFE3A30),
        ),
      );
      return;
    }
    // Navigate to verification view with register route
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VerificationView(
          nextRoute: 'register',
          viewModel: widget.viewModel,
          userEmail: _emailController.text,
          userPhone: _emailController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final horizontalPadding = screenWidth * 0.067;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Bar
            const StatusBar(),
            // Header with back button
            AppHeader(onBackPressed: () => Navigator.of(context).pop()),
            // Main content
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: screenHeight * 0.08),
                  // Title and Subtitle
                  PageHeader(
                    title: 'Register Account',
                    subtitle: 'Masukan Email/ No. Hp untuk mendaftar',
                  ),
                  SizedBox(height: screenHeight * 0.08),
                  // Email Input
                  TextInputField(
                    label: 'Email/ Phone',
                    placeholder: 'Masukan Alamat Email/ No Telepon Anda',
                    controller: _emailController,
                    validator: _validateEmail,
                  ),
                  SizedBox(height: screenHeight * 0.16),
                  // Continue Button
                  LoginPrimaryButton(
                    text: 'Continue',
                    onTap: _handleContinue,
                    isEnabled: _isButtonEnabled,
                  ),
                  SizedBox(height: screenHeight * 0.04),
                  // Sign In Link
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Have an Account? ',
                          style: AppStyles.textStyle14w400colorGrey,
                        ),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Text(
                            'Sign In',
                            style: AppStyles.textStyle14w500colorBlack.copyWith(
                              color: AppStyles.primaryBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
