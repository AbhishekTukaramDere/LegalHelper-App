import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
            'DefaultFirebaseOptions not supported for this platform.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDummy-Key-Replace-With-Real',
    appId: '1:123456789:web:abcdef',
    messagingSenderId: '123456789',
    projectId: 'legal-helper',
    authDomain: 'legal-helper.firebaseapp.com',
    storageBucket: 'legal-helper.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDummy-Android-Key',
    appId: '1:123456789:android:abcdef',
    messagingSenderId: '123456789',
    projectId: 'legal-helper',
    storageBucket: 'legal-helper.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDummy-iOS-Key',
    appId: '1:123456789:ios:abcdef',
    messagingSenderId: '123456789',
    projectId: 'legal-helper',
    storageBucket: 'legal-helper.appspot.com',
    iosBundleId: 'com.example.legalHelper',
  );
}
