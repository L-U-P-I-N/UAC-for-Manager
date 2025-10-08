# United Accredited Company Manager App Information

## Summary
A Flutter-based mobile application for managing transportation services. The app provides functionality for task management, employee management, vehicle management, and reporting for a transportation company. It uses Supabase for backend services and Firebase for notifications and authentication.

## Structure
- **lib/**: Contains all Dart source code
  - **core/**: Core functionality, services, and utilities
  - **features/**: Feature-based modules (auth, dashboard, task management, etc.)
  - **widgets/**: Reusable UI components
- **assets/**: Static resources (images, fonts, JSON files)
- **android/**, **ios/**, **web/**, **windows/**, **macos/**, **linux/**: Platform-specific code

## Language & Runtime
**Language**: Dart
**Flutter SDK**: ^3.7.2
**Build System**: Flutter build system
**Package Manager**: pub (Flutter/Dart package manager)

## Dependencies
**Main Dependencies**:
- flutter: SDK
- get: ^4.7.2 (State management)
- supabase_flutter: ^2.9.1 (Backend services)
- firebase_core: ^3.14.0 (Firebase integration)
- firebase_messaging: ^15.2.7 (Push notifications)
- google_maps_flutter: ^2.12.3 (Maps integration)
- pdf: ^3.11.3 (PDF generation)
- excel: ^4.0.6 (Excel file handling)
- intl: ^0.20.2 (Internationalization)
- connectivity_plus: ^6.1.4 (Network connectivity)

**Development Dependencies**:
- flutter_test: SDK
- flutter_lints: ^5.0.0
- flutter_launcher_icons: ^0.14.4

## Build & Installation
```bash
# Get dependencies
flutter pub get

# Run in debug mode
flutter run

# Build release APK
flutter build apk

# Build iOS app
flutter build ios
```

## Firebase Configuration
**Integration**: Firebase Core, Messaging
**Configuration File**: lib/firebase_options.dart
**Services**: Push notifications, background message handling
**Platforms**: Android and iOS configured

## Supabase Integration
**URL**: https://giaznlzoeqaokzlgyozd.supabase.co
**Tables**: users, tasks, vehicles
**Operations**: User authentication, data storage and retrieval

## Main Files & Resources
**Entry Point**: lib/main.dart
**Routes**: lib/core/routes/app_routes.dart
**Theme**: lib/core/theme/app_colors.dart
**Assets**:
- assets/images/ (App images)
- assets/json/ (Configuration files)

## Features
**Authentication**: Login system with middleware protection
**Dashboard**: Main interface for managers
**Task Management**: Assigning and tracking tasks
**Employee Management**: Managing employee information
**Vehicle Management**: Tracking and managing vehicles
**Reports**: Generating reports on operations
**Activity Log**: Tracking system activities

## Testing
**Framework**: flutter_test
**Test Location**: test/
**Basic Tests**: Widget testing available in test/widget_test.dart