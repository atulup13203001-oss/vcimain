# Vimal Coaching Institute - Flutter App

A comprehensive educational course selling app with admin panel, built using Flutter. Features include student/admin authentication, YouTube video lectures, Google Drive PDF attachments, e-book selling, and Razorpay payment integration.

## Features

### Student Features
- ✅ Student authentication (Sign up/Login)
- ✅ Browse courses with sliding banner
- ✅ View course details and enroll
- ✅ Watch YouTube videos in-app
- ✅ View PDF attachments in-app
- ✅ Browse and purchase e-books
- ✅ Download purchased e-books
- ✅ Course validity tracking
- ✅ Logout functionality

### Admin Features
- ✅ Admin authentication with secret key (8126058352)
- ✅ Dashboard with analytics
- ✅ Add/Edit/Delete courses
- ✅ Add/Edit/Delete e-books
- ✅ Configure payment settings (Razorpay & UPI)
- ✅ View detailed analytics and revenue
- ✅ Manage course validity
- ✅ Logout functionality

### Payment Integration
- ✅ Razorpay payment gateway
- ✅ UPI payment support
- ✅ Secure payment processing
- ✅ Payment history tracking

### Media Integration
- ✅ YouTube unlisted video support (in-app player)
- ✅ Google Drive PDF viewer (in-app)
- ✅ Google Drive image support for thumbnails
- ✅ Cached network images for better performance

### Backend
- ✅ Firebase Authentication
- ✅ Cloud Firestore database
- ✅ Firebase Storage support
- ✅ Real-time data synchronization

## Prerequisites

Before you begin, ensure you have the following installed:
- Flutter SDK (3.0.0 or higher)
- Android SDK / Xcode
- Java Development Kit (JDK)
- Git

## Installation

### 1. Clone the Repository
```bash
git clone <repository-url>
cd vimal_flutter_app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Configure Firebase

#### For Android:
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or select existing one
3. Add Android app to your project
4. Download `google-services.json` and place it in `android/app/`
5. Update the Firebase configuration in `lib/config/firebase_config.dart`

#### For iOS (Optional):
1. Download `GoogleService-Info.plist`
2. Add it to Xcode project

### 4. Update Firebase API Key
Edit `lib/config/firebase_config.dart` and update with your Firebase credentials:
```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_API_KEY',
  appId: 'YOUR_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'YOUR_PROJECT_ID',
  storageBucket: 'YOUR_STORAGE_BUCKET',
);
```

### 5. Configure Razorpay (Optional)
1. Get your Razorpay API keys from [Razorpay Dashboard](https://dashboard.razorpay.com)
2. Add them through the admin panel under Payment Settings

## Building the APK

### Debug APK
```bash
flutter build apk --debug
```

### Release APK (Optimized)
```bash
flutter build apk --release
```

The APK will be generated at: `build/app/outputs/flutter-apk/app-release.apk`

### Build Options
```bash
# Build with specific split ABIs (smaller size)
flutter build apk --release --split-per-abi

# Build with specific architecture
flutter build apk --release --target-platform android-arm64
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── config/
│   └── firebase_config.dart    # Firebase configuration
├── models/
│   ├── course_model.dart       # Course data model
│   ├── ebook_model.dart        # E-book data model
│   └── user_model.dart         # User data models
├── routes/
│   └── app_routes.dart         # Route definitions
├── screens/
│   ├── auth/
│   │   ├── splash_screen.dart
│   │   ├── student_login_screen.dart
│   │   ├── student_signup_screen.dart
│   │   ├── admin_login_screen.dart
│   │   └── admin_signup_screen.dart
│   ├── student/
│   │   ├── home_screen.dart
│   │   ├── course_detail_screen.dart
│   │   ├── video_player_screen.dart
│   │   ├── pdf_viewer_screen.dart
│   │   ├── ebook_detail_screen.dart
│   │   └── payment_screen.dart
│   └── admin/
│       ├── admin_home_screen.dart
│       ├── add_course_screen.dart
│       ├── manage_courses_screen.dart
│       ├── add_ebook_screen.dart
│       ├── manage_ebooks_screen.dart
│       ├── payment_settings_screen.dart
│       └── analytics_screen.dart
├── services/
│   ├── firebase_service.dart   # Firebase operations
│   └── payment_service.dart    # Razorpay integration
└── theme/
    └── app_theme.dart          # App theming
```

## Admin Secret Key

The admin signup requires a secret key: **8126058352**

## Google Drive Integration

### For Course Thumbnails:
1. Upload image to Google Drive
2. Right-click → Share → Change to "Anyone with the link"
3. Copy the file ID from the URL: `https://drive.google.com/file/d/{FILE_ID}/view`
4. Use this URL in the course thumbnail field

### For PDF Attachments/E-books:
1. Upload PDF to Google Drive
2. Share with "Anyone with the link"
3. Copy the file ID
4. Use the Google Drive link in the attachment/PDF URL field

## YouTube Integration

1. Create unlisted YouTube videos
2. Copy the video URL (e.g., `https://www.youtube.com/watch?v=VIDEO_ID`)
3. Add the URL in course video URLs field
4. Videos will play in-app using YouTube Player Flutter

## Troubleshooting

### Build Issues
- Run `flutter clean` before building
- Update Flutter: `flutter upgrade`
- Clear pub cache: `flutter pub cache clean`

### Firebase Issues
- Ensure `google-services.json` is in `android/app/`
- Check Firebase project settings
- Verify API key in `firebase_config.dart`

### Payment Issues
- Ensure Razorpay keys are configured in admin panel
- Check internet connectivity
- Verify payment settings are saved

## Performance Optimization

The app is optimized for release with:
- Image caching using `cached_network_image`
- Lazy loading of lists
- Shimmer loading effects
- Efficient state management
- Minified code in release build
- ProGuard rules for Android

## Security Considerations

- Admin secret key is hardcoded (consider using backend validation)
- Firebase rules should be configured for production
- Razorpay keys should be stored securely
- Use HTTPS for all API calls
- Implement proper authentication tokens

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions, please create an issue in the repository.

## Future Enhancements

- [ ] Edit course/ebook functionality
- [ ] Student progress tracking
- [ ] Certificate generation
- [ ] Discussion forums
- [ ] Live classes integration
- [ ] Mobile app notifications
- [ ] Advanced analytics dashboard
- [ ] Multi-language support

---

**App Name:** Vimal Coaching Institute  
**Version:** 1.0.0  
**Built with:** Flutter 3.0+  
**Last Updated:** April 2026
