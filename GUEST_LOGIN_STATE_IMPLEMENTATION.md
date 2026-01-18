# Guest/Login State Implementation

## Overview
This document explains the implementation of the guest mode and login state handling with shimmer loading in the guest view.

## Changes Made

### 1. Guest View (`lib/views/guest_view.dart`)

#### Added Imports
- Added `shimmer_widget.dart` import to support loading animations

#### Conditional Content Display
The view now conditionally renders content based on the user's authentication state:

**Guest Mode (before login):**
- ✅ Shows: Header, Search Bar, Categories, Product Sections (Featured, Best Sellers, New Arrivals, Top Rated, Special Offers)
- ❌ Hides: Promotional Banners, Special Banners, Best Banners, Latest News Section

**Logged-in Mode (after login):**
- ✅ Shows: All content including promotional banners, special banners, and news section
- 🔄 Displays shimmer loading while data is being fetched

#### Shimmer Loading Implementation
Added shimmer loading states for all dynamic content:

1. **`_buildBannerShimmer()`** - Shows shimmer for promotional/special/best banners
   - Displays 3 banner skeletons
   - Matches the actual banner dimensions (85% width, 160px height)

2. **`_buildCategoriesShimmer()`** - Shows shimmer for category icons
   - Displays 5 category skeleton items
   - Uses `CategorySkeleton` widget

3. **`_buildProductsShimmer()`** - Shows shimmer for product grids
   - Displays 4 product card skeletons
   - Matches actual product card width (40% of screen)

4. **`_buildNewsShimmer()`** - Shows shimmer for news articles
   - Displays 3 news article skeletons
   - Uses `NewsArticleSkeleton` widget

#### Loading Logic
```dart
viewModel.isDataLoading
    ? _buildProductsShimmer(context)
    : _buildProductsGrid(context, viewModel.featuredProducts)
```

Each section checks `viewModel.isDataLoading` and displays shimmer while loading, then shows actual content when ready.

#### Bottom Navigation Updates
- Bottom nav now receives `viewModel` as parameter
- "LOGIN" button navigates to `LoginView` when in guest mode
- Button label changes from "LOGIN" to "PROFILE" after login
- Uses `Builder` widget to access context for navigation

### 2. View Model State (`lib/viewmodels/guest_viewmodel.dart`)

The view model already has:
- `isGuest` - Boolean indicating guest mode
- `isLoggedIn` - Boolean indicating logged-in state
- `isDataLoading` - Boolean indicating data loading state
- `login()` method that:
  - Sets loading to true
  - Updates auth state
  - Simulates data fetch with 1.5 second delay
  - Sets loading to false when complete

## User Flow

### Before Login (Guest Mode)
1. User opens app → sees basic content without promotional elements
2. Shimmer appears briefly while initial data loads
3. Product sections display with actual data
4. Bottom nav shows "LOGIN" button

### After Login
1. User taps "LOGIN" button → navigates to login screen
2. User enters credentials and submits
3. `viewModel.login()` is called:
   - `isDataLoading` set to true
   - Shimmer appears in all sections
4. After 1.5 seconds:
   - `isDataLoading` set to false
   - All content (including banners and news) becomes visible
   - Bottom nav changes to show "PROFILE"

## Benefits

1. **Better UX** - Users see shimmer loading instead of blank content
2. **Clear State Management** - Guest vs logged-in states are clearly separated
3. **Conditional Rendering** - Premium content (banners, news) only shown to logged-in users
4. **Smooth Transitions** - Loading states provide visual feedback during data fetch
5. **Reusable Components** - Shimmer widgets can be reused across the app

## Testing Recommendations

1. Test guest mode display (no promotional content)
2. Test login flow and shimmer appearance
3. Verify all content appears after login
4. Check bottom nav label changes
5. Test navigation to login screen from bottom nav
6. Verify data loading simulation timing

## Future Enhancements

1. Connect to real API endpoints
2. Add error handling for failed data loads
3. Implement pull-to-refresh functionality
4. Add cached data for offline mode
5. Persist login state across app restarts
