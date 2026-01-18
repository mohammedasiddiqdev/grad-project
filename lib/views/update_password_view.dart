import 'package:flutter/material.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/status_bar.dart';
import '../widgets/app_header.dart';
import '../widgets/page_header.dart';
import '../widgets/text_input_field.dart';
import '../widgets/login_primary_button.dart';
import 'home_view.dart';

class UpdatePasswordView extends StatefulWidget {
  final GuestViewModel viewModel;
  final String userEmail;
  final String userPhone;

  const UpdatePasswordView({
    Key? key,
    required this.viewModel,
    required this.userEmail,
    required this.userPhone,
  }) : super(key: key);

  @override
  State<UpdatePasswordView> createState() => _UpdatePasswordViewState();
}

class _UpdatePasswordViewState extends State<UpdatePasswordView> {
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _passwordController.addListener(_checkButtonState);
    _confirmPasswordController.addListener(_checkButtonState);
  }

  void _checkButtonState() {
    setState(() {
      _isButtonEnabled =
          _passwordController.text.isNotEmpty &&
          _confirmPasswordController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }
    if (value != _passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  void _handleSaveUpdate() {
    final passwordError = _validatePassword(_passwordController.text);
    final confirmError = _validateConfirmPassword(
      _confirmPasswordController.text,
    );

    if (passwordError != null || confirmError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(passwordError ?? confirmError ?? 'Invalid input'),
          backgroundColor: const Color(0xFFFE3A30),
        ),
      );
      return;
    }
    // Show success message and navigate back to login
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password updated successfully'),
        backgroundColor: AppStyles.primaryBlue,
      ),
    );

    // Navigate to HomeView
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeView(viewModel: widget.viewModel)),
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
                    title: 'Update Password',
                    subtitle:
                        'Lengkapi data terakhir berikut untuk masuk ke aplikasi Mega Mall',
                  ),
                  SizedBox(height: screenHeight * 0.08),
                  // New Password Input
                  TextInputField(
                    label: 'New Password',
                    placeholder: 'Masukan Kata Sandi Akun',
                    isPassword: true,
                    controller: _passwordController,
                    validator: _validatePassword,
                  ),
                  SizedBox(height: screenHeight * 0.05),
                  // Confirm Password Input
                  TextInputField(
                    label: 'Confirm New Password',
                    placeholder: 'Konfirmasi Kata Sandi Akun',
                    isPassword: true,
                    controller: _confirmPasswordController,
                    validator: _validateConfirmPassword,
                  ),
                  SizedBox(height: screenHeight * 0.12),
                  // Save Update Button
                  LoginPrimaryButton(
                    text: 'Save Update',
                    onTap: _handleSaveUpdate,
                    isEnabled: _isButtonEnabled,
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
