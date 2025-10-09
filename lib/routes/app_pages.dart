import 'package:get/get.dart';
import '../features/splash/views/splash_screen.dart';
import '../features/splash/controllers/splash_controller.dart';
import '../features/onboarding/views/onboarding_screen.dart';
import '../features/onboarding/controllers/onboarding_controller.dart';
import '../features/authentication/views/login_screen.dart';
import '../features/authentication/views/register_screen.dart';
import '../features/authentication/controllers/auth_controller.dart';
import '../features/language_selection/views/language_selection_screen.dart';
import '../features/language_selection/controllers/language_controller.dart';
import '../features/home/views/home_page.dart';
import '../features/home/controllers/home_controller.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashScreen(),
      binding: BindingsBuilder(() {
        Get.put(SplashController());
      }),
    ),
    GetPage(
      name: Routes.ONBOARDING,
      page: () => const OnboardingScreen(),
      binding: BindingsBuilder(() {
        Get.put(OnboardingController());
      }),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginScreen(),
      binding: BindingsBuilder(() {
        Get.put(AuthController()); // <--- here
      }),
    ),

    GetPage(
      name: Routes.REGISTER,
      page: () => const RegisterScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AuthController());
      }),
    ),
    GetPage(
      name: Routes.LANGUAGE_SELECTION,
      page: () => const LanguageSelectionScreen(),
      binding: BindingsBuilder(() {
        Get.put(LanguageController());
      }),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const HomePage(),
      binding: BindingsBuilder(() {
        Get.put(HomeController());
      }),
    ),
  ];
}
