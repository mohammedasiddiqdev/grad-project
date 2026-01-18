# Design Consistency Guide - Mega Mall

## Overview
This guide ensures consistent design and user experience across all pages (Product Detail, Seller Info, Checkout, etc.)

---

## 1. Header & Navigation

### All Detail Pages Header
Use `ProductHeader` widget for all detail pages:
- Product Detail
- Seller Info  
- Order Details

```dart
ProductHeader(
  title: 'Detail Product',
  onBackPressed: () => Navigator.pop(context),
  actions: [
    Image.asset(AppAssets.shareIcon, width: 24, height: 24),
    Image.asset(AppAssets.wishlistIcon, width: 24, height: 24),
  ],
)
```

### Features
- Consistent 55px height with shadow
- Back button on left (if applicable)
- Title in center
- Action buttons on right (share, wishlist, menu, etc.)

---

## 2. Seller Information Card

### Implementation
Use `SellerInfoCard` widget consistently:

```dart
SellerInfoCard(
  sellerName: 'Shop Lazada Electronics',
  sellerImage: AppAssets.shopImage,
  rating: '4.6',
  location: 'Jakarta Pusat',
  showFollowButton: true,
  onTap: () => navigateToSellerInfo(),
)
```

### Locations
- **Product Detail Page**: Below product image/basic info
- **Seller Info Page**: Header section
- **Search Results**: Each product listing

### Styling
- White background with shadow
- Avatar (56px diameter)
- Seller name (14w500 black)
- Location & rating (12w400 gray)
- Follow button (optional, primary blue)

---

## 3. Product Reviews

### Review Card Component
Use `ReviewCard` for displaying reviews:

```dart
ReviewCard(
  reviewerName: 'Tatiana Belozzo',
  reviewerImage: AppAssets.reviewerImage,
  rating: 4.6,
  reviewText: 'Lorem ipsum dolor sit amet...',
  timeAgo: '5 Hari yang lalu',
)
```

### Structure
- Reviewer avatar (40px)
- Name (12w500 blue)
- Star rating (5 stars, 12px)
- Time ago (10w400 gray)
- Review text (12w400 gray, max 3 lines)
- White background with subtle shadow

---

## 4. Call-to-Action Buttons

### Button Variants

