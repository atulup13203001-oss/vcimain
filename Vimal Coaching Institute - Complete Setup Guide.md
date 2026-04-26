# Vimal Coaching Institute - Complete Setup Guide

## Quick Start

### Step 1: Extract and Navigate
```bash
cd vimal_flutter_app
```

### Step 2: Get Dependencies
```bash
flutter pub get
```

### Step 3: Configure Firebase
1. Create a Firebase project at https://console.firebase.google.com
2. Add Android app to your project
3. Download `google-services.json`
4. Place it in `android/app/` directory
5. Update `lib/config/firebase_config.dart` with your credentials

### Step 4: Build APK
```bash
flutter build apk --release
```

## File Structure

```
vimal_flutter_app/
├── lib/
│   ├── main.dart                           # Entry point
│   ├── config/
│   │   └── firebase_config.dart           # Firebase setup
│   ├── models/
│   │   ├── course_model.dart              # Course data model
│   │   ├── ebook_model.dart               # E-book data model
│   │   └── user_model.dart                # User models
│   ├── routes/
│   │   └── app_routes.dart                # Route definitions
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── splash_screen.dart
│   │   │   ├── student_login_screen.dart
│   │   │   ├── student_signup_screen.dart
│   │   │   ├── admin_login_screen.dart
│   │   │   └── admin_signup_screen.dart
│   │   ├── student/
│   │   │   ├── home_screen.dart
│   │   │   ├── course_detail_screen.dart
│   │   │   ├── video_player_screen.dart
│   │   │   ├── pdf_viewer_screen.dart
│   │   │   ├── ebook_detail_screen.dart
│   │   │   └── payment_screen.dart
│   │   └── admin/
│   │       ├── admin_home_screen.dart
│   │       ├── add_course_screen.dart
│   │       ├── manage_courses_screen.dart
│   │       ├── add_ebook_screen.dart
│   │       ├── manage_ebooks_screen.dart
│   │       ├── payment_settings_screen.dart
│   │       └── analytics_screen.dart
│   ├── services/
│   │   ├── firebase_service.dart
│   │   └── payment_service.dart
│   └── theme/
│       └── app_theme.dart
├── android/
│   ├── app/
│   │   ├── build.gradle
│   │   ├── src/main/AndroidManifest.xml
│   │   └── google-services.json (ADD THIS)
│   └── build.gradle
├── pubspec.yaml
└── README.md
```

## Key Features

### Student Features
- Student Sign Up / Login
- Home screen with sliding banner
- Browse courses (16:9 thumbnails)
- Enroll in courses (Free & Paid)
- Watch YouTube videos in-app
- View PDF attachments in-app
- Browse and purchase e-books
- Download purchased e-books
- Course validity tracking
- Logout functionality

### Admin Features
- Admin Sign Up / Login (Secret Key: 8126058352)
- Dashboard with analytics
- Add/Edit/Delete courses
- Add/Edit/Delete e-books
- Payment settings configuration
- Revenue analytics
- Detailed statistics
- Logout functionality

### Payment Integration
- Razorpay payment gateway
- UPI payment support
- Secure payment processing

## Environment Setup

### Required Tools
- Flutter SDK 3.0+
- Android SDK (API 21+)
- Java JDK 8+
- Git

### Installation
```bash
# Install Flutter
git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:`pwd`/flutter/bin"

# Verify installation
flutter doctor

# Get dependencies
flutter pub get
```

## Firebase Configuration

### 1. Create Firebase Project
- Go to https://console.firebase.google.com
- Create new project: "vimal-coaching-institute"
- Enable Google Analytics (optional)

### 2. Add Android App
- Click "Add app" → Android
- Package name: `com.vimal.coaching.institute`
- Download `google-services.json`
- Place in `android/app/`

### 3. Enable Services
- Authentication
- Firestore Database
- Cloud Storage

### 4. Update Configuration
Edit `lib/config/firebase_config.dart` with your Firebase credentials

## Building APK

### Debug Build
```bash
flutter build apk --debug
```

### Release Build (Recommended)
```bash
flutter build apk --release
```

### Optimized Release Build
```bash
# Split APKs by architecture (smaller size)
flutter build apk --release --split-per-abi

# Build for specific architecture
flutter build apk --release --target-platform android-arm64
```

## Razorpay Setup

1. Get API keys from https://dashboard.razorpay.com
2. Login as admin in the app
3. Go to Payment Settings
4. Enter Razorpay Key ID and Secret
5. Enter UPI ID
6. Save settings

## Google Drive Integration

### For Images/Thumbnails
1. Upload to Google Drive
2. Right-click → Share → "Anyone with the link"
3. Copy file ID from URL: `https://drive.google.com/file/d/{FILE_ID}/view`

### For PDFs
1. Upload PDF to Google Drive
2. Share with "Anyone with the link"
3. Copy file ID and use in app

## Admin Secret Key

**Secret Key:** `8126058352`

Used during admin signup. Change before production deployment.

## Troubleshooting

### "Flutter not found"
```bash
export PATH="$PATH:/path/to/flutter/bin"
```

### "google-services.json not found"
- Place file in `android/app/`
- Run `flutter clean` and rebuild

### "Build fails with gradle error"
```bash
flutter clean
flutter pub get
flutter build apk --release
```

### "YouTube videos not playing"
- Verify URL format
- Check internet connectivity
- Ensure package is installed

### "PDF not loading"
- Verify Google Drive link is public
- Check file ID extraction
- Ensure WebView is enabled

## Performance Features

- Image caching
- Lazy loading
- Shimmer effects
- Efficient state management
- Minified release builds
- ProGuard rules

## Security Checklist

- [ ] Update admin secret key
- [ ] Configure Firebase security rules
- [ ] Use environment variables
- [ ] Enable HTTPS
- [ ] Implement auth tokens
- [ ] Secure Razorpay keys
- [ ] Test payment flow

## Deployment

### Pre-Deployment
- [ ] Update app version
- [ ] Update Firebase config
- [ ] Configure Razorpay
- [ ] Test all features
- [ ] Generate signed APK

### Generate Signed APK
```bash
# Create keystore
keytool -genkey -v -keystore ~/my-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias my-key-alias

# Build signed APK
flutter build apk --release
```

## Documentation Links

- Flutter: https://flutter.dev/docs
- Firebase: https://firebase.google.com/docs
- Razorpay: https://razorpay.com/docs
- YouTube Player: https://pub.dev/packages/youtube_player_flutter

## Support

For issues, create an issue in the repository or contact support.

---

**Version:** 1.0.0  
**Last Updated:** April 26, 2026
