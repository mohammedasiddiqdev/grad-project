import 'package:flutter/material.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/status_bar.dart';
import '../widgets/app_header.dart';
import '../widgets/page_header.dart';
import '../widgets/verification_code_input.dart';
import '../widgets/login_primary_button.dart';
import 'update_password_view.dart';
import 'profile_password_view.dart';

class VerificationView extends StatefulWidget {
  final String phoneNumber;
  final String? nextRoute; // 'reset' or 'register'
  final GuestViewModel viewModel;
  final String userEmail;
  final String userPhone;

  const VerificationView({
    Key? key,
    this.phoneNumber = '+628*******16',
    this.nextRoute = 'reset',
    required this.viewModel,
    required this.userEmail,
    required this.userPhone,
  }) : super(key: key);

  @override
  State<VerificationView> createState() => _VerificationViewState();
}

class _VerificationViewState extends State<VerificationView> {
  late GlobalKey _verificationKey;
  bool _isButtonEnabled = false;
  int _remainingTime = 180; // 3 minutes

  @override
  void initState() {
    super.initState();
    _verificationKey = GlobalKey();
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _remainingTime > 0) {
        setState(() {
          _remainingTime--;
        });
        _startTimer();
      }
    });
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  void _onCodeChanged(String code) {
    setState(() {
      _isButtonEnabled = code.length == 4;
    });
  }

  void _handleContinue() {
    final state = _verificationKey.currentState as VerificationCodeInputState?;
    final code = state?.getCode() ?? '';
    if (code.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the 4-digit code'),
          backgroundColor: Color(0xFFFE3A30),
        ),
      );
      return;
    }
    // Show success message and navigate
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Code verified successfully'),
        backgroundColor: AppStyles.primaryBlue,
      ),
    );
    // Navigate based on next route
    if (widget.nextRoute == 'register') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProfilePasswordView(
            viewModel: widget.viewModel,
            userEmail: widget.userEmail,
            userPhone: widget.userPhone,
          ),
        ),
      );
    } else {
      // Default to reset password flow
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => UpdatePasswordView(
            viewModel: widget.viewModel,
            userEmail: widget.userEmail,
            userPhone: widget.userPhone,
          ),
        ),
      );
    }
  }

  void _handleResendCode() {
    setState(() {
      _remainingTime = 180;
    });
    _startTimer();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Code resent to your phone'),
        backgroundColor: AppStyles.primaryBlue,
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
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
                    title: 'Verification',
                    subtitle:
                        'Kami telah mengirimkan kode verifikasi ke\n${widget.phoneNumber} Ganti?',
                  ),
                  SizedBox(height: screenHeight * 0.08),
                  // Verification Code Label
                  Text(
                    'Verification Code',
                    style: AppStyles.textStyle14w400colorBlack,
                  ),
                  SizedBox(height: screenHeight * 0.04),
                  // Verification Code Input
                  VerificationCodeInput(
                    key: _verificationKey,
                    onCodeChanged: _onCodeChanged,
                  ),
                  SizedBox(height: screenHeight * 0.08),
                  // Resend Code Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Kirim kode ulang dalam',
                        style: AppStyles.textStyle12w400colorGrey,
                      ),
                      SizedBox(width: AppStyles.spacing10),
                      Text(
                        _formatTime(_remainingTime),
                        style: AppStyles.textStyle12w400colorBlack,
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Center(
                    child: GestureDetector(
                      onTap: _remainingTime == 0 ? _handleResendCode : null,
                      child: Text(
                        'Re-send Code',
                        style: AppStyles.textStyle14w500colorBlack.copyWith(
                          color: _remainingTime == 0
                              ? AppStyles.primaryBlue
                              : Colors.grey,
                          decoration: _remainingTime == 0
                              ? TextDecoration.underline
                              : TextDecoration.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.12),
                  // Continue Button
                  LoginPrimaryButton(
                    text: 'Continue',
                    onTap: _handleContinue,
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
