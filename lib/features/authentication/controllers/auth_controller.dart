// // lib/features/authentication/controllers/auth_controller.dart
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/services/storage_service.dart';
// import '../../../data/repositories/auth_repository.dart';
// import '../../../data/models/role_enum.dart';
// import '../../../routes/app_routes.dart';
// import '../../../core/constants/app_colors.dart';

// class AuthController extends GetxController {
//   final StorageService _storageService = Get.find<StorageService>();
//   final AuthRepository _authRepository = Get.find<AuthRepository>();

//   // Text Controllers
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final nameController = TextEditingController();
//   final confirmPasswordController = TextEditingController();

//   // Observable variables
//   final isLoading = false.obs;
//   final isPasswordVisible = false.obs;
//   final isConfirmPasswordVisible = false.obs;

//   // Form validation observables
//   final emailError = RxnString();
//   final passwordError = RxnString();
//   final nameError = RxnString();
//   final confirmPasswordError = RxnString();

//   @override
//   void onInit() {
//     super.onInit();
//     _checkAuthState();
//     _setupValidationListeners();
//   }

//   // Setup real-time validation
//   void _setupValidationListeners() {
//     emailController.addListener(() {
//       if (emailError.value != null) {
//         _validateEmail(emailController.text);
//       }
//     });

//     passwordController.addListener(() {
//       if (passwordError.value != null) {
//         _validatePassword(passwordController.text);
//       }
//     });

//     confirmPasswordController.addListener(() {
//       if (confirmPasswordError.value != null) {
//         _validateConfirmPassword(confirmPasswordController.text);
//       }
//     });

//     nameController.addListener(() {
//       if (nameError.value != null) {
//         _validateName(nameController.text);
//       }
//     });
//   }

//   // Check if user is already logged in
//   Future<void> _checkAuthState() async {
//     final currentUser = await _authRepository.getCurrentUser();
//     if (currentUser != null) {
//       Get.offAllNamed(Routes.HOME);
//     }
//   }

//   // Toggle password visibility
//   void togglePasswordVisibility() {
//     isPasswordVisible.value = !isPasswordVisible.value;
//   }

//   void toggleConfirmPasswordVisibility() {
//     isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
//   }

//   // Validation methods
//   bool _validateEmail(String email) {
//     if (email.isEmpty) {
//       emailError.value = 'Email is required';
//       return false;
//     }
//     if (!GetUtils.isEmail(email)) {
//       emailError.value = 'Please enter a valid email';
//       return false;
//     }
//     emailError.value = null;
//     return true;
//   }

//   bool _validatePassword(String password) {
//     if (password.isEmpty) {
//       passwordError.value = 'Password is required';
//       return false;
//     }
//     if (password.length < 8) {
//       passwordError.value = 'Password must be at least 8 characters';
//       return false;
//     }
//     passwordError.value = null;
//     return true;
//   }

//   bool _validateName(String name) {
//     if (name.isEmpty) {
//       nameError.value = 'Name is required';
//       return false;
//     }
//     if (name.trim().length < 2) {
//       nameError.value = 'Name must be at least 2 characters';
//       return false;
//     }
//     nameError.value = null;
//     return true;
//   }

//   bool _validateConfirmPassword(String confirmPassword) {
//     if (confirmPassword.isEmpty) {
//       confirmPasswordError.value = 'Please confirm your password';
//       return false;
//     }
//     if (confirmPassword != passwordController.text) {
//       confirmPasswordError.value = 'Passwords do not match';
//       return false;
//     }
//     confirmPasswordError.value = null;
//     return true;
//   }

//   // Validate all login fields
//   bool _validateLogin() {
//     final isEmailValid = _validateEmail(emailController.text.trim());
//     final isPasswordValid = _validatePassword(passwordController.text);
//     return isEmailValid && isPasswordValid;
//   }

//   // Validate all register fields
//   bool _validateRegister() {
//     final isNameValid = _validateName(nameController.text.trim());
//     final isEmailValid = _validateEmail(emailController.text.trim());
//     final isPasswordValid = _validatePassword(passwordController.text);
//     final isConfirmValid =
//         _validateConfirmPassword(confirmPasswordController.text);
//     return isNameValid && isEmailValid && isPasswordValid && isConfirmValid;
//   }

