// lib/routes/app_pages.dart
import 'package:get/get.dart';
import 'package:legal_helper/core/services/image_service.dart';
import 'package:legal_helper/features/billing/views/add_client_screen.dart'; // Import Add Client Screen
import 'package:legal_helper/features/billing/views/add_invoice_screen.dart'; // Import Add Invoice Screen
import 'package:legal_helper/features/billing/views/add_payment_screen.dart';
import 'package:legal_helper/features/billing/views/client_detail_screen.dart'; // Import Client Detail Screen
import 'package:legal_helper/features/billing/views/invoice_detail_screen.dart'; // Import Invoice Detail Screen
import 'package:legal_helper/features/info/views/about_page.dart';
import 'package:legal_helper/features/info/views/faqs_page.dart';
import 'package:legal_helper/features/info/views/privacy_policy_page.dart';
import 'package:legal_helper/features/know_my_rights/controllers/know_my_rights_controller.dart';
import 'package:legal_helper/features/know_my_rights/views/know_my_rights_screen.dart';
import 'package:legal_helper/features/language_selection/controllers/language_controller.dart';
import 'package:legal_helper/features/law_library/views/law_detail_screen.dart';
import 'package:legal_helper/features/lawyer_directory/controllers/lawyer_profile_controller.dart';
import 'package:legal_helper/features/lawyer_directory/views/lawyer_profile_screen.dart';
import 'package:legal_helper/features/notifications/views/notification_screen.dart';
import 'package:legal_helper/features/post_opportunity/controllers/post_opportunity_controller.dart';
import 'package:legal_helper/features/post_opportunity/views/post_opportunity_screen.dart';
import 'package:legal_helper/features/role_selection/controllers/role_selection_controller.dart';
// Views
import '../features/splash/views/splash_screen.dart';
import '../features/onboarding/views/onboarding_screen.dart';
import '../features/language_selection/views/language_selection_screen.dart';
import '../features/role_selection/views/role_selection_screen.dart';
import '../features/authentication/views/login_screen.dart';
import '../features/authentication/views/register_screen.dart';
import '../features/home/views/citizen_home_screen.dart';
import '../features/home/views/student_home_screen.dart';
import '../features/home/views/lawyer_home_screen.dart';
import '../features/ai_chat/views/ai_chat_screen.dart';
import '../features/law_library/views/law_library_screen.dart';
import '../features/documents/views/documents_screen.dart';
import '../features/lawyer_directory/views/lawyer_directory_screen.dart';
import '../features/calendar/views/calendar_screen.dart';
import '../features/billing/views/billing_screen.dart';
import '../features/internships/views/internships_screen.dart';
import '../features/profile/views/profile_screen.dart';

import '../features/profile/views/edit_profile_screen.dart';
import '../features/settings/views/settings_screen.dart';
// Import Quiz Pages
import '../features/quiz/views/quiz_home_screen.dart';
import '../features/quiz/views/quiz_test_list_screen.dart';
import '../features/quiz/views/quiz_test_screen.dart';
import '../features/quiz/views/quiz_result_screen.dart';
// Import News Pages
import '../features/news/views/news_screen.dart';
import '../features/news/views/news_detail_screen.dart';
// Controllers
import '../features/splash/controllers/splash_controller.dart';
import '../features/onboarding/controllers/onboarding_controller.dart';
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
// *** ADD THIS IMPORT ***
import '../features/profile/controllers/edit_profile_controller.dart';
import '../features/settings/controllers/settings_controller.dart';
import '../features/quiz/controllers/quiz_controller.dart';
import '../features/news/controllers/news_controller.dart';
// Repositories
import '../data/repositories/auth_repository.dart';

import 'app_routes.dart';

class BillingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BillingController>(() => BillingController(), fenix: true);
  }
}

