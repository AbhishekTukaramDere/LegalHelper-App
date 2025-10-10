import 'package:get/get.dart';

// Views
import '../features/splash/views/splash_screen.dart';
import '../features/onboarding/views/onboarding_screen.dart';
import '../features/language_selection/views/language_selection_screen.dart';
import '../features/role_selection/views/role_selection_screen.dart';
import '../features/authentication/views/login_screen.dart';
import '../features/authentication/views/register_screen.dart';
import '../features/home/views/home_wrapper.dart';
import '../features/ai_chat/views/ai_chat_screen.dart';
import '../features/law_library/views/law_library_screen.dart';
import '../features/documents/views/documents_screen.dart';
import '../features/lawyer_directory/views/lawyer_directory_screen.dart';
import '../features/calendar/views/calendar_screen.dart';
import '../features/billing/views/billing_screen.dart';
import '../features/internships/views/internships_screen.dart';
import '../features/profile/views/profile_screen.dart';
import '../features/settings/views/settings_screen.dart';

// Controllers
import '../features/splash/controllers/splash_controller.dart';
import '../features/onboarding/controllers/onboarding_controller.dart';
import '../features/language_selection/controllers/language_controller.dart';
import '../features/role_selection/controllers/role_selection_controller.dart';
import '../features/authentication/controllers/auth_controller.dart';
import '../features/home/controllers/citizen_home_controller.dart';
import '../features/home/controllers/lawyer_home_controller.dart';
import '../features/home/controllers/student_home_controller.dart';
import '../features/ai_chat/controllers/ai_chat_controller.dart';
import '../features/law_library/controllers/law_library_controller.dart';
import '../features/documents/controllers/documents_controller.dart';
import '../features/lawyer_directory/controllers/lawyer_directory_controller.dart';
import '../features/calendar/controllers/calendar_controller.dart';
import '../features/billing/controllers/billing_controller.dart';
import '../features/internships/controllers/internships_controller.dart';
import '../features/profile/controllers/profile_controller.dart';
import '../features/settings/controllers/settings_controller.dart';

// Repositories (if needed for auth routes)
import '../data/repositories/auth_repository.dart';

import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashScreen(),
      binding: BindingsBuilder(() => Get.put(SplashController())),
    ),

    GetPage(
      name: Routes.ONBOARDING,
      page: () => const OnboardingScreen(),
      binding: BindingsBuilder(() => Get.put(OnboardingController())),
    ),

    GetPage(
      name: Routes.LANGUAGE_SELECTION,
      page: () => const LanguageSelectionScreen(),
      binding: BindingsBuilder(() => Get.put(LanguageController())),
    ),

    GetPage(
      name: Routes.ROLE_SELECTION,
      page: () => const RoleSelectionScreen(),
      binding: BindingsBuilder(() => Get.put(RoleSelectionController())),
    ),

    // Auth
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<AuthRepository>()) {
          Get.put(AuthRepository());
        }
        Get.put(AuthController());
      }),
    ),
    GetPage(
      name: Routes.REGISTER,
      page: () => const RegisterScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<AuthRepository>()) {
          Get.put(AuthRepository());
        }
        Get.put(AuthController());
      }),
    ),

    // Home wrapper (role-based)
    GetPage(
      name: Routes.HOME,
      page: () => const HomeWrapper(),
      binding: BindingsBuilder(() {
        Get.put(CitizenHomeController());
        Get.put(LawyerHomeController());
        Get.put(StudentHomeController());
      }),
    ),

    // Features
    GetPage(
      name: Routes.AI_CHAT,
      page: () => const AIChatScreen(),
      binding: BindingsBuilder(() => Get.put(AIChatController())),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.LAW_LIBRARY,
      page: () => const LawLibraryScreen(),
      binding: BindingsBuilder(() => Get.put(LawLibraryController())),
    ),
    GetPage(
      name: Routes.DOCUMENTS,
      page: () => const DocumentsScreen(),
      binding: BindingsBuilder(() => Get.put(DocumentsController())),
    ),
    GetPage(
      name: Routes.LAWYER_DIRECTORY,
      page: () => const LawyerDirectoryScreen(),
      binding: BindingsBuilder(() => Get.put(LawyerDirectoryController())),
    ),
    GetPage(
      name: Routes.CALENDAR,
      page: () => const CalendarScreen(),
      binding: BindingsBuilder(() => Get.put(CalendarController())),
    ),
    GetPage(
      name: Routes.BILLING,
      page: () => const BillingScreen(),
      binding: BindingsBuilder(() => Get.put(BillingController())),
    ),
    GetPage(
      name: Routes.INTERNSHIPS,
      page: () => const InternshipsScreen(),
      binding: BindingsBuilder(() => Get.put(InternshipsController())),
    ),

    // Profile (fixed binding)
    GetPage(
      name: Routes.PROFILE,
      page: () => const ProfileScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<ProfileController>()) {
          Get.put(ProfileController());
        }
      }),
    ),

    // Settings
    GetPage(
      name: Routes.SETTINGS,
      page: () => const SettingsScreen(),
      binding: BindingsBuilder(() => Get.put(SettingsController())),
    ),
  ];
}
