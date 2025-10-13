// lib/data/repositories/auth_repository.dart
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/services/storage_service.dart';
import '../models/user_model.dart';
import '../models/role_enum.dart';

class AuthRepository extends GetxService {
  final StorageService _storageService = Get.find<StorageService>();
  late final FirebaseAuth _auth;
  late final FirebaseFirestore _firestore;

  // Initialize Firebase and repository
  Future<AuthRepository> init() async {
    // await ensureFirebaseInitialized();
    _auth = FirebaseAuth.instance;
    _firestore = FirebaseFirestore.instance;
    return this;
  }

  // Get current Firebase user
  User? get currentFirebaseUser => _auth.currentUser;

  // Auth state stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Sign Up with Email/Password
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
  }) async {
    try {
      // Create Firebase Auth user
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        throw Exception('Failed to create user account');
      }

      // Update display name in Firebase Auth
      await firebaseUser.updateDisplayName(displayName);
      await firebaseUser.reload();

      // Create user document in Firestore
      final now = DateTime.now();
      final userModel = UserModel(
        uid: firebaseUser.uid,
        email: email,
        displayName: displayName,
        role: role,
        createdAt: now,
        updatedAt: now,
      );

      await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .set(userModel.toJson());

      // Save to local storage
      await _storageService.setLoggedIn(true);
      await _storageService.setUserRole(role.name);
      await _storageService.setUserId(firebaseUser.uid);
      await _storageService.setUserEmail(email);
      await _storageService.setDisplayName(displayName);

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Sign up failed: ${e.toString()}');
    }
  }

  /// Sign In with Email/Password
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      // Sign in with Firebase Auth
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        throw Exception('Failed to sign in');
      }

      // Get user data from Firestore
      final userDoc =
          await _firestore.collection('users').doc(firebaseUser.uid).get();

      if (!userDoc.exists) {
        throw Exception('User profile not found');
      }

      final userModel = UserModel.fromJson(userDoc.data()!);

      // Save to local storage
      await _storageService.setLoggedIn(true);
      await _storageService.setUserRole(userModel.role.name);
      await _storageService.setUserId(firebaseUser.uid);
      await _storageService.setUserEmail(email);
      if (userModel.displayName != null) {
        await _storageService.setDisplayName(userModel.displayName!);
      }

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Sign in failed: ${e.toString()}');
    }
  }

  /// Sign Out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await _storageService.clearAllOnLogout();
    } catch (e) {
      throw Exception('Sign out failed: ${e.toString()}');
    }
  }

  /// Get Current User from Firestore
  Future<UserModel?> getCurrentUser() async {
    try {
      final firebaseUser = _auth.currentUser;
      if (firebaseUser == null) {
        await _storageService.setLoggedIn(false);
        return null;
      }

      final userDoc =
          await _firestore.collection('users').doc(firebaseUser.uid).get();

      if (!userDoc.exists) {
        return null;
      }

      return UserModel.fromJson(userDoc.data()!);
    } catch (e) {
      return null;
    }
  }

  /// Update User Profile
  Future<void> updateProfile(UserModel user) async {
    try {
      final firebaseUser = _auth.currentUser;
      if (firebaseUser == null) {
        throw Exception('No user is signed in');
      }

      // Update Firestore
      await _firestore.collection('users').doc(user.uid).update(user.toJson());

      // Update Firebase Auth display name if changed
      if (user.displayName != null &&
          user.displayName != firebaseUser.displayName) {
        await firebaseUser.updateDisplayName(user.displayName);
        await _storageService.setDisplayName(user.displayName!);
      }

      // Update local storage if role changed
      await _storageService.setUserRole(user.role.name);
    } catch (e) {
      throw Exception('Profile update failed: ${e.toString()}');
    }
  }

  /// Reset Password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Password reset failed: ${e.toString()}');
    }
  }

  /// Delete Account
  Future<void> deleteAccount() async {
    try {
      final firebaseUser = _auth.currentUser;
      if (firebaseUser == null) {
        throw Exception('No user is signed in');
      }

      // Delete Firestore document
      await _firestore.collection('users').doc(firebaseUser.uid).delete();

      // Delete Firebase Auth account
      await firebaseUser.delete();

      // Clear local storage
      await _storageService.clearAll();
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Account deletion failed: ${e.toString()}');
    }
  }

  /// Handle Firebase Auth Exceptions
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled.';
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      case 'requires-recent-login':
        return 'Please sign in again to complete this action.';
      default:
        return e.message ?? 'An authentication error occurred.';
    }
  }
}
