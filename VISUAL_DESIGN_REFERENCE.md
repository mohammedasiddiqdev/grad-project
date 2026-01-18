# 🎨 Visual Design Reference Guide

## Component Visual Specifications

### 1. ProductHeader - 55px Height
```
┌──────────────────────────────────────────┐
│ ← Detail Product              [⤫] [♡]    │
└──────────────────────────────────────────┘
  8px  Text: 16w500 black          8px  8px
```

**Specifications**:
- Height: 55px
- Background: White
- Shadow: BoxShadow(color: 0x0C000000, blur: 3, offset: 0,1)
- Back Button: 24x24px, Icon(Icons.arrow_back_ios)
- Title: TextStyle14w500colorBlack or TextStyle16w500colorBlack
- Actions: Each 24x24px, Spaced 12px apart
- Horizontal Padding: 20px

**Colors**:
- Background: Colors.white
- Text: #0C1A30
- Icon: AppStyles.darkBlue

---

### 2. SellerInfoCard - Expandable Height
```
┌────────────────────────────────────────┐
│ 👤 │ Shop Lazada Electronics  │ Follow  │
│    │ Jakarta Pusat, 4.6 ⭐     │        │
└────────────────────────────────────────┘
```

**Specifications**:
- Padding: 15px all sides
- Border Radius: 10px
- Shadow: BoxShadow(blur: 2, offset: 0,1)
- Avatar: 56px diameter
- Avatar Left Margin: 12px
- Content Left Margin: 12px
- Follow Button: 12px x 8px padding, 10px border radius

**Colors**:
- Background: Colors.white
- Name: #0C1A30 (14w500)
- Subtitle: #838589 (12w400)
- Follow Button: #3669C9 background, white text

**Content**:
```
Avatar (56px)
├── Name (14w500 black)
├── Location (12w400 gray) - Max 1 line
├── Rating (12w500 blue with star)
└── (Optional) Follow Button
```

---

### 3. ReviewCard - Expandable Height
```
┌────────────────────────────────────────┐
│ 👤 │ Tatiana Belozzo  │ ⭐⭐⭐⭐     │
│    │ 5 Hari yang lalu │ (4 chars max) │
│                                        │
│ Lorem ipsum dolor sit amet, consectetur│
│ adipiscing elit... (max 3 lines)     │
└────────────────────────────────────────┘
```

**Specifications**:
- Padding: 15px all sides
- Border Radius: 10px
- Shadow: BoxShadow(blur: 2, offset: 0,1)
- Avatar: 40px diameter
- Avatar Margin Right: 12px
- Stars: 12px each, 2px spacing
- Review Text: 12w400 gray, max 3 lines

**Colors**:
- Background: Colors.white
- Name: #0C1A30 (12w500)
- Date: #838589 (10w400)
- Stars: Full = Colors.amber, Empty = #E0E0E0
- Text: #838589 (12w400)

**Content**:
```
┌─ Header ─────────┐
│ Avatar │ Info    │
│ 40px   │ Name    │
│        │ 5⭐Time │
├─ Review Text ───┤
│ Lorem ipsum...   │
│ (max 3 lines)    │
└──────────────────┘
```

---

### 4. CtaButton - 50px Height
```
Primary:    ┌─────────────────┐
            │ Add to Cart     │ (#3669C9)
            └─────────────────┘

Secondary:  ┌─────────────────┐
            │ Save Item       │ (#FE3A30)
            └─────────────────┘

Outlined:   ┌─────────────────┐
            │ Cancel          │ (white, blue border)
            └─────────────────┘
```

**Specifications**:
- Height: 50px
- Border Radius: 10px
- Text: 14w500
- Full width (or specified)
- Padding: 0 (uses full container)

**States**:

| State | Background | Text | Icon |
|-------|-----------|------|------|
| Normal | Variant color | White | None |
| Disabled | #E0E0E0 | Gray | None |
| Loading | Variant color | Hidden | Spinner |

**Colors**:

| Variant | Background | Text | Border |
|---------|-----------|------|--------|
| Primary | #3669C9 | White | None |
| Secondary | #FE3A30 | White | None |
| Outlined | White | #3669C9 | 1px #3669C9 |

**Width Options**:
- Full: `width: double.infinity`
- Half: `width: screenWidth * 0.5`
- Custom: `width: 200`

---