//   // Login
//   Future<void> login() async {
//     if (!_validateLogin()) return;

//     try {
//       isLoading.value = true;

//       final user = await _authRepository.signIn(
//         email: emailController.text.trim(),
//         password: passwordController.text,
//       );

//       // Save user info to storage
//       await _storageService.setUserId(user.uid);
//       await _storageService.setUserEmail(user.email);
//       await _storageService.setLoggedIn(true);

//       if (user.displayName != null) {
//         await _storageService.setDisplayName(user.displayName!);
//       }

//       // Changed from HOME to ROLE_SELECTION
//       Get.offAllNamed(Routes.ROLE_SELECTION);

//       Get.snackbar(
//         'Welcome Back!',
//         'Logged in as ${user.displayName ?? user.email}',
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: AppColors.success,
//         colorText: AppColors.textWhite,
//         duration: const Duration(seconds: 2),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//         icon: const Icon(Icons.check_circle, color: AppColors.textWhite),
//       );
//     } catch (e) {
//       Get.snackbar(
//         'Login Failed',
//         e.toString().replaceAll('Exception: ', ''),
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: AppColors.error,
//         colorText: AppColors.textWhite,
//         duration: const Duration(seconds: 3),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//         icon: const Icon(Icons.error_outline, color: AppColors.textWhite),
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // Register
//   Future<void> register() async {
//     if (!_validateRegister()) return;

//     try {
//       isLoading.value = true;

//       final roleString = _storageService.userRole;
//       final role = UserRole.values.firstWhere(
//         (e) => e.name == roleString,
//         orElse: () => UserRole.citizen,
//       );

//       final user = await _authRepository.signUp(
//         email: emailController.text.trim(),
//         password: passwordController.text,
//         displayName: nameController.text.trim(),
//         role: role,
//       );

//       await _storageService.setUserId(user.uid);
//       await _storageService.setUserEmail(user.email);
//       await _storageService.setDisplayName(user.displayName ?? '');
//       await _storageService.setLoggedIn(true);

//       // Changed from HOME to ROLE_SELECTION
//       Get.offAllNamed(Routes.ROLE_SELECTION);

//       Get.snackbar(
//         'Welcome!',
//         'Your account has been created successfully',
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: AppColors.success,
//         colorText: AppColors.textWhite,
//         duration: const Duration(seconds: 2),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//         icon: const Icon(Icons.celebration, color: AppColors.textWhite),
//       );
//     } catch (e) {
//       Get.snackbar(
//         'Registration Failed',
//         e.toString().replaceAll('Exception: ', ''),
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: AppColors.error,
//         colorText: AppColors.textWhite,
//         duration: const Duration(seconds: 3),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//         icon: const Icon(Icons.error_outline, color: AppColors.textWhite),
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // Forgot Password
//   Future<void> forgotPassword() async {
//     final email = emailController.text.trim();
//     if (!_validateEmail(email)) return;

//     try {
//       isLoading.value = true;
//       await _authRepository.resetPassword(email);
//       Get.back();

//       Get.snackbar(
//         'Email Sent',
//         'Password reset link has been sent to $email',
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: AppColors.success,
//         colorText: AppColors.textWhite,
//         duration: const Duration(seconds: 3),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//         icon: const Icon(Icons.email, color: AppColors.textWhite),
//       );
//     } catch (e) {
//       Get.snackbar(
//         'Error',
//         e.toString().replaceAll('Exception: ', ''),
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: AppColors.error,
//         colorText: AppColors.textWhite,
//         duration: const Duration(seconds: 3),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // Show Forgot Password Dialog
//   void showForgotPasswordDialog() {
//     emailController.clear();
//     emailError.value = null;

