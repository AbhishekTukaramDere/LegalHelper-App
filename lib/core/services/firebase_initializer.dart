// lib/core/services/firebase_initializer.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:legal_helper/firebase_options.dart';

Future<void> ensureFirebaseInitialized() async {
  try {
    // ✅ Only initialize if not already done
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      print("✅ Firebase initialized safely");
    } else {
      print("ℹ️ Firebase already initialized, reusing existing app");
    }
  } on FirebaseException catch (e) {
    // ✅ Handle rare race conditions (e.g. hot reload)
    if (e.code == 'duplicate-app') {
      print("⚠️ Firebase app already exists — reusing existing app");
    } else {
      rethrow;
    }
  } catch (e) {
    print("❌ Firebase init failed: $e");
    rethrow;
  }
}
