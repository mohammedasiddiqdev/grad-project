import 'package:flutter/material.dart';
import '../consts/app_styles.dart';
import '../widgets/cta_button.dart';

/// Add to Cart Bottom Sheet
/// Shows quantity selector, variant selector, and add to cart button
class AddToCartModal extends StatefulWidget {
  final Map<String, dynamic> product;
  final Function(Map<String, dynamic>) onAddToCart;

  const AddToCartModal({
    Key? key,
    required this.product,
    required this.onAddToCart,
  }) : super(key: key);

  static void show(
    BuildContext context, {
    required Map<String, dynamic> product,
    required Function(Map<String, dynamic>) onAddToCart,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          AddToCartModal(product: product, onAddToCart: onAddToCart),
    );
  }

  @override
  State<AddToCartModal> createState() => _AddToCartModalState();
}

class _AddToCartModalState extends State<AddToCartModal> {
  int _quantity = 1;
  String _selectedVariant = 'Black';
  final List<String> _variants = ['Black', 'White', 'Blue'];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;

    // Ensure price is int
    final price = widget.product['price'] is int
        ? widget.product['price'] as int
        : int.tryParse(widget.product['price'].toString()) ?? 0;
    final total = price * _quantity;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppStyles.borderRadius20),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppStyles.spacing20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Add to Cart',
                    style: AppStyles.textStyle16w500colorBlack,
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.close, size: 24),
                  ),
                ],
              ),
            ),

            Divider(height: 1, color: Colors.grey[200]),

            SizedBox(height: AppStyles.spacing20),

            // Quantity Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Quantity', style: AppStyles.textStyle14w500colorBlack),
                  SizedBox(height: AppStyles.spacing12),
                  Row(
                    children: [
                      // Decrease Button
                      GestureDetector(
                        onTap: () {
                          if (_quantity > 1) {
                            setState(() {
                              _quantity--;
                            });
                          }
                        },
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: _quantity > 1
                                ? AppStyles.lightGrey
                                : Colors.grey[200],
                            borderRadius: BorderRadius.circular(
                              AppStyles.borderRadius6,
                            ),
                          ),
                          child: Icon(
                            Icons.remove,
                            size: 18,
                            color: _quantity > 1
                                ? AppStyles.darkBlue
                                : Colors.grey,
                          ),
                        ),
                      ),

                      SizedBox(width: AppStyles.spacing15),

                      // Quantity Display
                      Container(
                        width: 60,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(
                            AppStyles.borderRadius6,
                          ),
                        ),
                        child: Text(
                          '$_quantity',
                          style: AppStyles.textStyle14w500colorBlack,
                        ),
                      ),

                      SizedBox(width: AppStyles.spacing15),

                      // Increase Button
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _quantity++;
                          });
                        },
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppStyles.primaryBlue,
                            borderRadius: BorderRadius.circular(
                              AppStyles.borderRadius6,
                            ),
                          ),
                          child: Icon(Icons.add, size: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Variant Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Variant', style: AppStyles.textStyle14w500colorBlack),
                  SizedBox(height: AppStyles.spacing12),
                  Row(
                    spacing: AppStyles.spacing12,
                    children: _variants.map((variant) {
                      final isSelected = variant == _selectedVariant;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedVariant = variant;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: AppStyles.spacing12,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppStyles.primaryBlue
                                  : Colors.white,
                              border: Border.all(
                                color: isSelected
                                    ? AppStyles.primaryBlue
                                    : Colors.grey[300]!,
                              ),
                              borderRadius: BorderRadius.circular(
                                AppStyles.borderRadius10,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              variant,
                              style: AppStyles.textStyle14w500colorBlack
                                  .copyWith(
                                    color: isSelected
                                        ? Colors.white
                                        : AppStyles.darkBlue,
                                  ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Total Balance
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Balance',
                    style: AppStyles.textStyle12w400colorGrey,
                  ),
                  SizedBox(height: AppStyles.spacing4),
                  Text(
                    'Rp ${_formatPrice(total)}',
                    style: AppStyles.textStyle20w700colorBlack,
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Add to Cart Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: CtaButton(
                text: 'Add to Card',
                onPressed: () {
                  final cartItem = {
                    ...widget.product,
                    'quantity': _quantity,
                    'variant': _selectedVariant,
                  };
                  widget.onAddToCart(cartItem);
                  Navigator.pop(context);
                },
                variant: ButtonVariant.primary,
              ),
            ),

            SizedBox(height: AppStyles.spacing20),
          ],
        ),
      ),
    );
  }

  /// Format price to Indonesian format
  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }
}