//     Get.defaultDialog(
//       title: 'Reset Password',
//       titleStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//       content: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text(
//               'Enter your email address and we\'ll send you a link to reset your password.',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 14),
//             ),
//             const SizedBox(height: 20),
//             Obx(() => TextField(
//                   controller: emailController,
//                   decoration: InputDecoration(
//                     labelText: 'Email',
//                     hintText: 'Enter your email',
//                     prefixIcon: const Icon(Icons.email_outlined),
//                     errorText: emailError.value,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   keyboardType: TextInputType.emailAddress,
//                 )),
//           ],
//         ),
//       ),
//       confirm: Obx(() => ElevatedButton(
//             onPressed: isLoading.value ? null : forgotPassword,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.primaryBlue,
//               padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: isLoading.value
//                 ? const SizedBox(
//                     width: 20,
//                     height: 20,
//                     child: CircularProgressIndicator(
//                       strokeWidth: 2,
//                       color: AppColors.textWhite,
//                     ),
//                   )
//                 : const Text('Send Reset Link'),
//           )),
//       cancel: TextButton(
//         onPressed: () => Get.back(),
//         child: const Text('Cancel'),
//       ),
//     );
//   }

//   // Continue as Guest
//   Future<void> continueAsGuest() async {
//     try {
//       isLoading.value = true;

//       await _storageService.setLoggedIn(false);
//       await _storageService.setUserRole('citizen');

//       Get.offAllNamed(Routes.HOME);

//       Get.snackbar(
//         'Guest Mode',
//         'You\'re browsing as a guest. Sign up to unlock all features!',
//         snackPosition: SnackPosition.TOP,
//         backgroundColor: AppColors.info,
//         colorText: AppColors.textWhite,
//         duration: const Duration(seconds: 3),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//         icon: const Icon(Icons.info_outline, color: AppColors.textWhite),
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // Google Sign In Placeholder
//   Future<void> signInWithGoogle() async {
//     Get.snackbar(
//       'Coming Soon',
//       'Google Sign-In will be available in the next update!',
//       snackPosition: SnackPosition.TOP,
//       backgroundColor: AppColors.info,
//       colorText: AppColors.textWhite,
//       duration: const Duration(seconds: 2),
//       margin: const EdgeInsets.all(16),
//       borderRadius: 12,
//     );
//   }

//   @override
//   void onClose() {
//     emailController.dispose();
//     passwordController.dispose();
//     nameController.dispose();
//     confirmPasswordController.dispose();
//     super.onClose();
//   }
// }

// lib/features/authentication/controllers/auth_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/storage_service.dart'; // [cite: 1654]
import '../../../data/repositories/auth_repository.dart'; // [cite: 1654]
import '../../../data/models/role_enum.dart'; // [cite: 1654]
import '../../../routes/app_routes.dart'; // [cite: 1654]
import '../../../core/constants/app_colors.dart'; // [cite: 1654]

class AuthController extends GetxController {
  // [cite: 1655]
  final StorageService _storageService =
      Get.find<StorageService>(); // [cite: 1655]
  final AuthRepository _authRepository =
      Get.find<AuthRepository>(); // [cite: 1655]

  // Text Controllers
  final emailController = TextEditingController(); // [cite: 1656]
  final passwordController = TextEditingController(); // [cite: 1656]
  final nameController = TextEditingController(); // [cite: 1656]
  final confirmPasswordController = TextEditingController(); // [cite: 1656]

  // [NEW] Define variables to hold the listener functions
  late final VoidCallback _emailListener;
  late final VoidCallback _passwordListener;
  late final VoidCallback _nameListener;
  late final VoidCallback _confirmPasswordListener;

  // Observable variables
  final isLoading = false.obs; // [cite: 1657]
  final isPasswordVisible = false.obs; // [cite: 1657]
  final isConfirmPasswordVisible = false.obs; // [cite: 1657]

  // Form validation observables
  final emailError = RxnString(); // [cite: 1658]
  final passwordError = RxnString(); // [cite: 1658]
  final nameError = RxnString(); // [cite: 1658]
  final confirmPasswordError = RxnString(); // [cite: 1659]

  @override
  void onInit() {
    // [cite: 1659]
    super.onInit(); // [cite: 1659]
    _checkAuthState(); // [cite: 1659]
    _setupValidationListeners(); // [cite: 1659]
  }