class AppPages {
  static const INITIAL = Routes.SPLASH;
  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => SplashController())),
    ),
    GetPage(
      name: Routes.ONBOARDING,
      page: () => const OnboardingScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => OnboardingController())),
    ),
    GetPage(
      name: Routes.LANGUAGE_SELECTION,
      page: () => const LanguageSelectionScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LanguageController())),
    ),
    GetPage(
      name: Routes.ROLE_SELECTION,
      page: () => const RoleSelectionScreen(),
      binding:
          BindingsBuilder(() => Get.lazyPut(() => RoleSelectionController())),
    ),
    // Auth
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AuthRepository(), fenix: true);
        Get.lazyPut(() => AuthController());
      }),
    ),
    GetPage(
      name: Routes.REGISTER,
      page: () => const RegisterScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AuthRepository(), fenix: true);
        Get.lazyPut(() => AuthController());
      }),
    ),

    // --- Role-Based Home Screens ---
    // Ensure NewsController is available for relevant home screens
    GetPage(
      name: Routes.CITIZEN_HOME,
      page: () => const CitizenHomeScreen(),
      bindings: [
        BindingsBuilder(() => Get.lazyPut(() => CitizenHomeController())),
        BindingsBuilder(() => Get.lazyPut(() => NewsController(), fenix: true)),
      ],
    ),
    GetPage(
      name: Routes.STUDENT_HOME,
      page: () => const StudentHomeScreen(),
      bindings: [
        BindingsBuilder(() => Get.lazyPut(() => StudentHomeController())),
        BindingsBuilder(() => Get.lazyPut(() => NewsController(), fenix: true)),
      ],
    ),
    GetPage(
      name: Routes.LAWYER_HOME,
      page: () => const LawyerHomeScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LawyerHomeController())),
    ),

    // --- Common Features ---
    GetPage(
      name: Routes.AI_CHAT,
      page: () => const AIChatScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => AIChatController())),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.LAW_LIBRARY,
      page: () => const LawLibraryScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LawLibraryController())),
    ),
    GetPage(
      name: Routes.LAW_DETAIL,
      page: () => const LawDetailScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Routes.DOCUMENTS,
      page: () => const DocumentsScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => DocumentsController())),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Routes.LAWYER_DIRECTORY,
      page: () => const LawyerDirectoryScreen(),
      binding:
          BindingsBuilder(() => Get.lazyPut(() => LawyerDirectoryController())),
    ),
    GetPage(
      name: Routes.LAWYER_PROFILE,
      page: () => const LawyerProfileScreen(),
      binding:
          BindingsBuilder(() => Get.lazyPut(() => LawyerProfileController())),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.KNOW_YOUR_RIGHTS,
      page: () => const KnowMyRightsScreen(),
      binding:
          BindingsBuilder(() => Get.lazyPut(() => KnowMyRightsController())),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Routes.NEWS,
      page: () => const NewsScreen(),
      binding: BindingsBuilder(
          () => Get.lazyPut(() => NewsController(), fenix: true)),
    ),
    GetPage(
      name: Routes.NEWS_DETAIL,
      page: () => const NewsDetailScreen(),
    ),
    GetPage(
      name: Routes.NOTIFICATIONS,
      page: () => NotificationScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.PROFILE,
      page: () => const ProfileScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ProfileController())),
    ),
    // *** ADD THIS NEW GetPage ***

    GetPage(
      name: Routes.EDIT_PROFILE,
      page: () => const EditProfileScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => EditProfileController());
        // Add the ImageService
        Get.lazyPut(() => ImageService());
      }),
    ),
    // *** END OF ADDITION ***
    GetPage(
      name: Routes.SETTINGS,
      page: () => const SettingsScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => SettingsController())),
    ),
    GetPage(name: Routes.ABOUT, page: () => const AboutPage()),
    GetPage(name: Routes.PRIVACY_POLICY, page: () => const PrivacyPolicyPage()),
    GetPage(name: Routes.FAQS, page: () => const FaqsPage()),

    // --- Lawyer/Citizen Features ---
    GetPage(
      name: Routes.POST_OPPORTUNITY,
      page: () => const PostOpportunityScreen(),
      binding:
          BindingsBuilder(() => Get.lazyPut(() => PostOpportunityController())),
      transition: Transition.downToUp,
    ),

    // --- Student/Citizen Features ---
    GetPage(
      name: Routes.INTERNSHIPS,
      page: () => const InternshipsScreen(),
      binding:
          BindingsBuilder(() => Get.lazyPut(() => InternshipsController())),
    ),
    GetPage(
      name: Routes.QUIZ_HOME,
      page: () => const QuizHomeScreen(),
      binding: BindingsBuilder(
          () => Get.lazyPut(() => QuizController(), fenix: true)),
    ),
    GetPage(
      name: Routes.QUIZ_TEST_LIST,
      page: () => const QuizTestListScreen(),
      // Uses the same QuizController instance
    ),
    GetPage(
      name: Routes.QUIZ_TEST,
      page: () => const QuizTestScreen(),
      // Uses the same QuizController instance
    ),
    GetPage(
      name: Routes.QUIZ_RESULT,
      page: () => const QuizResultScreen(),
      // Uses the same QuizController instance
    ),

    // --- Lawyer Features ---
    GetPage(
      name: Routes.CALENDAR,
      page: () => const CalendarScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => CalendarController())),
    ),

    GetPage(
      name: Routes.BILLING,
      page: () => const BillingScreen(),
      binding: BillingBinding(), // Use the dedicated binding
    ),
    GetPage(
      name: Routes.BILLING_ADD_CLIENT,
      page: () => const AddClientScreen(),
      binding: BillingBinding(), // Use the dedicated binding
    ),
    GetPage(
      name: Routes.BILLING_ADD_INVOICE,
      page: () => const AddInvoiceScreen(),
      binding: BillingBinding(), // Use the dedicated binding
    ),
    GetPage(
      name: Routes.BILLING_CLIENT_DETAIL,
      page: () => const ClientDetailScreen(),
      binding: BillingBinding(), // Use the dedicated binding
    ),
    GetPage(
      name: Routes.BILLING_INVOICE_DETAIL,
      page: () => const InvoiceDetailScreen(),
      binding: BillingBinding(), // Use the dedicated binding
    ),
    GetPage(
      name: Routes.BILLING_ADD_PAYMENT,
      page: () => const AddPaymentScreen(),
      binding: BillingBinding(), // Use the dedicated binding
    ),
  ];
}