### 5. FilterBottomSheet - 40-90% Height
```
┌────────────────────────────────┐
│ Title             │ ✕           │
├────────────────────────────────┤
│                                │
│ ✓ Option 1                     │
│   Sub info                     │
│                                │
│   Option 2                     │
│   Sub info                     │
│                                │
│   Option 3                     │
│   Sub info                     │
│                                │
├────────────────────────────────┤
│ [Reset]            [Apply]     │
└────────────────────────────────┘
```

**Specifications**:
- Initial Height: 60% of screen
- Min Height: 40%
- Max Height: 90%
- Draggable: Yes
- Border Radius: 20px (top only)
- Padding: 20px

**Header**:
- Height: ~60px
- Border bottom: 1px #E0E0E0
- Title: 16w500 black
- Close Button: 24x24px Icon(Icons.close)

**Options**:
- Padding: 20px horizontal, 15px vertical
- Background: White (normal) or #F0F8FF (selected)
- Text: 14w500 black (label)
- Subtext: 12w400 gray (optional subtitle)
- Checkmark: 24px, #3669C9 (if selected)

**Footer**:
- Height: ~70px
- Border top: 1px #E0E0E0
- Padding: 20px
- Button spacing: 12px
- Reset Button: Outlined variant (optional)
- Apply Button: Primary variant (optional)

---

## Color Palette

### Primary Colors
```
Primary Blue:  #3669C9  (Used for primary actions, highlights)
Secondary Red: #FE3A30  (Used for alternative actions, alerts)
Dark Blue:     #0C1A30  (Used for text, icons)
Light Gray:    #FAFAFA  (Used for backgrounds)
```

### Text Colors
```
Black:       #0C1A30  (Main text)
Gray:        #838589  (Secondary text)
Light Gray:  #ABABAB  (Disabled, placeholder)
```

### Additional Colors
```
Green:       #0ACF83  (Success states)
Light Blue:  #E4F3EA  (Background highlight)
Light Purple:#F1EDFC  (Background highlight)
```

---

## Typography System

### Text Styles

| Style | Size | Weight | Color | Usage |
|-------|------|--------|-------|-------|
| textStyle20w700 | 20px | 700 | #0C1A30 | Page titles |
| textStyle20w500 | 20px | 500 | #0C1A30 | Large headings |
| textStyle16w500 | 16px | 500 | #0C1A30 | Section headers |
| textStyle14w500 | 14px | 500 | #0C1A30 | Body text bold |
| textStyle14w400 | 14px | 400 | #0C1A30 | Body text regular |
| textStyle12w500 | 12px | 500 | #3669C9 | Links, labels |
| textStyle12w400 | 12px | 400 | #838589 | Small text, subtitle |
| textStyle10w400 | 10px | 400 | #0C1A30 | Extra small text |

### Font
- **Family**: Google Fonts - DM Sans
- **Fallback**: sans-serif

---

## Spacing System

### Standardized Spacing Values
```
spacing4:   4px   (Tiny gaps)
spacing8:   8px   (Small gaps)
spacing10:  10px  (Regular small)
spacing12:  12px  (Regular medium)
spacing15:  15px  (Component padding)
spacing20:  20px  (Section padding)
spacing24:  24px  (Large padding)
spacing25:  25px  (Very large)
```

### Horizontal Padding
- **Page Padding**: 6.7% of screen width (or 20px minimum)
- **Card Padding**: 15px all sides
- **Section Padding**: 20px all sides

### Vertical Spacing
- **Between Sections**: 20px
- **Between Items**: 15px
- **Between Rows**: 12px
- **Component Gap**: 8-12px

---

## Border Radius

```
borderRadius6:  6px   (Small buttons, chips)
borderRadius10: 10px  (Standard: cards, buttons, inputs)
borderRadius15: 15px  (Large: containers)
borderRadius20: 20px  (Very large: modals, sheets)
```

---

## Shadow System

### Standard Shadow
```dart
BoxShadow(
  color: Color(0x0C000000),  // 12% black
  blurRadius: 2-3,           // Light blur
  offset: Offset(0, 1),      // Slight drop
)
```

### Shadow Intensity
- **Light**: blur 2, offset (0, 1) - Cards, small elements
- **Medium**: blur 3, offset (0, 1) - Headers, sections
- **Heavy**: blur 4, offset (0, -1) - Bottom sheets

---

## Responsive Breakpoints

```
Mobile:    < 600px   (360px typical)
Tablet:    600-900px (720px typical)
Desktop:   > 900px   (1200px typical)
```

