// lib/diagnostic_firebase.dart
// Run this file to check Firebase setup

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print("✅ Firebase initialized successfully");
  } catch (e) {
    print("❌ Firebase initialization failed: $e");
  }

  runApp(FirebaseDiagnosticApp());
}

class FirebaseDiagnosticApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirebaseDiagnosticScreen(),
    );
  }
}

class FirebaseDiagnosticScreen extends StatefulWidget {
  @override
  State<FirebaseDiagnosticScreen> createState() =>
      _FirebaseDiagnosticScreenState();
}

class _FirebaseDiagnosticScreenState extends State<FirebaseDiagnosticScreen> {
  String diagnosticResult = "Running diagnostics...";
  bool isTestingAuth = false;
  bool isTestingFirestore = false;

  @override
  void initState() {
    super.initState();
    runDiagnostics();
  }

  Future<void> runDiagnostics() async {
    StringBuffer result = StringBuffer();

    // 1. Check Firebase App
    try {
      final app = Firebase.app();
      result.writeln("✅ Firebase App: ${app.name}");
      result.writeln("✅ Firebase Options: ${app.options.projectId}");
    } catch (e) {
      result.writeln("❌ Firebase App Error: $e");
    }

    // 2. Check Firebase Auth
    try {
      final auth = FirebaseAuth.instance;
      result.writeln("\n✅ Firebase Auth initialized");
      result.writeln("Current User: ${auth.currentUser?.email ?? 'None'}");
    } catch (e) {
      result.writeln("\n❌ Firebase Auth Error: $e");
    }

    // 3. Check Firestore
    try {
      final firestore = FirebaseFirestore.instance;
      result.writeln("\n✅ Firestore initialized");

      // Try to read from Firestore
      final testDoc = await firestore.collection('_test').doc('test').get();
      result.writeln("✅ Firestore connection successful");
    } catch (e) {
      result.writeln("\n❌ Firestore Error: $e");
    }

    setState(() {
      diagnosticResult = result.toString();
    });
  }

  Future<void> testRegistration() async {
    setState(() {
      isTestingAuth = true;
      diagnosticResult = "Testing registration...";
    });

    try {
      final auth = FirebaseAuth.instance;
      final testEmail =
          "test_${DateTime.now().millisecondsSinceEpoch}@test.com";
      final testPassword = "TestPass123!";

      // Try to create account
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: testEmail,
        password: testPassword,
      );

      setState(() {
        diagnosticResult = "✅ Registration Test PASSED!\n"
            "Test User Created: ${userCredential.user?.email}\n"
            "UID: ${userCredential.user?.uid}\n\n"
            "Firebase Auth is working correctly!";
      });

      // Clean up test user
      await userCredential.user?.delete();
    } on FirebaseAuthException catch (e) {
      setState(() {
        diagnosticResult = "❌ Registration Test FAILED!\n\n"
            "Error Code: ${e.code}\n"
            "Error Message: ${e.message}\n\n"
            "Common Issues:\n"
            "- Email/Password auth not enabled in Firebase Console\n"
            "- Firebase project not configured correctly\n"
            "- Network connection issues\n"
            "- Invalid Firebase configuration files";
      });
    } catch (e) {
      setState(() {
        diagnosticResult = "❌ Unexpected Error: $e";
      });
    } finally {
      setState(() {
        isTestingAuth = false;
      });
    }
  }

  Future<void> testFirestore() async {
    setState(() {
      isTestingFirestore = true;
      diagnosticResult = "Testing Firestore...";
    });

    try {
      final firestore = FirebaseFirestore.instance;
      final testDocRef = firestore
          .collection('_test')
          .doc('test_${DateTime.now().millisecondsSinceEpoch}');

      // Try to write
      await testDocRef.set({
        'test': true,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // Try to read
      final doc = await testDocRef.get();

      setState(() {
        diagnosticResult = "✅ Firestore Test PASSED!\n"
            "Write: Success\n"
            "Read: Success\n"
            "Data: ${doc.data()}\n\n"
            "Firestore is working correctly!";
      });

      // Clean up
      await testDocRef.delete();
    } catch (e) {
      setState(() {
        diagnosticResult = "❌ Firestore Test FAILED!\n\n"
            "Error: $e\n\n"
            "Common Issues:\n"
            "- Firestore not enabled in Firebase Console\n"
            "- Security rules blocking writes\n"
            "- Network connection issues";
      });
    } finally {
      setState(() {
        isTestingFirestore = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Firebase Diagnostic'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  diagnosticResult,
                  style: TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: isTestingAuth ? null : testRegistration,
              child: isTestingAuth
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text('Test Registration'),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: isTestingFirestore ? null : testFirestore,
              child: isTestingFirestore
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text('Test Firestore'),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: runDiagnostics,
              child: Text('Re-run Diagnostics'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            ),
          ],
        ),
      ),
    );
  }
}
