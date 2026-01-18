import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class VerificationCodeInput extends StatefulWidget {
  final int codeLength;
  final Function(String) onCodeChanged;

  const VerificationCodeInput({
    Key? key,
    this.codeLength = 4,
    required this.onCodeChanged,
  }) : super(key: key);

  @override
  State<VerificationCodeInput> createState() => VerificationCodeInputState();
}

class VerificationCodeInputState extends State<VerificationCodeInput> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.codeLength,
      (index) => TextEditingController(),
    );
    _focusNodes = List.generate(widget.codeLength, (index) => FocusNode());
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.isNotEmpty && index < widget.codeLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }
    _updateCode();
  }

  void _updateCode() {
    final code = _controllers.map((c) => c.text).join();
    widget.onCodeChanged(code);
  }

  String getCode() {
    return _controllers.map((c) => c.text).join();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final boxSize = screenWidth * 0.15;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: screenWidth * 0.05,
      children: List.generate(
        widget.codeLength,
        (index) => SizedBox(
          width: boxSize,
          height: boxSize,
          child: TextField(
            controller: _controllers[index],
            focusNode: _focusNodes[index],
            onChanged: (value) => _onChanged(value, index),
            maxLength: 1,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              counterText: '',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
                borderSide: const BorderSide(
                  color: Color(0xFFE0E0E0),
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
                borderSide: const BorderSide(
                  color: Color(0xFFE0E0E0),
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
                borderSide: const BorderSide(
                  color: AppStyles.primaryBlue,
                  width: 2,
                ),
              ),
              filled: true,
              fillColor: const Color(0xFFFAFAFA),
              contentPadding: EdgeInsets.zero,
            ),
            style: AppStyles.textStyle16w500colorBlack,
          ),
        ),
      ),
    );
  }
}
