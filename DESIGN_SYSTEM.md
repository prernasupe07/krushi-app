# KrushiConnect+ - Design System & UI Component Guide

## 🎨 Color Palette

### Primary Colors
```
Primary Green     #2D6A4F   RGB(45, 106, 79)    - Main brand color
Light Green       #52B788   RGB(82, 183, 136)   - Secondary accent
Accent Green      #74C69D   RGB(116, 198, 157)  - Tertiary color
```

### Supporting Colors
```
Light Brown       #D4A574   RGB(212, 165, 116)  - Agricultural touch
Success Green     #27AE60   RGB(39, 174, 96)    - Positive actions
Warning Orange    #E67E22   RGB(230, 126, 34)   - Warnings/alerts
```

### Neutral Colors
```
Background        #FAFAF7   RGB(250, 250, 247)  - App background
Card White        #FFFFFF   RGB(255, 255, 255)  - Card backgrounds
Text Dark         #2D3436   RGB(45, 52, 54)     - Primary text
Text Light        #636E72   RGB(99, 110, 114)   - Secondary text
Border Color      #E8E8E8   RGB(232, 232, 232)  - Borders
```

## 📐 Typography

### Font Family
- **Primary Font**: Roboto (Material Design default in Flutter)
- **Font Weights**: Regular (400), Medium (500), Semi-Bold (600), Bold (700)

### Type Scales
```
Display Large     32px | Bold      - Major headings
Display Medium    28px | Bold      - Section titles
Headline Small    20px | Semi-Bold - Subsection titles
Title Large       18px | Semi-Bold - Card titles
Title Medium      16px | Medium    - Dialog titles
Body Large        16px | Regular   - Main content
Body Medium       14px | Regular   - Secondary content
Body Small        12px | Regular   - Captions/hints
```

## 🧩 Core Components

### 1. Text Fields (InputDecoration)
```dart
TextField(
  decoration: InputDecoration(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: borderColor),
    ),
    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  ),
)
```
- **Border Radius**: 12px rounded corners
- **Padding**: 16px horizontal, 14px vertical
- **Border Color**: #E8E8E8 (default), changes to #2D6A4F on focus
- **Background**: White with subtle shadow

### 2. Elevated Buttons
```dart
ElevatedButton(
  onPressed: () {},
  child: Text('Button Text'),
)
```
- **Background Color**: #2D6A4F (Primary Green)
- **Text Color**: White
- **Padding**: 32px horizontal, 14px vertical
- **Border Radius**: 12px
- **Elevation**: 4px shadow
- **Height**: 56px (for full-width buttons)

### 3. Outlined Buttons
- **Border Color**: #2D6A4F with 2px width
- **Text Color**: #2D6A4F
- **Border Radius**: 12px
- **Padding**: 24px horizontal, 12px vertical

