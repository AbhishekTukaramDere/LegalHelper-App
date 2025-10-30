import 'package:firebase_auth/firebase_auth.dart';

String handleAuthException(FirebaseAuthException e) {
  switch (e.code) {
    case 'invalid-email':
      return 'The email address is invalid.';
    case 'user-disabled':
      return 'This user account has been disabled.';
    case 'user-not-found':
      return 'No user found with this email.';
    case 'wrong-password':
      return 'Incorrect password provided.';
    case 'email-already-in-use':
      return 'An account already exists with this email.';
    case 'weak-password':
      return 'The password is too weak. It must be at least 8 characters long.';
    case 'operation-not-allowed':
      return 'Email/password accounts are not enabled.';
    case 'too-many-requests':
      return 'Too many attempts. Please try again later.';
    case 'network-request-failed':
      return 'Network error. Please check your connection.';
    case 'requires-recent-login':
      return 'Please sign in again to complete this action.';
    default:
      return e.message ?? 'An authentication error occurred.';
  }
}