  // Setup real-time validation
  void _setupValidationListeners() {
    // [cite: 1660]
    // [MODIFIED] Assign the listener functions to the new variables
    _emailListener = () {
      // [cite: 1660]
      if (emailError.value != null) {
        // [cite: 1660]
        _validateEmail(emailController.text); // [cite: 1660]
      }
    };
    _passwordListener = () {
      // [cite: 1661]
      if (passwordError.value != null) {
        // [cite: 1661]
        _validatePassword(passwordController.text); // [cite: 1661]
      }
    };
    _confirmPasswordListener = () {
      // [cite: 1662]
      if (confirmPasswordError.value != null) {
        // [cite: 1662]
        _validateConfirmPassword(
            confirmPasswordController.text); // [cite: 1662]
      }
    };
    _nameListener = () {
      // [cite: 1663]
      if (nameError.value != null) {
        // [cite: 1663]
        _validateName(nameController.text); // [cite: 1663]
      }
    };

    // [MODIFIED] Add the stored listeners
    emailController.addListener(_emailListener); // [cite: 1664]
    passwordController.addListener(_passwordListener); // [cite: 1661]
    nameController.addListener(_nameListener); // [cite: 1663]
    confirmPasswordController
        .addListener(_confirmPasswordListener); // [cite: 1662]
  }

  // Check if user is already logged in
  Future<void> _checkAuthState() async {
    // [cite: 1664]
    final currentUser = await _authRepository.getCurrentUser(); // [cite: 1664]
    if (currentUser != null) {
      // [cite: 1665]
      Get.offAllNamed(Routes.HOME); // [cite: 1665]
    }
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    // [cite: 1666]
    isPasswordVisible.value = !isPasswordVisible.value; // [cite: 1666]
  }

  void toggleConfirmPasswordVisibility() {
    // [cite: 1667]
    isConfirmPasswordVisible.value =
        !isConfirmPasswordVisible.value; // [cite: 1667]
  }

  // Validation methods
  bool _validateEmail(String email) {
    // [cite: 1668]
    if (email.isEmpty) {
      // [cite: 1668]
      emailError.value = 'Email is required'; // [cite: 1668]
      return false; // [cite: 1669]
    }
    if (!GetUtils.isEmail(email)) {
      // [cite: 1669]
      emailError.value = 'Please enter a valid email'; // [cite: 1669]
      return false; // [cite: 1670]
    }
    emailError.value = null; // [cite: 1670]
    return true; // [cite: 1670]
  }

  bool _validatePassword(String password) {
    // [cite: 1671]
    if (password.isEmpty) {
      // [cite: 1671]
      passwordError.value = 'Password is required'; // [cite: 1671]
      return false; // [cite: 1672]
    }
    if (password.length < 8) {
      // [cite: 1672]
      passwordError.value =
          'Password must be at least 8 characters'; // [cite: 1672]
      return false; // [cite: 1673]
    }
    passwordError.value = null; // [cite: 1673]
    return true; // [cite: 1673]
  }

  bool _validateName(String name) {
    // [cite: 1674]
    if (name.isEmpty) {
      // [cite: 1674]
      nameError.value = 'Name is required'; // [cite: 1674]
      return false; // [cite: 1675]
    }
    if (name.trim().length < 2) {
      // [cite: 1675]
      nameError.value = 'Name must be at least 2 characters'; // [cite: 1675]
      return false; // [cite: 1676]
    }
    nameError.value = null; // [cite: 1676]
    return true; // [cite: 1676]
  }

  bool _validateConfirmPassword(String confirmPassword) {
    // [cite: 1677]
    if (confirmPassword.isEmpty) {
      // [cite: 1677]
      confirmPasswordError.value =
          'Please confirm your password'; // [cite: 1677]
      return false; // [cite: 1678]
    }
    if (confirmPassword != passwordController.text) {
      // [cite: 1678]
      confirmPasswordError.value = 'Passwords do not match'; // [cite: 1678]
      return false; // [cite: 1679]
    }
    confirmPasswordError.value = null; // [cite: 1679]
    return true; // [cite: 1679]
  }

  // Validate all login fields
  bool _validateLogin() {
    // [cite: 1680]
    final isEmailValid =
        _validateEmail(emailController.text.trim()); // [cite: 1680]
    final isPasswordValid =
        _validatePassword(passwordController.text); // [cite: 1681]
    return isEmailValid && isPasswordValid; // [cite: 1681]
  }