#### Primary (Main Action)
```dart
CtaButton(
  text: 'Add to Cart',
  onPressed: () {},
  variant: ButtonVariant.primary,
)
```
- Background: Primary Blue (#3669C9)
- Text: White (14w500)

#### Secondary (Alternative)
```dart
CtaButton(
  text: 'Add to Wishlist',
  onPressed: () {},
  variant: ButtonVariant.secondary,
)
```
- Background: Red (#FE3A30)
- Text: White (14w500)

#### Outlined (Low Priority)
```dart
CtaButton(
  text: 'Cancel',
  onPressed: () {},
  variant: ButtonVariant.outlined,
)
```
- Background: White
- Border: Primary Blue (1px)
- Text: Primary Blue (14w500)

### Sizing
- Width: Full container width (unless otherwise specified)
- Height: 50px
- Border Radius: 10px
- Disabled state: Gray background

---

## 5. Filter & Sorting Modals

### Shipping Options Modal (Checkout Page)

```dart
FilterBottomSheet.show(
  context,
  title: 'Pengiriman Pengiriman',
  options: [
    FilterOption(
      value: 'jst',
      label: 'J&T',
      subtitle: 'Rp. 25.000',
    ),
    FilterOption(
      value: 'jne',
      label: 'JNE',
      subtitle: 'Rp. 30.000',
    ),
  ],
  onSelected: (value) => setState(() => selectedShipping = value),
  onApply: () => Navigator.pop(context),
)
```

### Features
- Draggable sheet (40-90% of screen)
- Rounded top corners (20px)
- Options with checkmark indication
- Apply & Reset buttons
- Smooth transitions

---

## 6. Product Information Sections

### Standard Section Layout
```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    // Title
    Text(
      'Description Product',
      style: AppStyles.textStyle14w500colorBlack,
    ),
    SizedBox(height: AppStyles.spacing12),
    // Content
    Container(
      padding: EdgeInsets.all(AppStyles.spacing15),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
        ),
      ),
      child: Text(
        content,
        style: AppStyles.textStyle14w400colorBlack,
      ),
    ),
  ],
)
```

### Sections to Include
1. **Product Info** - Name, price, rating
2. **Seller** - SellerInfoCard
3. **Description** - Product details
4. **Reviews** - ReviewCard list
5. **Related Products** - ProductCard grid
6. **CTAs** - Add to cart, wishlist buttons

---

## 7. Color System

### Primary Colors
- **Primary Blue**: #3669C9 (Main actions, highlights)
- **Secondary Red**: #FE3A30 (Alternative actions, alerts)
- **Dark Blue**: #184DAD (Text, borders)
- **Light Gray**: #F5F5F5 (Backgrounds)

### Text Colors
- **Black**: #0C1A30 (Main text)
- **Gray**: #838589 (Secondary text)
- **Light Gray**: #ABABAB (Disabled states)

### Spacing (in dp)
```
spacing4 = 4
spacing8 = 8
spacing10 = 10
spacing12 = 12
spacing15 = 15
spacing20 = 20
```

---

## 8. Typography

### Heading (20px)
- **Style**: 20w700 or 20w500
- **Color**: Black
- **Usage**: Page titles

### Body (14px)
- **Style**: 14w500 (emphasis) or 14w400 (regular)
- **Color**: Black or Gray
- **Usage**: Main content, labels

### Small (12px)
- **Style**: 12w500 or 12w400
- **Color**: Blue, Black, or Gray
- **Usage**: Subtitles, secondary info

### Extra Small (10px)
- **Style**: 10w400
- **Color**: Gray
- **Usage**: Metadata, timestamps

---

## 9. Border & Shadows

### Cards & Containers
- **Border Radius**: 10px (standard), 6px (small buttons)
- **Shadow**: `BoxShadow(color: 0x0C000000, blurRadius: 2-3, offset: Offset(0, 1))`

### Input Fields
- **Border Radius**: 10px
- **Border Color**: Light Gray (inactive), Primary Blue (focused)
- **Shadow**: Subtle shadow on focus

---

## 10. Page Templates

### Product Detail Page Structure
```
1. ProductHeader (with back, share, wishlist)
2. Product Image Carousel
3. Product Info (name, price, rating)
4. SellerInfoCard
5. Description Section
6. Reviews Section (list of ReviewCard)
7. Related Products (ProductCard grid)
8. Fixed Bottom: CTA Buttons (Add to Cart, Add to Wishlist)
```

### Seller Info Page Structure
```
1. ProductHeader (with back)
2. Seller Profile Banner
3. SellerInfoCard (larger, with follow)
4. Stats Section (products, followers, rating)
5. FilterBottomSheet (sorting, filtering)
6. Product Grid (2 columns, ProductCard)
7. Load More or Pagination
```

### Checkout/Shipping Page Structure
```
1. ProductHeader ('Order Summary')
2. Order Items List
3. Seller Section
4. Subtotal Details
5. FilterBottomSheet (shipping options)
6. Promo Code Input
7. Final Total
8. Fixed Bottom: CTA Buttons (Continue, Place Order)
```

---

## 11. Responsive Design

### Screen Width Breakpoints
- **Mobile**: < 600px
- **Tablet**: 600px - 900px
- **Desktop**: > 900px

### Padding & Margins
- **Horizontal Padding**: 6.7% of screen width (or 20px minimum)
- **Vertical Spacing**: Use AppStyles.spacing values
- **Card Spacing**: 15px (horizontal), 20px (vertical)

### Grid Layouts
- **Products**: 2 columns on mobile, 3-4 on tablet/desktop
- **Cards**: Adjust width proportionally

---

## 12. State Management

### Loading States
Use shimmer loaders during data fetch:

```dart
isLoading
    ? ProductCardSkeleton()
    : ProductCard(...)
```

### Error States
Display error message with retry button:

```dart
Center(
  child: Column(
    children: [
      Text('Failed to load', style: textStyle14w400colorBlack),
      SizedBox(height: spacing12),
      CtaButton(
        text: 'Retry',
        onPressed: () => loadData(),
      ),
    ],
  ),
)
```

---

## 13. Interaction Patterns

### Navigation
- Back button: Always on top-left of detail pages
- Swipe back: Native Android/iOS support
- Breadcrumbs: Optional on web/tablet

### Bottom Sheets
- Swipe to dismiss: Enabled
- Tap outside to dismiss: Enabled (for filters)
- Apply button: Required for changes
- Reset button: Optional, clears selections

### Animations
- Page transitions: Fade/Slide (200ms)
- Button interactions: Scale (100ms)
- Shimmer loading: Continuous (1000ms cycle)

---

## 14. Accessibility

### Text Contrast
- Minimum ratio: 4.5:1 for body text
- High contrast for interactive elements

### Touch Targets
- Minimum size: 48x48dp
- Spacing: 8dp between targets

### Semantic HTML/Widgets
- Proper labeling for all interactive elements
- Meaningful alt text for images
- Logical tab order

---

## 15. Common Mistakes to Avoid

❌ **Don't:**
- Use different headers for different pages
- Mix button styles within the same page
- Inconsistent spacing/padding
- Hard-coded colors (not using AppStyles)
- Missing error states
- Unclear CTAs

✅ **Do:**
- Reuse components (ProductHeader, SellerInfoCard, CtaButton)
- Follow AppStyles for all styling
- Use consistent spacing system
- Provide clear loading/error states
- Test on multiple screen sizes
- Use semantic colors

---

## 16. Component Reference

### Widgets to Use
```dart
// Headers
ProductHeader

// Cards
SellerInfoCard
ReviewCard
ProductCard
NewsArticleCard

// Buttons
CtaButton

// Modals
FilterBottomSheet

// Loading
ShimmerWidget
ProductCardSkeleton

// Input
TextInputField
SearchInputField
```

### Constants to Use
```dart
AppStyles.textStyle*
AppStyles.spacing*
AppStyles.borderRadius*
AppStyles.primaryBlue
AppStyles.darkBlue
AppAssets.*
```

---

## 17. Testing Checklist

- [ ] All headers are consistent
- [ ] All buttons use correct variant and styling
- [ ] Seller cards display properly
- [ ] Review cards are formatted correctly
- [ ] Filter modals work smoothly
- [ ] Responsive on 360px, 600px, and 1200px widths
- [ ] All text uses correct text styles
- [ ] Spacing is consistent (using AppStyles)
- [ ] Error states are displayed
- [ ] Loading states use shimmer
- [ ] No hard-coded colors or sizes
- [ ] All CTAs are functional

---

## 18. Update Process

When adding new pages:

1. **Use existing components** - ProductHeader, SellerInfoCard, CtaButton, etc.
2. **Follow structure** - Header → Content → CTAs
3. **Use AppStyles** - All text, colors, spacing
4. **Implement loading state** - Shimmer while loading
5. **Add error handling** - Show error message with retry
6. **Test responsiveness** - Multiple screen sizes
7. **Document patterns** - Add to this guide if new pattern

---

**Last Updated**: January 18, 2026  
**Version**: 1.0
