import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class TextInputField extends StatefulWidget {
  final String label;
  final String placeholder;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const TextInputField({
    Key? key,
    required this.label,
    required this.placeholder,
    this.isPassword = false,
    this.controller,
    this.validator,
  }) : super(key: key);

  @override
  State<TextInputField> createState() => _TextInputFieldState();
}

class _TextInputFieldState extends State<TextInputField> {
  late bool _obscureText;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  void _validateInput(String value) {
    if (widget.validator != null) {
      setState(() {
        _errorMessage = widget.validator!(value);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppStyles.spacing8,
      children: [
        Text(widget.label, style: AppStyles.textStyle14w400colorBlack),
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing15),
          decoration: ShapeDecoration(
            color: const Color(0xFFFAFAFA),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
              side: _errorMessage != null
                  ? const BorderSide(color: Color(0xFFFE3A30), width: 1)
                  : BorderSide.none,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  obscureText: _obscureText,
                  onChanged: _validateInput,
                  decoration: InputDecoration(
                    hintText: widget.placeholder,
                    hintStyle: AppStyles.textStyle14w400colorGrey,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  textAlignVertical: TextAlignVertical.center,
                  style: AppStyles.textStyle14w400colorBlack,
                ),
              ),
              if (widget.isPassword)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  child: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    size: 20,
                    color: AppStyles.grey,
                  ),
                ),
            ],
          ),
        ),
        if (_errorMessage != null)
          Text(
            _errorMessage!,
            style: AppStyles.textStyle10w400colorBlack.copyWith(
              color: const Color(0xFFFE3A30),
            ),
          ),
      ],
    );
  }
}
