# 📱 CraneConnect Mobile App

Flutter-based mobile application for the CraneConnect marketplace platform.  
**Platform:** Android First (iOS ready) | **Target:** Low-end devices (2GB RAM)

## 🛠️ Tech Stack

- **Framework:** Flutter 3.0+
- **Language:** Dart
- **State Management:** Riverpod 2.x
- **Navigation:** Go Router
- **HTTP Client:** Dio
- **Local Storage:** Hive + SharedPreferences
- **Maps:** Google Maps Flutter
- **Firebase:** Auth, Cloud Messaging, Crashlytics
- **Build System:** build_runner, freezed

## 🚀 Quick Start

### Prerequisites
- Flutter 3.0+ ([Install](https://flutter.dev/docs/get-started/install))
- Android SDK 21+ (for Android development)
- Xcode 12+ (for iOS development)

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Code Generation (Freezed, JSON Serialization)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Generate all files before running
```bash
flutter pub run build_runner watch
```

### 4. Run the App
```bash
# Run on connected device
flutter run

# Run on specific device
flutter run -d <device_id>

# Run with profiling
flutter run --profile

# Run with release mode
flutter run --release
```

### 5. Build APK
```bash
# Debug APK
flutter build apk

# Release APK
flutter build apk --release
```

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point

├── core/                        # Core utilities
│   ├── constants/
│   │   ├── app_colors.dart     # Color palette
│   │   ├── app_strings.dart    # String constants (i18n ready)
│   │   └── api_endpoints.dart  # API base URLs
│   ├── theme/
│   │   └── app_theme.dart      # Material theme
│   ├── utils/
│   │   ├── formatter.dart      # Format dates, prices, phone
│   │   └── validator.dart      # Input validation
│   └── network/
│       └── dio_client.dart     # HTTP client with interceptors

├── features/                   # Feature modules (clean architecture)
│   ├── auth/
│   │   ├── data/
│   │   │   ├── auth_repository.dart
│   │   │   └── auth_api_service.dart
│   │   └── presentation/
│   │       ├── pages/
│   │       │   ├── splash_page.dart
│   │       │   ├── phone_login_page.dart
│   │       │   └── otp_verify_page.dart
│   │       └── widgets/
│   │
│   ├── cranes/
│   │   └── presentation/
│   │       ├── pages/
│   │       │   ├── crane_list_page.dart
│   │       │   ├── crane_detail_page.dart
│   │       │   └── crane_search_page.dart
│   │       └── widgets/
│   │           ├── crane_card.dart
│   │           └── filter_sheet.dart
│   │
│   ├── bookings/
│   │   └── presentation/
│   │       └── pages/
│   │           ├── booking_form_page.dart
│   │           ├── booking_list_page.dart
│   │           └── booking_detail_page.dart
│   │
│   ├── owner/
│   │   └── presentation/
│   │       └── pages/
│   │           ├── owner_dashboard_page.dart
│   │           ├── add_crane_page.dart
│   │           └── booking_requests_page.dart
│   │
│   └── profile/
│       └── presentation/
│           └── pages/profile_page.dart

├── shared/                     # Shared components
│   ├── widgets/
│   │   ├── custom_button.dart
│   │   ├── custom_text_field.dart
│   │   ├── loading_indicator.dart
│   │   └── error_widget.dart
│   └── providers/              # Riverpod providers
│       ├── auth_provider.dart
│       ├── cranes_provider.dart
│       └── bookings_provider.dart

└── assets/                     # Images, icons, fonts
    ├── images/
    ├── icons/
    └── fonts/
```

## 🎨 UI/UX Design

### Color Scheme
- **Primary:** #F5A623 (Amber/Orange)
- **Secondary:** #1A1A2E (Navy)
- **Accent:** #E94E1B (Red-Orange)
- **Success:** #27AE60, **Warning:** #F39C12, **Error:** #E74C3C

### Typography
- **Display/Headings:** Hind Siliguri (supports Bengali)
- **Body:** Noto Sans Bengali
- **Numeric:** Roboto Mono

### Screens Included
1. **Splash Screen** - Logo + language selector
2. **Phone Login** - Phone number entry
3. **OTP Verification** - 6-digit OTP input
4. **Home Page** - Crane categories + nearby listings
5. **Search & Filter** - Advanced search with filters
6. **Crane Detail** - Full crane information + booking
7. **Booking Form** - Multi-step booking request
8. **Owner Dashboard** - Booking requests visualization
9. **Add Crane** - Multi-step crane listing
10. **Profile** - User profile management

## 🔌 API Integration

### HTTP Client Configuration
```dart
// All requests automatically include:
// - Authorization header with JWT token
// - Error handling & retry logic
// - Request timeout handling
// - Logging in debug mode
```

### Base URL Configuration
```dart
// Development: http://localhost:3000/v1
// Production: https://api.craneconnectbd.com/v1
```

## 🔔 Push Notifications

Integrated with Firebase Cloud Messaging:
- Booking request notifications
- Booking status updates
- Promotional messages

## 🗺️ Location Services

Uses Google Maps for:
- Nearby crane search
- Job location selection
- Distance calculation

## 💾 Local Storage

- **SharedPreferences:** User token, settings
- **Hive:** Cached crane listings, search history
- **Fresh data fetch:** On app open

## 🧪 Testing

### Widget Tests
```bash
flutter test
```

### Integration Tests
```bash
flutter test integration_test/
```

### Device Testing Checklist
- [ ] Low-end device (2GB RAM)
- [ ] High-end device (8GB RAM)
- [ ] Network throttled conditions
- [ ] Offline mode handling

## 📦 Build & Release

### Development
```bash
flutter run
```

### Testing Build
```bash
flutter build apk --debug
```

### Release Build
```bash
flutter build apk --release
# APK location: build/app/outputs/flutter-apk/app-release.apk
```

### Play Store Release
1. Update version in `pubspec.yaml`
2. Build release APK/AAB
3. Create release on Google Play Console
4. Upload and submit for review

## 🔐 Security

- ✅ JWT token stored securely (EncryptedSharedPreferences)
- ✅ HTTPS only (with certificate pinning on production)
- ✅ API timeout protection
- ✅ Input validation on all forms
- ✅ No sensitive data logs

## 🌍 Localization (i18n)

Ready for bilingual support (English + Bengali):
- Extract all strings to `lib/core/constants/app_strings.dart`
- Use `flutter_localizations` package for dynamic switching

## 📊 App Size Optimization

Target: < 50MB release APK

- Remove unused dependencies
- Use ProGuard (Android)
- Tree shake unused code with `--split-per-abi`

## 🚀 Performance Tips

- Use `ListView.builder` for long lists
- Cache images with `CachedNetworkImage`
- Debounce search input (500ms)
- Lazy load crane details
- Limit Firebase batch operations

## 📝 Coding Standards

- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guides
- Use `lint: ^ 3.0.0` for linting
- Format with `flutter format lib/`

## 📚 Additional Info

- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Docs](https://riverpod.dev)
- [Material Design](https://material.io)

## 🐛 Common Issues

**Q: APK build fails with "FAILURE: Build failed"**  
A: Clean build with `flutter clean && flutter pub get && flutter build apk`

**Q: App crashes on startup**  
A: Check Firebase configuration in `android/app/google-services.json`

**Q: Maps not showing**  
A: Verify Google Maps API key in `android/app/src/main/AndroidManifest.xml`

## 👨‍💻 Contributing

1. Create feature branch: `git checkout -b feature/feature-name`
2. Use meaningful commit messages
3. Submit PR for review

## 📄 License

MIT

---

**Built with ❤️ for Bangladesh**
