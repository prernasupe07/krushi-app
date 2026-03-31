# KrushiConnect+ - Modern Flutter Agricultural App

## 🌾 Project Overview

KrushiConnect+ is a modern, clean, and interactive mobile app designed to connect farmers, workers, and equipment owners. The app is built with Flutter and features a user-friendly interface suitable for rural users with low technical knowledge.

## 📱 Key Features

### 1. **Login Screen**
- **Role Selection**: Users can select their role (Farmer, Worker, or Equipment Owner)
- **Clean Design**: Large buttons and clear typography for easy interaction
- **Validation**: Input validation for phone number and password fields
- **User-Friendly**: Dropdown menu with icons for each role

### 2. **Farmer Dashboard**
- **Post Jobs**: Create and manage job postings with:
  - Job type selection (Plowing, Sowing, Harvesting, Maintenance)
  - Location and wage input
  - Detailed job description
  - **Voice Input Feature**: Highlighted microphone button for hands-free input
- **Job Management**: View all posted jobs with status tracking
- **Equipment Access**: Browse and rent equipment directly from the farmer dashboard

### 3. **Worker Dashboard**
- **Browse Jobs**: View all available jobs with filters
- **Filter System**: Filter by job type for easy job discovery
- **Apply Functionality**: One-click application to jobs
- **Job Cards**: Rich cards showing job details (location, wage, job type, farmer name)
- **Equipment Access**: Browse equipment for rental needs
- **Status Indicators**: Visual indicators showing application status

### 4. **Equipment Rental Screen**
- **Equipment Showcase**: Grid layout displaying available equipment
- **Equipment Information**: 
  - Equipment name, type, and daily price
  - Availability status
  - Owner information
- **Filtering**: Filter equipment by type (Tractor, Thresher, Plow, etc.)
- **Rental Requests**: Date-based rental request dialog with date picker

### 5. **Equipment Owner Dashboard**
- **Add Equipment**: Form to add new equipment with:
  - Equipment type selection
  - Name, price, and location
  - Detailed description
  - Availability tracking
- **Equipment Management**: View all added equipment with pricing and location
- **Request Management**:
  - View rental requests for owned equipment
  - Accept or reject requests
  - Status tracking (Pending, Approved, Rejected)

## 🎨 Design Highlights

### Color Scheme
- **Primary Green**: `#2D6A4F` - Main brand color
- **Light Green**: `#52B788` - Secondary color for accents
- **Light Brown**: `#D4A574` - Agricultural touch
- **Background**: `#FAFAF7` - Soft, clean background
- **Success Green**: `#27AE60` - For positive actions
- **Warning Orange**: `#E67E22` - For alerts

### UI Components
- **Material Design 3**: Modern Material components
- **Cards**: Elevated cards with smooth shadows for job and equipment listings
- **Badges**: Color-coded status badges for job types and availability
- **Buttons**: Large, touch-friendly buttons with ripple effects
- **Icons**: Meaningful Material icons for each feature (tractor, mic, user, work, etc.)
- **Filter Chips**: Interactive chips for filtering options

### Animations & Interactions
- **Card Elevation Animation**: Cards elevate on hover/interaction
- **Smooth Transitions**: Animated navigation between screens
- **Button Press Feedback**: Visual feedback on button presses
- **Voice Input Toggle**: Gradient button with interactive state

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── theme/
│   └── app_theme.dart                # Centralized theming
├── models/
│   ├── models.dart                   # Data models (User, Job, Equipment, etc.)
│   └── app_state.dart                # Global app state management
└── screens/
    ├── login_screen.dart             # Authentication & role selection
    ├── farmer_dashboard.dart         # Farmer's main interface
    ├── worker_dashboard.dart         # Worker's main interface
    ├── equipment_rental_screen.dart  # Equipment rental & browsing
    └── equipment_owner_dashboard.dart # Equipment owner's interface
```

## 🔄 Navigation Flow

```
Login Screen (Role Selection)
├── Farmer Role → Farmer Dashboard
│   ├── Post Job Tab
│   ├── My Jobs Tab
│   └── Equipment Tab
├── Worker Role → Worker Dashboard
│   ├── Jobs Tab
│   └── Equipment Tab
└── Equipment Owner Role → Equipment Owner Dashboard
    ├── Add Equipment Tab
    └── Equipment & Requests Tab