### 4. Cards
```dart
Card(
  elevation: 2,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  child: // Content
)
```
- **Border Radius**: 16px rounded corners
- **Elevation**: 2px (default), 8px (on hover)
- **Background**: White (#FFFFFF)
- **Margin**: 16px padding inside cards

### 5. Filter Chips
- **Selected Color**: #2D6A4F
- **Unselected Text Color**: #2D3436
- **Selected Text Color**: White
- **Border Radius**: 12px

### 6. Status Badges
```dart
Container(
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  decoration: BoxDecoration(
    color: Colors.withOpacity(0.2),
    borderRadius: BorderRadius.circular(20),
  ),
  child: Text('Status'),
)
```
- **Border Radius**: 20px (pill shape)
- **Padding**: 12px horizontal, 6px vertical
- **Opacity**: 20% background color

## 🎭 Screen Layouts

### Login Screen
- **Header Section**: 100x100px green circle with agriculture icon
- **Title**: 28px bold, Primary Green color
- **Subtitle**: 14px, Text Light color
- **Input Fields**: Full-width with 16px padding
- **Buttons**: Full-width, 56px height
- **Spacing**: 16px between elements

### Dashboard Screens
- **App Bar**: Primary Green background, white text, centered title
- **Tab Navigation**: At bottom with icons + labels
- **Content Area**: 16px horizontal padding, scrollable
- **Cards**: 16px margin below each card

### Card Components

#### Job Card
```
┌─────────────────────────────────────┐
│ Job Title          │  [Badge]        │
│ Location icon + text                │
│ Wage icon + ₹ amount (Green)        │
│ Description (ellipsis)              │
│ Posted time    │    [Status Badge]   │
└─────────────────────────────────────┘
```
- **Icon Spacing**: 8px between icon and text
- **Padding**: 16px all sides
- **Border Radius**: 16px

#### Equipment Card (Grid Item)
```
┌──────────────────┐
│                  │
│   [Icon Area]    │  120px height
│                  │
├──────────────────┤
│ Name             │
│ Type             │
│ ₹Price/day       │
│ [Availability]   │  Expanded
│                  │
├──────────────────┤
│  [Request Button]│  48px height
└──────────────────┘
```
- **Grid**: 2 columns, 12px spacing
- **Aspect Ratio**: 0.8:1

#### Rental Request Card
```
┌─────────────────────────────────────┐
│ Equipment Name     [Pending Badge]   │
│ by Renter Name                      │
│ Phone: +91...                       │
│ Dates: DD/MM - DD/MM                │
│ [Reject Button]  [Accept Button]    │
└─────────────────────────────────────┘
```

## 🔄 Animations

### Elevation Animation (Card Hover)
- **Duration**: 300ms
- **Start Elevation**: 2px
- **End Elevation**: 8px
- **Curve**: easeInOut

### Gradient Button Animation
- **Type**: Static gradient (can add animation)
- **Gradient Colors**: #2D6A4F to #52B788
- **Animation on Tap**: Ripple effect (Material default)

### Transitions
- **Screen Transitions**: Automatic with Navigator
- **Duration**: Material default (300ms)

## 📱 Responsive Design

### Breakpoints
- **Mobile**: Default (320px - 600px)
- **Tablet**: Wide screens (600px+)
- **Desktop**: Large screens (1200px+)

### Responsive Elements
- **Buttons**: Full-width on mobile, constrained on tablet
- **Grid**: 2 columns on mobile, 3-4 on tablet
- **Padding**: Consistent 16px on mobile, can increase on larger screens
- **Font Sizes**: Fixed (not responsive) but readable on all devices

## ✨ Special UI Elements

### Voice Input Button
```dart
Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [#2D6A4F, #52B788],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(16),
    boxShadow: [BoxShadow(
      color: #2D6A4F.withOpacity(0.3),
      blurRadius: 12,
      offset: Offset(0, 4),
    )],
  ),
)
```
- **Gradient**: Primary to Light Green
- **Shadow**: Green-tinted shadow for depth
- **Border Radius**: 16px
- **Highlight**: Prominent, eye-catching design

### Date Picker Dialog
- **Material Design**: Uses Flutter's showDatePicker
- **First Date**: Today
- **Last Date**: 365 days from today
- **Header Color**: Primary Green

### Welcome Section
```dart
Container(
  padding: EdgeInsets.all(16),
  color: #2D6A4F.withOpacity(0.05),
  // Content
)
```
- **Background**: 5% opacity of Primary Green
- **Creates subtle visual distinction**

## 🎯 Touch Targets

### Minimum Sizes
- **Buttons**: 48x48px minimum
- **Icon Buttons**: 48x48px
- **Tap Areas**: 16px padding on all sides
- **Card Height**: 100px minimum (for scrollability)

## 📏 Spacing System

### Standard Spacing Values
```
4px   - Micro spacing
8px   - Small spacing (icon-text gaps)
12px  - Medium spacing (chip padding)
16px  - Standard spacing (content padding)
24px  - Large spacing (section breaks)
32px  - Extra large spacing (major sections)
```

## 🔍 Icon Usage

### Common Icons (Material Icons)
- **Job-related**: work, assignment, title, location_on, currency_rupee
- **Equipment**: agriculture, construction, settings, info
- **Navigation**: add_circle, person, eco, phone, mic
- **Status**: check_circle, cancel, pending_actions
- **Features**: visibility, calendar_today, language

## 🎪 Dialog & Modal Design

### Standard Dialog
```dart
Dialog(
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  child: Padding(
    padding: EdgeInsets.all(24),
    // Content
  ),
)
```
- **Border Radius**: 16px
- **Padding**: 24px all sides
- **Width**: Material default (80% of screen width)

## 🌟 Visual Hierarchy

1. **Primary Actions**: Large elevated buttons, Primary Green
2. **Secondary Actions**: Outlined buttons, text buttons
3. **Information**: Cards with badges and status indicators
4. **Context**: Headers, descriptions, helper text
5. **Hints**: Small gray text (#636E72)

## 💡 Design Principles Applied

1. **Consistency**: Same components used across all screens
2. **Contrast**: Dark text on light backgrounds, light text on dark backgrounds
3. **Proximity**: Related information grouped together
4. **Alignment**: All elements aligned to 8px grid
5. **White Space**: Generous padding and margins
6. **Color Psychology**: Green for agriculture, nature
7. **Accessibility**: High contrast ratios, large touch targets

---

This design system ensures a cohesive, professional, and user-friendly experience across all screens of the KrushiConnect+ application.
