import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

/// Reusable modal for filter, sorting, and shipping options
/// Used consistently across category, product detail, and checkout pages
class FilterBottomSheet extends StatelessWidget {
  final String title;
  final List<FilterOption> options;
  final String? selectedValue;
  final Function(String) onSelected;
  final VoidCallback? onApply;
  final VoidCallback? onReset;

  const FilterBottomSheet({
    Key? key,
    required this.title,
    required this.options,
    this.selectedValue,
    required this.onSelected,
    this.onApply,
    this.onReset,
  }) : super(key: key);

  static void show(
    BuildContext context, {
    required String title,
    required List<FilterOption> options,
    required Function(String) onSelected,
    String? selectedValue,
    VoidCallback? onApply,
    VoidCallback? onReset,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppStyles.borderRadius20),
        ),
      ),
      builder: (context) => FilterBottomSheet(
        title: title,
        options: options,
        selectedValue: selectedValue,
        onSelected: onSelected,
        onApply: onApply,
        onReset: onReset,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppStyles.borderRadius20),
            ),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(AppStyles.spacing20),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey[200]!, width: 1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: AppStyles.textStyle16w500colorBlack),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.close, color: AppStyles.darkBlue),
                    ),
                  ],
                ),
              ),

              // Options List
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options[index];
                    final isSelected = selectedValue == option.value;
                    return GestureDetector(
                      onTap: () => onSelected(option.value),
                      child: Container(
                        color: isSelected
                            ? Colors.blue[50]
                            : Colors.transparent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppStyles.spacing20,
                          vertical: AppStyles.spacing15,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    option.label,
                                    style: AppStyles.textStyle14w500colorBlack,
                                  ),
                                  if (option.subtitle != null) ...[
                                    SizedBox(height: AppStyles.spacing4),
                                    Text(
                                      option.subtitle!,
                                      style: AppStyles.textStyle12w400colorGrey,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            if (isSelected)
                              Icon(
                                Icons.check,
                                color: AppStyles.primaryBlue,
                                size: 24,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Action Buttons
              Container(
                padding: const EdgeInsets.all(AppStyles.spacing20),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.grey[200]!, width: 1),
                  ),
                ),
                child: Row(
                  spacing: AppStyles.spacing12,
                  children: [
                    if (onReset != null)
                      Expanded(
                        child: GestureDetector(
                          onTap: onReset,
                          child: Container(
                            height: 50,
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppStyles.borderRadius10,
                                ),
                                side: const BorderSide(
                                  color: AppStyles.primaryBlue,
                                ),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'Reset',
                                style: AppStyles.textStyle14w500colorBlack
                                    .copyWith(color: AppStyles.primaryBlue),
                              ),
                            ),
                          ),
                        ),
                      ),
                    if (onApply != null)
                      Expanded(
                        child: GestureDetector(
                          onTap: onApply,
                          child: Container(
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
                                'Apply',
                                style: AppStyles.textStyle14w500colorWhite,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class FilterOption {
  final String value;
  final String label;
  final String? subtitle;

  FilterOption({required this.value, required this.label, this.subtitle});
}
