import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return android;
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAWpW5YIDbN96z2pUBRbMHT7X3fpJXMxs0',
    appId: '1:123456789:android:abcdef1234567890',
    messagingSenderId: '123456789',
    projectId: 'vimal-coaching-institute',
    storageBucket: 'vimal-coaching-institute.appspot.com',
  );
}