```

## 🎯 Data Models

### User
- `id`: Unique identifier
- `name`: User's full name
- `phone`: Phone number
- `role`: User role (farmer, worker, equipment_owner)

### Job
- `id`: Job identifier
- `title`: Job title
- `location`: Job location
- `wage`: Daily wage amount
- `farmerId`: ID of the farmer posting
- `description`: Detailed job description
- `jobType`: Type of job (plowing, sowing, harvesting, maintenance)
- `postedDate`: When the job was posted
- `isActive`: Job status

### Equipment
- `id`: Equipment identifier
- `name`: Equipment name
- `pricePerDay`: Rental price per day
- `type`: Equipment type (tractor, thresher, plow)
- `ownerId`: Equipment owner ID
- `location`: Equipment location
- `isAvailable`: Availability status
- `description`: Equipment details

### JobApplication
- `id`: Application identifier
- `jobId`: Applied job ID
- `workerId`: Worker's ID
- `status`: Application status (pending, accepted, rejected)
- `appliedDate`: When the worker applied

### RentalRequest
- `id`: Request identifier
- `equipmentId`: Equipment ID
- `renterId`: Renter's ID
- `startDate` / `endDate`: Rental dates
- `status`: Request status (pending, approved, rejected)

## 🚀 Getting Started

### Prerequisites
- Flutter SDK: 3.9.2 or higher
- Dart SDK: Compatible version

### Installation

1. Navigate to the project directory:
```bash
cd krushi_app
```

2. Get dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## ✨ Special Features

### 1. Voice Input Button
- **Location**: Farmer Dashboard - Post Job Tab
- **Design**: Vibrant gradient button with microphone icon
- **Functionality**: When clicked, activates voice input mode for job posting
- **User Experience**: Clear visual feedback when voice mode is active

### 2. Smart Filtering
- **Jobs**: Filter by job type (Plowing, Sowing, Harvesting, Maintenance)
- **Equipment**: Filter by equipment type (Tractor, Thresher, Plow)
- **Implementation**: Real-time filtering with smooth transitions

### 3. Status Tracking
- **Jobs**: Active/Inactive status with visual indicators
- **Applications**: Pending/Accepted/Rejected status
- **Equipment**: Available/Unavailable status
- **Requests**: Pending/Approved/Rejected status

### 4. Date Picker Integration
- **Equipment Rental**: Interactive date picker for selecting rental dates
- **User-Friendly**: Material Design date picker UI

## 📊 Sample Data

The app comes with pre-loaded sample data including:
- **3 Sample Jobs**: From different farmers across Maharashtra
- **3 Sample Equipment**: Tractors and threshers with different prices
- **Ready to Use**: Sample data loads automatically on login

## 🎓 Design Principles

1. **Simplicity**: Clean interface avoiding clutter
2. **Accessibility**: Large touch targets and readable fonts
3. **Rural-Friendly**: Designed for users with limited technical knowledge
4. **Responsiveness**: Works on various screen sizes
5. **Visual Hierarchy**: Clear organization of information
6. **Color Psychology**: Green (agriculture), brown (earth) colors
7. **Affordance**: Buttons clearly indicate they're clickable

## 🌐 Accessibility Features

- Large, easy-to-read fonts (16pt minimum for body text)
- High contrast colors for better visibility
- Touch-friendly button sizes (48px minimum height)
- Clear icon usage with text labels
- Logical tab navigation
- Simple, intuitive workflows

## 📈 Future Enhancements

- Real-time notifications for job applications
- Payment integration
- Rating and review system
- Map integration for location discovery
- Offline functionality
- Push notifications
- Weather integration for agricultural planning
- Profile management and verification

## 🛠️ Technology Stack

- **Framework**: Flutter
- **Language**: Dart
- **Design System**: Material Design 3
- **State Management**: setState (can be upgraded to Provider/Riverpod)
- **Navigation**: Flutter Navigator with Tab-based UI

## 📝 License

This project is created for educational and demonstration purposes.

## 👥 App Roles & Workflows

### Farmer Workflow
1. Login → Select Farmer Role
2. Post new jobs with details
3. View posted jobs
4. Browse and rent equipment
5. Manage job postings

### Worker Workflow
1. Login → Select Worker Role
2. Browse available jobs
3. Filter jobs by type
4. Apply to jobs
5. View and manage equipment rental

### Equipment Owner Workflow
1. Login → Select Equipment Owner Role
2. Add equipment listings
3. Set availability and pricing
4. View rental requests
5. Accept/Reject requests
6. Manage equipment inventory

---

**Created for KrushiConnect+ Project Competition Demo**