  // Validate all register fields
  bool _validateRegister() {
    // [cite: 1681]
    final isNameValid =
        _validateName(nameController.text.trim()); // [cite: 1681]
    final isEmailValid =
        _validateEmail(emailController.text.trim()); // [cite: 1682]
    final isPasswordValid =
        _validatePassword(passwordController.text); // [cite: 1682]
    final isConfirmValid = // [cite: 1682]
        _validateConfirmPassword(
            confirmPasswordController.text); // [cite: 1682]
    return isNameValid &&
        isEmailValid &&
        isPasswordValid &&
        isConfirmValid; // [cite: 1683]
  }

  // Login
  Future<void> login() async {
    // [cite: 1683]
    if (!_validateLogin()) return; // [cite: 1683]

    try {
      // [cite: 1684]
      isLoading.value = true; // [cite: 1684]

      final user = await _authRepository.signIn(
        // [cite: 1685]
        email: emailController.text.trim(), // [cite: 1685]
        password: passwordController.text, // [cite: 1685]
      );

      // Save user info to storage
      await _storageService.setUserId(user.uid); // [cite: 1686]
      await _storageService.setUserEmail(user.email); // [cite: 1686]
      await _storageService.setLoggedIn(true); // [cite: 1686]

      if (user.displayName != null) {
        // [cite: 1687]
        await _storageService.setDisplayName(user.displayName!); // [cite: 1687]
      }

      // Changed from HOME to ROLE_SELECTION
      Get.offAllNamed(Routes.ROLE_SELECTION); // [cite: 1688]

      Get.snackbar(
        // [cite: 1689]
        'Welcome Back!', // [cite: 1689]
        'Logged in as ${user.displayName ?? user.email}', // [cite: 1689]
        snackPosition: SnackPosition.TOP, // [cite: 1689]
        backgroundColor: AppColors.success, // [cite: 1689]
        colorText: AppColors.textWhite, // [cite: 1689]
        duration: const Duration(seconds: 2), // [cite: 1689]
        margin: const EdgeInsets.all(16), // [cite: 1689]
        borderRadius: 12, // [cite: 1689]
        icon: const Icon(Icons.check_circle,
            color: AppColors.textWhite), // [cite: 1689]
      );
    } catch (e) {
      // [cite: 1690]
      Get.snackbar(
        // [cite: 1690]
        'Login Failed', // [cite: 1690]
        e.toString().replaceAll('Exception: ', ''), // [cite: 1690]
        snackPosition: SnackPosition.TOP, // [cite: 1690]
        backgroundColor: AppColors.error, // [cite: 1690]
        colorText: AppColors.textWhite, // [cite: 1690]
        duration: const Duration(seconds: 3), // [cite: 1690]
        margin: const EdgeInsets.all(16), // [cite: 1690]
        borderRadius: 12, // [cite: 1690]
        icon: const Icon(Icons.error_outline,
            color: AppColors.textWhite), // [cite: 1690]
      );
    } finally {
      // [cite: 1691]
      isLoading.value = false; // [cite: 1691]
    }
  }

  // Register
  Future<void> register() async {
    // [cite: 1692]
    if (!_validateRegister()) return; // [cite: 1692]

    try {
      // [cite: 1693]
      isLoading.value = true; // [cite: 1693]

      final roleString = _storageService.userRole; // [cite: 1693]
      final role = UserRole.values.firstWhere(
        // [cite: 1694]
        (e) => e.name == roleString, // [cite: 1694]
        orElse: () => UserRole.citizen, // [cite: 1694]
      );

      final user = await _authRepository.signUp(
        // [cite: 1695]
        email: emailController.text.trim(), // [cite: 1695]
        password: passwordController.text, // [cite: 1695]
        displayName: nameController.text.trim(), // [cite: 1695]
        role: role, // [cite: 1695]
      );

      await _storageService.setUserId(user.uid); // [cite: 1696]
      await _storageService.setUserEmail(user.email); // [cite: 1696]
      await _storageService
          .setDisplayName(user.displayName ?? ''); // [cite: 1696]
      await _storageService.setLoggedIn(true); // [cite: 1696]

      // Changed from HOME to ROLE_SELECTION
      Get.offAllNamed(Routes.ROLE_SELECTION); // [cite: 1697]

      Get.snackbar(
        // [cite: 1698]
        'Welcome!', // [cite: 1698]
        'Your account has been created successfully', // [cite: 1698]
        snackPosition: SnackPosition.TOP, // [cite: 1698]
        backgroundColor: AppColors.success, // [cite: 1698]
        colorText: AppColors.textWhite, // [cite: 1698]
        duration: const Duration(seconds: 2), // [cite: 1698]
        margin: const EdgeInsets.all(16), // [cite: 1698]
        borderRadius: 12, // [cite: 1698]
        icon: const Icon(Icons.celebration,
            color: AppColors.textWhite), // [cite: 1698]
      );
    } catch (e) {
      // [cite: 1699]
      Get.snackbar(
        // [cite: 1699]
        'Registration Failed', // [cite: 1699]
        e.toString().replaceAll('Exception: ', ''), // [cite: 1699]
        snackPosition: SnackPosition.TOP, // [cite: 1699]
        backgroundColor: AppColors.error, // [cite: 1699]
        colorText: AppColors.textWhite, // [cite: 1699]
        duration: const Duration(seconds: 3), // [cite: 1699]
        margin: const EdgeInsets.all(16), // [cite: 1699]
        borderRadius: 12, // [cite: 1699]
        icon: const Icon(Icons.error_outline,
            color: AppColors.textWhite), // [cite: 1699]
      );
    } finally {
      // [cite: 1700]
      isLoading.value = false; // [cite: 1700]
    }
  }

