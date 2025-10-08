# United Accredited Company Manager App

## 📦 Project Overview

United Accredited Company Manager App is a comprehensive Flutter-based mobile application designed for managing transportation services. It centralizes operations such as task management, employee tracking, vehicle oversight, and detailed reporting.

---

## 🌟 Key User Roles

* **Drivers**: Execute assigned tasks and update statuses
* **Supervisors**: Monitor and manage daily operations
* **Managers/Admins**: Oversee full operations and strategic decisions

---

## 🛠️ Tech Stack

* **Framework**: Flutter ^3.7.2
* **State Management**: GetX ^4.7.2
* **Backend**: Supabase ^2.9.1
* **Authentication**: Firebase Auth + Supabase
* **Push Notifications**: Firebase Messaging ^15.2.7
* **Maps Integration**: Google Maps Flutter ^2.12.3
* **File Generation**: PDF ^3.11.3, Excel ^4.0.6
* **Internationalization**: Intl ^0.20.2 (Arabic RTL)
* **Connectivity**: Connectivity Plus ^6.1.4

---

## 🧱 Architecture

### Clean Architecture Structure

```
lib/
├── core/                    # Shared utilities and services
│   ├── animations/
│   ├── constants/
│   ├── models/
│   ├── routes/
│   ├── services/
│   ├── theme/
│   └── utility/
├── features/                # Modular features
│   ├── auth/
│   ├── dashboard/
│   ├── employee_management/
│   ├── task_management/
│   ├── vehicle_management/
│   ├── reports/
│   └── activity_log/
└── widgets/                 # Shared UI components
```

### Architecture Layers

* **Presentation Layer**: UI, controllers, views
* **Domain Layer**: Business rules, use cases
* **Data Layer**: API integration, repositories

---

## 📊 Key Features per Module

### 🔐 Login Screen

* MD3 styled fields, smooth transitions
* RTL support and responsive layout
* Integrated password reset

### 📊 Dashboard

* Unified AppBar and live metrics
* Real-time updates via GetX
* Quick actions and summary views

### 👥 Employee Management

* Real-time search with filters
* Role-based visual indicators
* Success dialogs, editable cards

### 📋 Task Management

* Smart filtering by status
* Detail bottom sheet
* Priority indicators and timestamps

### 🚗 Vehicle Management

* Status tagging, image support
* Maintenance and availability tracking

### 🔧 Maintenance Requests

* Validated forms with status workflow
* RTL and color consistency

### 📊 Reports

* Clear section boundaries
* Export to PDF/Excel
* Date filtering and analytics

### ⚙️ Profile & Settings

* RTL layout, logout logic
* Photo picker and preference saving

### 🔑 Password Reset

* Inline validation with visual feedback
* Secure field handling

---

## 🌈 UI/UX Enhancements

### 🎨 Design System

* Material Design 3 components
* Unified color palette and typography scale
* Reusable UI via AppColors & AppStyles

### 📱 Responsive Design

* Mobile-first with tablet & desktop support
* Adaptive layouts via ResponsiveHelper

### ✨ Animations & Interactions

* Page transitions and loading indicators
* Micro-interactions for better feedback

### 🌐 Internationalization

* Arabic RTL support
* Localized numbers, dates, and fonts

### 🚀 Performance Optimizations

* Lazy and optimized image loading
* Smart state and memory management

---

## ⛑️ Technical Scope

* ❌ **No Backend Changes**: UI enhancements only
* ✅ **Preserved APIs and Models**
* ✅ **UI-only modifications and GetX architecture**

---

## 🛠️ Developer Notes

### 💪 Libraries & Tools

* GetX, flutter\_launcher\_icons, fl\_chart
* Custom animations, responsive layout utils

### ✅ Best Practices

* Clean code, modular widgets
* Optimized rebuilds and state control
* Widget & unit testing foundation

---

## ⚙️ Setup & Installation

### Prerequisites

* Flutter SDK ^3.7.2
* Dart SDK
* Firebase CLI

### Installation Steps

```bash
# Clone repo
git clone <repo-url>
cd united_accredited_company_manager_app

# Install dependencies
flutter pub get

# Run app
dart run
flutter run

# Build release
flutter build apk --release
flutter build ios --release
```

### Firebase

* Configured in `lib/firebase_options.dart`
* Push notifications, background handling supported

### Supabase

* Auth and CRUD integration
* Configured for real-time sync and secure sessions

---

## 📊 Stats

* 8 major feature modules
* 30+ reusable UI widgets
* 15+ UI screens
* 10+ models
* 5+ core services

---

## 📚 Testing

* Widget tests
* API integration tests
* Service layer unit tests
* Performance profiling

---

## ✨ Future Enhancements

* Advanced Analytics
* Offline Mode
* Voice Commands
* Biometric Auth
* Full Dark Mode

---

## 📅 Last Updated

**December 2024**
**Version**: 1.0.0+1
**Flutter Version**: ^3.7.2
