# Quick Start - Design Components

## 🎨 New Components Available

### 1️⃣ ProductHeader
```dart
import 'package:grad_project/widgets/product_header.dart';

ProductHeader(
  title: 'Detail Product',
  onBackPressed: () => Navigator.pop(context),
  actions: [
    Icon(Icons.share),
    Icon(Icons.favorite),
  ],
)
```

### 2️⃣ SellerInfoCard
```dart
import 'package:grad_project/widgets/seller_info_card.dart';

SellerInfoCard(
  sellerName: 'Shop Name',
  sellerImage: AppAssets.shopImage,
  rating: '4.6',
  location: 'City Name',
  showFollowButton: true,
  onTap: () => navigateTo(),
)
```

### 3️⃣ ReviewCard
```dart
import 'package:grad_project/widgets/review_card.dart';

ReviewCard(
  reviewerName: 'John Doe',
  reviewerImage: AppAssets.profileImage,
  rating: 4.5,
  reviewText: 'Great product!',
  timeAgo: '5 days ago',
)
```

### 4️⃣ CtaButton
```dart
import 'package:grad_project/widgets/cta_button.dart';

// Primary (Blue)
CtaButton(
  text: 'Add to Cart',
  onPressed: () {},
  variant: ButtonVariant.primary,
)

// Secondary (Red)
CtaButton(
  text: 'Save',
  onPressed: () {},
  variant: ButtonVariant.secondary,
)

// Outlined (Blue Border)
CtaButton(
  text: 'Cancel',
  onPressed: () {},
  variant: ButtonVariant.outlined,
)
```

### 5️⃣ FilterBottomSheet
```dart
import 'package:grad_project/widgets/filter_bottom_sheet.dart';

FilterBottomSheet.show(
  context,
  title: 'Select Option',
  options: [
    FilterOption(value: '1', label: 'Option 1'),
    FilterOption(value: '2', label: 'Option 2'),
  ],
  onSelected: (value) => setState(() => selected = value),
  onApply: () => Navigator.pop(context),
)
```

---

## 🎯 Quick Example - Product Detail Page