  // Forgot Password
  Future<void> forgotPassword() async {
    // [cite: 1701]
    final email = emailController.text.trim(); // [cite: 1701]
    if (!_validateEmail(email)) return; // [cite: 1702]

    try {
      // [cite: 1702]
      isLoading.value = true; // [cite: 1702]
      await _authRepository.resetPassword(email); // [cite: 1702]
      Get.back(); // [cite: 1702]

      Get.snackbar(
        // [cite: 1703]
        'Email Sent', // [cite: 1703]
        'Password reset link has been sent to $email', // [cite: 1703]
        snackPosition: SnackPosition.TOP, // [cite: 1703]
        backgroundColor: AppColors.success, // [cite: 1703]
        colorText: AppColors.textWhite, // [cite: 1703]
        duration: const Duration(seconds: 3), // [cite: 1703]
        margin: const EdgeInsets.all(16), // [cite: 1703]
        borderRadius: 12, // [cite: 1703]
        icon:
            const Icon(Icons.email, color: AppColors.textWhite), // [cite: 1703]
      );
    } catch (e) {
      // [cite: 1704]
      Get.snackbar(
        // [cite: 1704]
        'Error', // [cite: 1704]
        e.toString().replaceAll('Exception: ', ''), // [cite: 1704]
        snackPosition: SnackPosition.TOP, // [cite: 1704]
        backgroundColor: AppColors.error, // [cite: 1704]
        colorText: AppColors.textWhite, // [cite: 1704]
        duration: const Duration(seconds: 3), // [cite: 1704]
        margin: const EdgeInsets.all(16), // [cite: 1704]
        borderRadius: 12, // [cite: 1704]
      );
    } finally {
      // [cite: 1705]
      isLoading.value = false; // [cite: 1705]
    }
  }

