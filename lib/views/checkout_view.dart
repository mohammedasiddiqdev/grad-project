import 'package:flutter/material.dart';
import '../consts/app_assets.dart';
import '../consts/app_styles.dart';
import '../viewmodels/guest_viewmodel.dart';
import '../widgets/product_header.dart';
import '../widgets/cta_button.dart';
import '../widgets/filter_bottom_sheet.dart';

/// Checkout Page
/// Shows order summary, shipping options, and pricing details
class CheckoutView extends StatefulWidget {
  final GuestViewModel viewModel;
  final List<Map<String, dynamic>> cartItems;

  const CheckoutView({
    Key? key,
    required this.viewModel,
    required this.cartItems,
  }) : super(key: key);

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String _selectedShippingOption = 'j_t';
  String _promoCode = '';

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.067;
    final subtotal = _calculateSubtotal();
    final shippingCost = 50000; // Example shipping cost
    final total = subtotal + shippingCost;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            ProductHeader(
              title: 'Order Summary',
              onBackPressed: () => Navigator.pop(context),
              actions: [],
            ),

            SizedBox(height: AppStyles.spacing20),

            // Order Items Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order Items',
                    style: AppStyles.textStyle14w500colorBlack,
                  ),
                  SizedBox(height: AppStyles.spacing12),
                  ..._buildOrderItems(horizontalPadding),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Seller Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Seller', style: AppStyles.textStyle14w500colorBlack),
                  SizedBox(height: AppStyles.spacing12),
                  Container(
                    padding: const EdgeInsets.all(AppStyles.spacing15),
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppStyles.borderRadius10,
                        ),
                      ),
                      shadows: [
                        BoxShadow(
                          color: const Color(0x0C000000),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: AssetImage(AppAssets.shopImage),
                        ),
                        SizedBox(width: AppStyles.spacing12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Shop Lazada Electronics',
                                style: AppStyles.textStyle12w500colorBlack,
                              ),
                              SizedBox(height: AppStyles.spacing4),
                              Text(
                                'Official Store',
                                style: AppStyles.textStyle10w400colorGrey,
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

            SizedBox(height: AppStyles.spacing20),

            // Shipping Options Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Dukungan Pengiriman',
                        style: AppStyles.textStyle14w500colorBlack,
                      ),
                      GestureDetector(
                        onTap: () {
                          _showShippingModal(context);
                        },
                        child: Text(
                          'Change',
                          style: AppStyles.textStyle12w400colorGrey.copyWith(
                            color: AppStyles.primaryBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppStyles.spacing12),
                  _buildShippingDisplay(),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing20),

            // Promo Code Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Promo Code',
                    style: AppStyles.textStyle14w500colorBlack,
                  ),
                  SizedBox(height: AppStyles.spacing12),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter promo code',
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppStyles.spacing15,
                        vertical: AppStyles.spacing12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppStyles.borderRadius10,
                        ),
                        borderSide: const BorderSide(
                          color: Color(0xFFE0E0E0),
                          width: 1,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppStyles.borderRadius10,
                        ),
                        borderSide: const BorderSide(
                          color: Color(0xFFE0E0E0),
                          width: 1,
                        ),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _promoCode = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing25),

            // Pricing Details
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPricingRow('Subtotal', 'Rp ${_formatPrice(subtotal)}'),
                  SizedBox(height: AppStyles.spacing12),
                  _buildPricingRow(
                    'Shipping',
                    'Rp ${_formatPrice(shippingCost)}',
                  ),
                  if (_promoCode.isNotEmpty) ...[
                    SizedBox(height: AppStyles.spacing12),
                    _buildPricingRow('Discount', '- Rp 0', isDiscount: true),
                  ],
                  SizedBox(height: AppStyles.spacing15),
                  Divider(height: 1, color: Colors.grey[200]),
                  SizedBox(height: AppStyles.spacing15),
                  _buildPricingRow(
                    'Total',
                    'Rp ${_formatPrice(total)}',
                    isTotal: true,
                  ),
                ],
              ),
            ),

            SizedBox(height: AppStyles.spacing25),
          ],
        ),
      ),

      // Bottom Action Buttons (Fixed)
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(AppStyles.spacing15),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: const Color(0x0C000000),
              blurRadius: 4,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        child: Row(
          spacing: AppStyles.spacing12,
          children: [
            Expanded(
              child: CtaButton(
                text: 'Continue Shopping',
                onPressed: () {
                  Navigator.pop(context);
                },
                variant: ButtonVariant.outlined,
              ),
            ),
            Expanded(
              child: CtaButton(
                text: 'Place Order',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Order placed successfully!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  Navigator.pop(context);
                },
                variant: ButtonVariant.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build order items list
  List<Widget> _buildOrderItems(double horizontalPadding) {
    return List.generate(widget.cartItems.length, (index) {
      final item = widget.cartItems[index];
      return Padding(
        padding: EdgeInsets.only(bottom: AppStyles.spacing12),
        child: Container(
          padding: const EdgeInsets.all(AppStyles.spacing12),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
            ),
            shadows: [
              BoxShadow(
                color: const Color(0x0C000000),
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            spacing: AppStyles.spacing12,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppStyles.lightGrey,
                  borderRadius: BorderRadius.circular(AppStyles.borderRadius6),
                ),
                child: Center(
                  child: Image.asset(item['imageUrl'], fit: BoxFit.contain),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'],
                      style: AppStyles.textStyle12w500colorBlack,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: AppStyles.spacing4),
                    Text(
                      'Rp ${_formatPrice(item['price'])}',
                      style: AppStyles.textStyle12w500colorBlue,
                    ),
                  ],
                ),
              ),
              Text(
                'x${item['quantity'] ?? 1}',
                style: AppStyles.textStyle12w400colorGrey,
              ),
            ],
          ),
        ),
      );
    });
  }

  /// Build shipping option display
  Widget _buildShippingDisplay() {
    final shippingOptions = {
      'j_t': {'name': 'J&T', 'subtitle': 'Regular Express'},
      'jne': {'name': 'JNE', 'subtitle': 'REG YES'},
    };

    final selected =
        shippingOptions[_selectedShippingOption] ??
        {'name': 'J&T', 'subtitle': 'Regular Express'};

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppStyles.spacing15,
        vertical: AppStyles.spacing12,
      ),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
        ),
        shadows: [
          BoxShadow(
            color: const Color(0x0C000000),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                selected['name'] ?? 'J&T',
                style: AppStyles.textStyle14w500colorBlack,
              ),
              SizedBox(height: AppStyles.spacing4),
              Text(
                selected['subtitle'] ?? 'Regular Express',
                style: AppStyles.textStyle12w400colorGrey,
              ),
            ],
          ),
          const Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    );
  }

  /// Build pricing row
  Widget _buildPricingRow(
    String label,
    String value, {
    bool isTotal = false,
    bool isDiscount = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? AppStyles.textStyle14w500colorBlack
              : AppStyles.textStyle12w400colorGrey,
        ),
        Text(
          value,
          style: isTotal
              ? AppStyles.textStyle14w500colorBlack
              : isDiscount
              ? AppStyles.textStyle12w500colorBlue.copyWith(color: Colors.red)
              : AppStyles.textStyle12w400colorGrey,
        ),
      ],
    );
  }

  /// Calculate subtotal
  int _calculateSubtotal() {
    int total = 0;
    for (var item in widget.cartItems) {
      total += ((item['price'] ?? 0) as int) * ((item['quantity'] ?? 1) as int);
    }
    return total;
  }

  /// Format price to Indonesian format
  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  /// Show shipping modal
  void _showShippingModal(BuildContext context) {
    final shippingOptions = [
      FilterOption(value: 'j_t', label: 'J&T', subtitle: 'Regular Express'),
      FilterOption(value: 'jne', label: 'JNE', subtitle: 'REG YES'),
    ];

    FilterBottomSheet.show(
      context,
      title: 'Dukungan Pengiriman',
      options: shippingOptions,
      selectedValue: _selectedShippingOption,
      onSelected: (value) {
        setState(() {
          _selectedShippingOption = value;
        });
      },
      onApply: () {
        Navigator.pop(context);
      },
    );
  }
}
