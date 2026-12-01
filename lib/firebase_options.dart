// Firebase settings for the web app (copied from the Firebase console).
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    throw UnsupportedError(
      'Only web is configured. Add this platform in the Firebase console.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBDnTlYOCgHyg2CHJiTyT5riCPVtz-L8Fs',
    appId: '1:452543383750:web:0e1ae9eb339e86b4956fc7',
    messagingSenderId: '452543383750',
    projectId: 'handmade-store-ccf85',
    authDomain: 'handmade-store-ccf85.firebaseapp.com',
    storageBucket: 'handmade-store-ccf85.firebasestorage.app',
    measurementId: 'G-9LVJ514EYD',
  );
}