  // Show Forgot Password Dialog
  void showForgotPasswordDialog() {
    // [cite: 1706]
    emailController.clear(); // [cite: 1706]
    emailError.value = null; // [cite: 1706]

    Get.defaultDialog(
      // [cite: 1707]
      title: 'Reset Password', // [cite: 1707]
      titleStyle: const TextStyle(
          fontSize: 20, fontWeight: FontWeight.bold), // [cite: 1707]
      content: Padding(
        // [cite: 1707]
        padding: const EdgeInsets.symmetric(horizontal: 16), // [cite: 1707]
        child: Column(
          // [cite: 1707]
          mainAxisSize: MainAxisSize.min, // [cite: 1707]
          children: [
            const Text(
              // [cite: 1707]
              'Enter your email address and we\'ll send you a link to reset your password.', // [cite: 1708]
              textAlign: TextAlign.center, // [cite: 1708]
              style: TextStyle(fontSize: 14), // [cite: 1708]
            ),
            const SizedBox(height: 20), // [cite: 1708]
            Obx(() => TextField(
                  // [cite: 1708]
                  controller: emailController, // [cite: 1708]
                  decoration: InputDecoration(
                    // [cite: 1709]
                    labelText: 'Email', // [cite: 1709]
                    hintText: 'Enter your email', // [cite: 1709]
                    prefixIcon:
                        const Icon(Icons.email_outlined), // [cite: 1709]
                    errorText: emailError.value, // [cite: 1710]
                    border: OutlineInputBorder(
                      // [cite: 1710]
                      borderRadius: BorderRadius.circular(12), // [cite: 1710]
                    ),
                  ),
                  keyboardType: TextInputType.emailAddress, // [cite: 1711]
                )),
          ],
        ),
      ),
      confirm: Obx(() => ElevatedButton(
            // [cite: 1711]
            onPressed: isLoading.value ? null : forgotPassword, // [cite: 1712]
            style: ElevatedButton.styleFrom(
              // [cite: 1712]
              backgroundColor: AppColors.primaryBlue, // [cite: 1712]
              padding: const EdgeInsets.symmetric(
                  horizontal: 32, vertical: 12), // [cite: 1712]
              shape: RoundedRectangleBorder(
                // [cite: 1712]
                borderRadius: BorderRadius.circular(12), // [cite: 1712]
              ),
            ),
            child: isLoading.value // [cite: 1713]
                ? const SizedBox(
                    // [cite: 1714]
                    width: 20, // [cite: 1714]
                    height: 20, // [cite: 1714]
                    child: CircularProgressIndicator(
                      // [cite: 1714]
                      strokeWidth: 2, // [cite: 1714]
                      color: AppColors.textWhite, // [cite: 1715]
                    ),
                  )
                : const Text('Send Reset Link'), // [cite: 1715]
          )),
      cancel: TextButton(
        // [cite: 1715]
        onPressed: () => Get.back(), // [cite: 1715]
        child: const Text('Cancel'), // [cite: 1716]
      ),
    );
  }

  // Continue as Guest
  Future<void> continueAsGuest() async {
    // [cite: 1717]
    try {
      // [cite: 1717]
      isLoading.value = true; // [cite: 1717]

      await _storageService.setLoggedIn(false); // [cite: 1718]
      await _storageService.setUserRole('citizen'); // [cite: 1718]

      Get.offAllNamed(Routes.HOME); // [cite: 1718]

      Get.snackbar(
        // [cite: 1718]
        'Guest Mode', // [cite: 1718]
        'You\'re browsing as a guest.  Sign up to unlock all features!', // [cite: 1718]
        snackPosition: SnackPosition.TOP, // [cite: 1718]
        backgroundColor: AppColors.info, // [cite: 1718]
        colorText: AppColors.textWhite, // [cite: 1718]
        duration: const Duration(seconds: 3), // [cite: 1718]
        margin: const EdgeInsets.all(16), // [cite: 1718]
        borderRadius: 12, // [cite: 1718]
        icon: const Icon(Icons.info_outline,
            color: AppColors.textWhite), // [cite: 1719]
      );
    } finally {
      // [cite: 1719]
      isLoading.value = false; // [cite: 1719]
    }
  }

  // Google Sign In Placeholder
  Future<void> signInWithGoogle() async {
    // [cite: 1720]
    Get.snackbar(
      // [cite: 1720]
      'Coming Soon', // [cite: 1720]
      'Google Sign-In will be available in the next update!', // [cite: 1720]
      snackPosition: SnackPosition.TOP, // [cite: 1720]
      backgroundColor: AppColors.info, // [cite: 1720]
      colorText: AppColors.textWhite, // [cite: 1720]
      duration: const Duration(seconds: 2), // [cite: 1720]
      margin: const EdgeInsets.all(16), // [cite: 1720]
      borderRadius: 12, // [cite: 1720]
    );
  }

  // [MODIFIED] Updated onClose method
  @override
  void onClose() {
    // [cite: 1721]
    // [NEW] Remove listeners *before* disposing the controllers
    emailController.removeListener(_emailListener);
    passwordController.removeListener(_passwordListener);
    nameController.removeListener(_nameListener);
    confirmPasswordController.removeListener(_confirmPasswordListener);

    // [EXISTING] Now it's safe to dispose them
    emailController.dispose(); // [cite: 1721]
    passwordController.dispose(); // [cite: 1721]
    nameController.dispose(); // [cite: 1721]
    confirmPasswordController.dispose(); // [cite: 1721]
    super.onClose(); // [cite: 1721]
  }
}
