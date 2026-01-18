# Quick Reference Guide - Mega Mall MVVM

## How to Use the Style System

### Adding Text with Predefined Styles
```dart
// Example 1: Using a predefined style
Text(
  'Product Title',
  style: AppStyles.textStyle16w500colorBlack,
)

// Example 2: Modifying a predefined style
Text(
  'Custom Text',
  style: AppStyles.textStyle14w400colorBlack.copyWith(
    color: AppStyles.red,
    fontSize: 16,
  ),
)
```

### Common Text Style Usage
```dart
// Headings
Text('Section Title', style: AppStyles.textStyle16w500colorBlack)

// Body text
Text('Description', style: AppStyles.textStyle14w400colorBlack)

// Small text
Text('Date', style: AppStyles.textStyle12w400colorGrey)

// Important/Highlight
Text('Price', style: AppStyles.textStyle12w700colorRed)
```

## How to Use Responsive Spacing

```dart
// Horizontal padding (consistent across screen sizes)
Padding(
  padding: EdgeInsets.symmetric(
    horizontal: AppStyles.spacing25,
  ),
  child: ...
)

// Vertical spacing between elements
Column(
  spacing: AppStyles.spacing15,
  children: [...]
)

// Custom responsive padding
final horizontalPadding = MediaQuery.of(context).size.width * 0.067;
```

## How to Create New Reusable Widgets

### Step 1: Create Widget File
```dart
// lib/widgets/my_widget.dart
import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class MyWidget extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const MyWidget({
    Key? key,
    required this.title,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppStyles.spacing15),
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.borderRadius10),
          ),
        ),
        child: Text(
          title,
          style: AppStyles.textStyle16w500colorBlack,
        ),
      ),
    );
  }
}
```

### Step 2: Use in View
```dart
// In guest_view.dart
import '../widgets/my_widget.dart';

MyWidget(
  title: 'Click Me',
  onTap: () => viewModel.onMyWidgetTap(),
)
```

## How to Add New Data to ViewModel

```dart
// In guest_viewmodel.dart
class GuestViewModel extends ChangeNotifier {
  // 1. Add data list
  final List<Map<String, dynamic>> myData = [
    {'name': 'Item 1', 'value': 100},
    {'name': 'Item 2', 'value': 200},
  ];

  // 2. Add method to modify data
  void updateMyData(String name, int value) {
    myData.add({'name': name, 'value': value});
    notifyListeners(); // Important: Update UI
  }

  // 3. Add navigation callback
  void onMyDataTap(Map<String, dynamic> item) {
    // Navigate to details
  }
}
```

## How to Use ViewModel Data in View

```dart
// In guest_view.dart - using Consumer
Consumer<GuestViewModel>(
  builder: (context, viewModel, _) {
    return ListView.builder(
      itemCount: viewModel.myData.length,
      itemBuilder: (context, index) {
        final item = viewModel.myData[index];
        return MyWidget(
          title: item['name'],
          onTap: () => viewModel.onMyDataTap(item),
        );
      },
    );
  },
)
```

## How to Make New Responsive Widget

```dart
class MyResponsiveWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Get screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Calculate responsive values
    final horizontalPadding = screenWidth * 0.067; // 6.7%
    final itemWidth = (screenWidth - horizontalPadding * 2 - 15) / 2;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Container(
        width: itemWidth,
        height: itemWidth * 1.2,
        // ... rest of widget
      ),
    );
  }
}
```

## Color Usage

```dart
// Use predefined colors from AppStyles
Container(
  color: AppStyles.primaryBlue,        // #3669C9
  padding: EdgeInsets.all(AppStyles.spacing15),
  child: Text(
    'Colored Text',
    style: TextStyle(color: AppStyles.lightGrey),
  ),
)
```

## Adding New Text Style

1. Open `lib/consts/app_styles.dart`
2. Add new style constant:
```dart
static const TextStyle textStyle18w600colorPrimary = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w600,
  color: AppStyles.primaryBlue,
  fontFamily: 'DM Sans',
);
```
3. Use anywhere in app: `style: AppStyles.textStyle18w600colorPrimary`

## Common Widget Patterns

### Product Grid
```dart
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: AppStyles.spacing15,
    mainAxisSpacing: AppStyles.spacing15,
    childAspectRatio: 0.65,
  ),
  itemCount: products.length,
  itemBuilder: (context, index) => ProductCard(
    // ... pass data
  ),
)
```

### Section with Header and Content
```dart
Column(
  children: [
    SectionHeader(
      title: 'Section Title',
      onSeeAll: viewModel.onSeeAll,
    ),
    SizedBox(height: AppStyles.spacing12),
    // Your content widget
  ],
)
```

### Horizontal Scrolling List
```dart
SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    spacing: AppStyles.spacing15,
    children: List.generate(
      items.length,
      (index) => YourWidget(item: items[index]),
    ),
  ),
)
```

## Debugging Tips

### Check ViewModel Updates
```dart
// Add print in ViewModel
void updateData() {
  print('Data updated: $myData');
  notifyListeners();
}
```

### Check Responsive Values
```dart
// Print screen dimensions
final screenWidth = MediaQuery.of(context).size.width;
print('Screen width: $screenWidth');
```

### Test on Different Devices
```bash
# Test on different screen sizes
flutter run -d chrome  # Web
flutter run -d emulator  # Android
```

## File Naming Conventions

- **Widgets**: `snake_case.dart` (e.g., `product_card.dart`)
- **Models**: `snake_case.dart` (e.g., `app_models.dart`)
- **ViewModels**: `snake_case_viewmodel.dart` (e.g., `guest_viewmodel.dart`)
- **Constants**: `snake_case.dart` (e.g., `app_styles.dart`)
- **Classes**: `PascalCase` (e.g., `ProductCard`)

## Best Practices

✅ **DO**:
- Use predefined styles from AppStyles
- Use ChangeNotifier for simple state
- Keep views clean (no business logic)
- Use responsive values from MediaQuery
- Create reusable widgets for repeated UI

❌ **DON'T**:
- Hardcode colors, sizes, or strings
- Put business logic in views
- Use magic numbers
- Ignore responsive design
- Skip error handling in ViewModel

---

**Need Help?** Check IMPLEMENTATION_SUMMARY.md or ARCHITECTURE_GUIDE.md
