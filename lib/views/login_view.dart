import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/text_input_field.dart';
import '../widgets/login_primary_button.dart';
import '../widgets/status_bar.dart';
import '../widgets/app_header.dart';
import '../widgets/page_header.dart';
import 'reset_password_view.dart';
import 'register_view.dart';
import 'home_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _emailController.addListener(_checkButtonState);
    _passwordController.addListener(_checkButtonState);
  }

  void _checkButtonState() {
    setState(() {
      _isButtonEnabled =
          _emailController.text.isNotEmpty &&
          _passwordController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email/Phone is required';
    }
    // Basic email validation
    if (!RegExp(
          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
        ).hasMatch(value) &&
        !RegExp(r'^[0-9]{10,}$').hasMatch(value)) {
      return 'Enter valid email or phone number';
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

  void _handleLogin() {
    final emailError = _validateEmail(_emailController.text);
    final passwordError = _validatePassword(_passwordController.text);

    if (emailError != null || passwordError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(emailError ?? passwordError ?? 'Invalid input'),
          backgroundColor: const Color(0xFFFE3A30),
        ),
      );
      return;
    }

    // Get viewModel from Provider and login
    final viewModel = context.read<GuestViewModel>();
    String userFullName = _emailController.text.split('@')[0];

    viewModel.login(userFullName, _emailController.text, '');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Login successfully'),
        backgroundColor: AppStyles.primaryBlue,
      ),
    );

    // Navigate to HomeView
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeView(viewModel: viewModel)),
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
                    title: 'Welcome back to \nMega Mall',
                    subtitle: 'Silahkan masukan data untuk login',
                  ),
                  SizedBox(height: screenHeight * 0.08),
                  // Email Input
                  TextInputField(
                    label: 'Email/ Phone',
                    placeholder: 'Masukan Alamat Email/ No Telepon Anda',
                    controller: _emailController,
                    validator: _validateEmail,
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
                  SizedBox(height: screenHeight * 0.08),
                  // Sign In Button
                  LoginPrimaryButton(
                    text: 'Sign In',
                    onTap: _handleLogin,
                    isEnabled: _isButtonEnabled,
                  ),
                  SizedBox(height: screenHeight * 0.04),
                  // Footer Links
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Navigate to forgot password
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ResetPasswordView(
                                viewModel: context.read<GuestViewModel>(),
                              ),
                            ),
                          );
                        },
                        child: Text(
                          'Forgot Password',
                          style: AppStyles.textStyle14w500colorBlack,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          // Navigate to sign up
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RegisterView(
                                viewModel: context.read<GuestViewModel>(),
                              ),
                            ),
                          );
                        },
                        child: Text(
                          'Sign Up',
                          style: AppStyles.textStyle14w500colorBlack.copyWith(
                            color: AppStyles.primaryBlue,
                          ),
                        ),
                      ),
                    ],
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
