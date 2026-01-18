import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class SearchInputField extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback? onSearch;

  const SearchInputField({
    Key? key,
    required this.controller,
    required this.onChanged,
    this.onSearch,
  }) : super(key: key);

  @override
  State<SearchInputField> createState() => _SearchInputFieldState();
}

class _SearchInputFieldState extends State<SearchInputField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing15),
      decoration: ShapeDecoration(
        color: const Color(0xFFFAFAFA),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: widget.controller,
              onChanged: widget.onChanged,
              decoration: InputDecoration(
                hintText: 'Search Product Name',
                hintStyle: AppStyles.textStyle14w400colorGrey,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
              textAlignVertical: TextAlignVertical.center,
              style: AppStyles.textStyle14w400colorBlack,
            ),
          ),
          GestureDetector(
            onTap: widget.onSearch,
            child: const Icon(
              Icons.search,
              size: 24,
              color: AppStyles.darkBlue,
            ),
          ),
        ],
      ),
    );
  }
}