### Responsive Sizing
- **Card Width**: 40% of screen width
- **Grid Columns**: 2 (mobile), 3 (tablet), 4 (desktop)
- **Max Width**: 1200px (desktop)
- **Padding**: 6.7% of width

---

## Interactive States

### Button States
```
Normal   ├─ Background: Color
         ├─ Text: White
         └─ Cursor: Pointer

Hover    ├─ Background: Darker shade (optional)
         └─ Elevation: +2

Pressed  ├─ Background: Darker shade
         ├─ Scale: 0.98
         └─ Duration: 100ms

Disabled ├─ Background: #E0E0E0
         ├─ Text: #ABABAB
         └─ Cursor: Not-allowed

Loading  ├─ Background: Same
         ├─ Text: Hidden
         └─ Icon: Spinner (2px stroke)
```

### Input States
```
Empty    ├─ Border: #E0E0E0
         ├─ Text: Placeholder gray
         └─ Background: White

Focused  ├─ Border: #3669C9 (2px)
         ├─ Shadow: Subtle blur
         └─ Background: White

Filled   ├─ Border: #ABABAB (1px)
         ├─ Text: #0C1A30
         └─ Background: White

Error    ├─ Border: #FE3A30 (1px)
         ├─ Text: #FE3A30
         └─ Background: #FFF5F5
```

---

## Animation Timings

```
Fast:        100ms   (Button click, toggle)
Medium:      200ms   (Page transition, fade)
Slow:        300ms   (Modal open, sheet slide)
Very Slow:   500ms   (Shimmer loop, special)
```

### Easing Curves
```
Linear:      Direct, no acceleration
EaseIn:      Slow start, fast end
EaseOut:     Fast start, slow end
EaseInOut:   Slow-fast-slow
Custom:      Cubic bezier for custom feel
```

---

## Accessibility Guidelines

### Color Contrast
```
Text on Background:    4.5:1 minimum
Text on Button:        7:1 recommended
Icons:                 3:1 minimum
```

### Touch Targets
```
Minimum Size:  48x48dp (mobile)
Spacing:       8dp minimum between targets
```

### Text
```
Minimum Size:  12sp (body)
Line Height:   1.4-1.6x font size
Letter Spacing: Normal
```

---

## Design Checklist

Before submitting any page:

### Visual ✅
- [ ] Colors match palette
- [ ] Spacing uses AppStyles constants
- [ ] Border radius uses defined values
- [ ] Typography follows text styles
- [ ] Icons are properly sized (24px standard)
- [ ] Shadows are consistent

### Components ✅
- [ ] Using ProductHeader for headers
- [ ] Using SellerInfoCard for seller info
- [ ] Using ReviewCard for reviews
- [ ] Using CtaButton for actions
- [ ] Using FilterBottomSheet for modals

### Responsive ✅
- [ ] Works on 360px screen
- [ ] Works on 600px screen
- [ ] Works on 1200px screen
- [ ] Text wraps properly
- [ ] Images scale correctly
- [ ] Layout adapts smoothly

### Content ✅
- [ ] No hard-coded colors
- [ ] No hard-coded sizes
- [ ] No hard-coded spacing
- [ ] Using AppStyles constants
- [ ] Using AppAssets references

### Interaction ✅
- [ ] All buttons functional
- [ ] Loading states shown
- [ ] Error states handled
- [ ] Navigation works
- [ ] Modals open/close smoothly
- [ ] Touch areas sufficient

---

## Common Component Combinations

### Product Card Layout
```
┌─────────────┐
│             │
│   Image     │ 250px height
│             │
├─────────────┤
│ Title       │ 14w500
├─────────────┤
│ Price       │ 14w500 red
├─────────────┤
│ ⭐ Rating   │ 12w400 + stars
└─────────────┘
```

### Product Detail Section
```
┌────────────────────┐
│ Section Title      │ 14w500
├────────────────────┤
│ ┌──────────────┐   │
│ │ Content Box  │   │ 10px border radius
│ │              │   │
│ └──────────────┘   │
└────────────────────┘
```

### Bottom Action Bar
```
┌─────────────────────────────┐
│ [Outlined Button] [Primary] │
│  ↑ Each 50% width minus gap │
└─────────────────────────────┘
```

---

**Reference Created**: January 18, 2026  
**For Use With**: All new pages, components, and designs  
**Status**: Complete and Ready to Use
