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
    apiKey: 'AIzaSyBykWkR0uvGTrXhXn6OVlXhNFtnKG4r4o0',
    appId: '1:451253800859:web:2fd21e50b1c4e12aba9b3e',
    messagingSenderId: '451253800859',
    projectId: 'legalhepler',
    authDomain: 'legalhepler.firebaseapp.com',
    storageBucket: 'legalhepler.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBykWkR0uvGTrXhXn6OVlXhNFtnKG4r4o0',
    appId: '1:451253800859:android:2fd21e50b1c4e12aba9b3e',
    messagingSenderId: '451253800859',
    projectId: 'legalhepler',
    storageBucket: 'legalhepler.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBykWkR0uvGTrXhXn6OVlXhNFtnKG4r4o0',
    appId: '1:451253800859:ios:2fd21e50b1c4e12aba9b3e',
    messagingSenderId: '451253800859',
    projectId: 'legalhepler',
    storageBucket: 'legalhepler.firebasestorage.app',
    iosBundleId: 'com.example.legal_helper',
  );
}
