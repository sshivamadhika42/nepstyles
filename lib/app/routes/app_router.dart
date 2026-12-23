import 'package:go_router/go_router.dart';
import 'package:nepstyles/app/routes/app_routes.dart';
import 'package:nepstyles/app/shared/widgets/custom_app_snackbar_widget/custom_app_snackbar_service.dart';
import 'package:nepstyles/feature/onboarding/onboarding_screen.dart';
import 'package:nepstyles/feature/splash/splash_screen.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: CustomAppSnackbarService.navigatorKey,

    initialLocation: AppRoutes.splashScreen,

    routes: [
      // SPLASH
      GoRoute(
        path: AppRoutes.splashScreen,
        name: '/splashScreen',
        builder: (context, state) => const SplashScreen(),
      ),

      // // ONBOARDING SCREEN
      GoRoute(
        path: AppRoutes.onboardingScreen,
        name: '/onboardingScreen',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // // LOGIN SCREEN
      // GoRoute(
      //   path: AppRoutes.loginScreen,
      //   name: '/loginScreen',
      //   builder: (context, state) => const LoginScreen(),
      // ),

      // // MAIN NAVIGATION BAR SCREEN
      // GoRoute(
      //   path: AppRoutes.bottomNavBarScreen,
      //   name: '/bottomNavBarScreen',
      //   builder: (context, state) => const MainNavigationScreen(),
      // ),
    ],
  );
}
