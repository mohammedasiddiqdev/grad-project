import 'package:flutter/material.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/status_bar.dart';
import '../widgets/app_header.dart';
import '../widgets/page_header.dart';
import '../widgets/text_input_field.dart';
import '../widgets/login_primary_button.dart';
import 'home_view.dart';

class ProfilePasswordView extends StatefulWidget {
  final GuestViewModel viewModel;
  final String userEmail;
  final String userPhone;

  const ProfilePasswordView({
    Key? key,
    required this.viewModel,
    required this.userEmail,
    required this.userPhone,
  }) : super(key: key);

  @override
  State<ProfilePasswordView> createState() => _ProfilePasswordViewState();
}

class _ProfilePasswordViewState extends State<ProfilePasswordView> {
  late TextEditingController _nameController;
  late TextEditingController _passwordController;
  late TextEditingController _referralController;
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _passwordController = TextEditingController();
    _referralController = TextEditingController();
    _nameController.addListener(_checkButtonState);
    _passwordController.addListener(_checkButtonState);
  }

  void _checkButtonState() {
    setState(() {
      _isButtonEnabled =
          _nameController.text.isNotEmpty &&
          _passwordController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    _referralController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full name is required';
    }
    if (value.length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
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

  void _handleConfirmation() {
    final nameError = _validateName(_nameController.text);
    final passwordError = _validatePassword(_passwordController.text);

    if (nameError != null || passwordError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(nameError ?? passwordError ?? 'Invalid input'),
          backgroundColor: const Color(0xFFFE3A30),
        ),
      );
      return;
    }

    // Login user with provided information
    widget.viewModel.login(
      _nameController.text,
      widget.userEmail,
      widget.userPhone,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account created successfully'),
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
                    title: 'Profile & Password',
                    subtitle:
                        'Lengkapi data terakhir berikut untuk masuk ke aplikasi Mega Mall',
                  ),
                  SizedBox(height: screenHeight * 0.08),
                  // Full Name Input
                  TextInputField(
                    label: 'Full Name',
                    placeholder: 'Masukan Nama Lengkap Anda',
                    controller: _nameController,
                    validator: _validateName,
                  ),
                  SizedBox(height: screenHeight * 0.05),
                  // Password Input
                  TextInputField(
                    label: 'Password',
                    placeholder: 'Masukan Kata Sandi Akun',
                    isPassword: true,
                    controller: _passwordController,
                    validator: _validatePassword,
                  ),
                  SizedBox(height: screenHeight * 0.05),
                  // Referral Code Input (Optional)
                  TextInputField(
                    label: 'Referral Code (Optional)',
                    placeholder: 'Masukan kode referral',
                    controller: _referralController,
                  ),
                  SizedBox(height: screenHeight * 0.12),
                  // Confirmation Button
                  LoginPrimaryButton(
                    text: 'Confirmation',
                    onTap: _handleConfirmation,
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