```dart
import 'package:grad_project/widgets/product_header.dart';
import 'package:grad_project/widgets/seller_info_card.dart';
import 'package:grad_project/widgets/review_card.dart';
import 'package:grad_project/widgets/cta_button.dart';

class ProductDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Header
      body: Column(
        children: [
          // 1. Header
          ProductHeader(
            title: 'Details',
            onBackPressed: () => Navigator.pop(context),
          ),
          
          // 2. Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Product image here
                  
                  // 3. Seller Card
                  SellerInfoCard(
                    sellerName: 'Store Name',
                    sellerImage: AppAssets.shopImage,
                    rating: '4.8',
                  ),
                  
                  // 4. Reviews
                  ReviewCard(
                    reviewerName: 'User',
                    reviewerImage: AppAssets.profileImage,
                    rating: 5.0,
                    reviewText: 'Amazing!',
                    timeAgo: 'Today',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      
      // Bottom buttons
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(AppStyles.spacing15),
        child: Row(
          spacing: AppStyles.spacing12,
          children: [
            // 5. Outlined Button
            Expanded(
              child: CtaButton(
                text: 'Wishlist',
                onPressed: () {},
                variant: ButtonVariant.outlined,
              ),
            ),
            // 6. Primary Button
            Expanded(
              child: CtaButton(
                text: 'Add Cart',
                onPressed: () {},
                variant: ButtonVariant.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 📋 Copy-Paste Templates

### Product Detail Page
```dart
class ProductDetailView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ProductHeader(title: 'Product Details', onBackPressed: () => Navigator.pop(context)),
            // Content here
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(AppStyles.spacing15),
        child: Row(spacing: AppStyles.spacing12, children: [
          Expanded(child: CtaButton(text: 'Wishlist', onPressed: () {}, variant: ButtonVariant.outlined)),
          Expanded(child: CtaButton(text: 'Add to Cart', onPressed: () {}, variant: ButtonVariant.primary)),
        ]),
      ),
    );
  }
}
```

### Seller Info Page
```dart
class SellerInfoView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ProductHeader(title: 'Seller Info', onBackPressed: () => Navigator.pop(context)),
            SellerInfoCard(sellerName: 'Store', sellerImage: AppAssets.shopImage, showFollowButton: true),
            // Products grid here
          ],
        ),
      ),
    );
  }
}
```

### Checkout/Shipping Page
```dart
class CheckoutView extends StatefulWidget {
  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String selectedShipping = 'jst';
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(child: Column(children: [
        ProductHeader(title: 'Checkout', onBackPressed: () => Navigator.pop(context)),
        // Order summary
      ])),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(AppStyles.spacing15),
        child: CtaButton(
          text: 'Continue',
          onPressed: () => FilterBottomSheet.show(
            context,
            title: 'Select Shipping',
            options: [
              FilterOption(value: 'jst', label: 'J&T', subtitle: 'Rp 25.000'),
              FilterOption(value: 'jne', label: 'JNE', subtitle: 'Rp 30.000'),
            ],
            onSelected: (v) => setState(() => selectedShipping = v),
          ),
          variant: ButtonVariant.primary,
        ),
      ),
    );
  }
}
```

---

## 🎨 Styling Quick Reference

### Text Styles
```dart
AppStyles.textStyle20w700colorBlack     // Page titles
AppStyles.textStyle16w500colorBlack     // Section headers
AppStyles.textStyle14w500colorBlack     // Body text (bold)
AppStyles.textStyle14w400colorBlack     // Body text (regular)
AppStyles.textStyle12w500colorBlue      // Small links
AppStyles.textStyle12w400colorGrey      // Small secondary text
```

### Spacing
```dart
AppStyles.spacing4         // 4px
AppStyles.spacing8         // 8px
AppStyles.spacing12        // 12px
AppStyles.spacing15        // 15px
AppStyles.spacing20        // 20px
```

### Colors
```dart
AppStyles.primaryBlue      // #3669C9
AppStyles.darkBlue         // #0C1A30
AppStyles.red              // #FE3A30
AppStyles.green            // #0ACF83
AppStyles.grey             // #838589
AppStyles.lightGrey        // #FAFAFA
```

### Border Radius
```dart
AppStyles.borderRadius6    // 6px (small buttons)
AppStyles.borderRadius10   // 10px (standard)
AppStyles.borderRadius15   // 15px (large)
AppStyles.borderRadius20   // 20px (very large)
```

---

## ✅ Checklist for New Pages

- [ ] Import all needed components
- [ ] Use ProductHeader for page title
- [ ] Use CtaButton for all actions
- [ ] Use AppStyles for all text/spacing/colors
- [ ] Add loading state (shimmer)
- [ ] Add error handling
- [ ] Test on mobile/tablet/desktop
- [ ] No hard-coded colors/sizes
- [ ] Consistent spacing
- [ ] Proper responsive layout

---

## 🐛 Common Issues & Solutions

### Issue: Button looks wrong
**Solution**: Check `variant` parameter
```dart
// ✅ Correct
CtaButton(text: 'Add', variant: ButtonVariant.primary)

// ❌ Wrong - Missing variant
CtaButton(text: 'Add')
```

### Issue: Spacing doesn't match
**Solution**: Use AppStyles instead of hard-coding
```dart
// ✅ Correct
SizedBox(height: AppStyles.spacing15)

// ❌ Wrong
SizedBox(height: 15)
```

### Issue: Header looks different
**Solution**: Use ProductHeader component
```dart
// ✅ Correct
ProductHeader(title: 'Title', onBackPressed: () => Navigator.pop(context))

// ❌ Wrong - Custom header
Container(child: Row(children: [Back Button, Title]))
```

### Issue: Text color inconsistent
**Solution**: Use AppStyles text styles
```dart
// ✅ Correct
Text('Text', style: AppStyles.textStyle14w500colorBlack)

// ❌ Wrong
Text('Text', style: TextStyle(color: Color(0xFF000000)))
```

---

## 📞 Need Help?

1. **Check the files**:
   - Design: `DESIGN_CONSISTENCY_GUIDE.md`
   - Implementation: `DESIGN_CONSISTENCY_IMPLEMENTATION.md`
   - Example: `lib/views/product_detail_view.dart`

2. **Component sources**:
   - `lib/widgets/product_header.dart`
   - `lib/widgets/seller_info_card.dart`
   - `lib/widgets/review_card.dart`
   - `lib/widgets/cta_button.dart`
   - `lib/widgets/filter_bottom_sheet.dart`

3. **Constants**:
   - `lib/consts/app_styles.dart`
   - `lib/consts/app_assets.dart`

---

**Happy coding! 🚀**
