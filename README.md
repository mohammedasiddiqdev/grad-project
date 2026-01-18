# 🛍️ Mega Mall - Flutter E-Commerce App

A fully responsive, MVVM-architected Flutter e-commerce application with reusable components and professional design patterns.

## 📋 Project Overview

**Mega Mall** is built with enterprise-level architecture focusing on:
- ✅ Clean MVVM Architecture
- ✅ 100% Responsive Design
- ✅ Reusable UI Components
- ✅ Consistent Styling System
- ✅ State Management with Provider
- ✅ Scalable Code Structure

## 🏗️ Architecture

### MVVM Pattern

The project follows **Model-View-ViewModel** pattern for clean separation of concerns:

```
┌─────────────────────────────────────┐
│      Views (UI Layer)               │
│  - GuestView (Main Screen)         │
│  - No business logic               │
└──────────────┬──────────────────────┘
               │ Provider/Consumer
┌──────────────▼──────────────────────┐
│    ViewModels (Business Logic)      │
│  - GuestViewModel                  │
│  - Data management                 │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│      Models & Services             │
│  - Data classes                    │
│  - API integration (ready)         │
└─────────────────────────────────────┘
```

## 🚀 Getting Started

### Prerequisites

- Flutter 3.0+
- Dart 3.0+

### Installation

1. **Get Dependencies**
   ```bash
   flutter pub get
   ```

2. **Run App**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```
lib/
├── consts/app_styles.dart           # Design system (20+ text styles)
├── models/app_models.dart           # Data models
├── viewmodels/guest_viewmodel.dart  # Business logic
├── views/guest_view.dart            # Main responsive UI
├── widgets/                         # 6 reusable components
│   ├── product_card.dart
│   ├── news_article_card.dart
│   ├── section_header.dart
│   ├── category_card.dart
│   ├── banner_card.dart
│   └── promo_banner_card.dart
├── utils/responsive_helper.dart     # Responsive utilities
├── services/                        # Ready for APIs
├── main.dart                        # Entry point
└── pubspec.yaml
```

## 📖 Documentation

- **[IMPLEMENTATION_SUMMARY.md](IMPLEMENTATION_SUMMARY.md)** - What was implemented
- **[ARCHITECTURE_GUIDE.md](ARCHITECTURE_GUIDE.md)** - Detailed architecture explanation  
- **[QUICK_REFERENCE.md](QUICK_REFERENCE.md)** - Quick usage guide with examples

## 🎨 Design System

### Text Styles
All styles follow: `textStyle{size}w{weight}color{Color}`

```dart
Text('Title', style: AppStyles.textStyle16w500colorBlack)
```

### Colors
- Primary Blue: `#3669C9`
- Dark Blue: `#0C1A30`
- Light Grey: `#FAFAFA`
- Red: `#FE3A30`
- Green: `#0ACF83`

### Spacing
Predefined: `spacing4`, `spacing8`, `spacing10`, `spacing12`, `spacing15`, `spacing16`, `spacing20`, `spacing24`, `spacing25`

## 📱 Responsive Design

✅ Adapts to all screen sizes  
✅ Uses MediaQuery for dynamic sizing  
✅ Proportional spacing (6.7% horizontal padding)  
✅ Flexible grid layouts  
✅ Works mobile, tablet, desktop  

## 🧩 Reusable Components

- **ProductCard** - Display products with rating
- **NewsArticleCard** - News items with thumbnail
- **SectionHeader** - Title with "See All" button
- **CategoryCard** - Category selector
- **BannerCard** - Promotional banners
- **PromoBannerCard** - Promo with image overlay

## 🔄 State Management

Using **Provider** (`^6.0.0`) for ViewModel pattern:

```dart
Consumer<GuestViewModel>(
  builder: (context, viewModel, _) {
    return ListView.builder(
      itemCount: viewModel.products.length,
      itemBuilder: (context, index) => ProductCard(...),
    );
  },
)
```

## ✨ Features

✅ MVVM architecture with clean separation  
✅ 100% responsive design  
✅ Reusable widget components  
✅ Consistent styling system  
✅ Provider state management  
✅ Professional code structure  
✅ 100% design compliance  
✅ Scalable architecture  

## 🎯 Implementation Checklist

- ✅ Project structure organized by MVVM
- ✅ Comprehensive text styles (20+ styles)
- ✅ 6 reusable widget components
- ✅ Responsive design on all screens
- ✅ ViewModel with business logic
- ✅ Clean, readable code
- ✅ Documentation provided
- ✅ Ready for API integration

## 🔮 Ready For

- **APIs Integration**: Services folder ready
- **Database**: Local storage support
- **Authentication**: Login/Register flows
- **Navigation**: Route setup
- **Additional Screens**: Same MVVM pattern

## 📊 Stats

- **Total Code**: 1500+ lines
- **Widgets**: 6 reusable components
- **Text Styles**: 20+ predefined
- **Responsive**: ✅ All screen sizes
- **Architecture**: Full MVVM pattern

## 📝 Naming Conventions

- **Widgets**: `snake_case.dart`
- **Classes**: `PascalCase`
- **Variables**: `camelCase`
- **Styles**: `textStyle{size}w{weight}color{Color}`

---

**Status**: ✅ Ready for Development  
**Last Updated**: January 2026  
**Architecture Version**: MVVM v1.0  
**Design Compliance**: 100%  

**For detailed information, see documentation files:**
- IMPLEMENTATION_SUMMARY.md
- ARCHITECTURE_GUIDE.md
- QUICK_REFERENCE.md
