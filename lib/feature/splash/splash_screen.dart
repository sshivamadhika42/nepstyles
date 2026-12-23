import 'dart:async';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_images.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/routes/app_routes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _splashController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    _initializeAnimations();

    _splashController.forward();

    _navigationTimer = Timer(const Duration(seconds: 3), _checkAuthentication);
  }

  // INITIALIZE ANIMATIONS
  void _initializeAnimations() {
    _splashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _splashController,
      curve: Curves.easeOut,
    );

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _splashController, curve: Curves.easeOutBack),
    );
  }

  // CHECK USER AUTHENTICATION
  Future<void> _checkAuthentication() async {
    if (!mounted) return;

      context.go(AppRoutes.onboardingScreen);


    // try {
    //   final isLoggedIn = await TokenStorage.instance.hasAccessToken();

    //   if (!mounted) return;

    //   if (isLoggedIn) {
    //     // context.go(AppRoutes.bottomNavBarScreen);
    //   } else {
    //     // context.go(AppRoutes.onboardingScreen);
    //   }
    // } catch (e) {
    //   if (!mounted) return;

    //   // context.go(AppRoutes.onboardingScreen);
    // }
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _splashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // THEME COLORS
    final backgroundColor = isDark
        ? AppColors.darkBackground
        : AppColors.background;

    final nameColor = isDark ? AppColors.warmIvory : AppColors.burgundy;

    // IMAGES FOR SPLASH
    final splashImage = isDark ? AppImages.logoDark : AppImages.logoLight;

    final logoSize = AppSizes.logoXXXLarge.w.clamp(250.0.h, 300.0.w);
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // BRAND LOGO
                Image.asset(
                  splashImage,
                  width: logoSize,
                  height: logoSize,

                  fit: BoxFit.contain,
                ),

                // BRAND NAME
                Text(
                  'NepStyles',
                  style: AppTextStyles.displayLarge.copyWith(
                    color: nameColor,
                    fontWeight: AppTextStyles.bold,
                  ),
                ),

                const SizedBox(height: 14),

                // ROSE GOLD LINE
                Container(
                  width: AppSizes.w72,
                  height: AppSizes.thickStroke,
                  color: AppColors.roseGold,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
