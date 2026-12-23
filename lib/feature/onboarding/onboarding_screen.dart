import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_images.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';
import 'package:nepstyles/app/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _pages = [
    (
      image: AppImages.logoDark,
      title: 'Style that feels like you',
      text: 'Curated fashion for every day and every celebration.',
    ),
    (
      image: AppImages.logoDark,
      title: 'From wishlist to wardrobe',
      text: 'Save the pieces you love and shop when you are ready.',
    ),
  ];

  final _controller = PageController();
  Timer? _timer;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  // Har 3.5 second mein agli slide
  void _startAutoSlide() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 3500), (_) {
      _goTo((_page + 1) % _pages.length);
    });
  }

  void _goTo(int page) {
    if (!_controller.hasClients) return;
    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  // void _goToLogin() {
  //   _timer?.cancel();
  //   // context.go('/login'); // apna login route yahan likhein
  // }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.warmIvory : AppColors.darkWine;
    final subColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.textSecondary;
    final accent = isDark ? AppColors.roseGold : AppColors.burgundy;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: AppSizes.h16),
            Image.asset(
              isDark ? AppImages.logoDark : AppImages.logoLight,
              height: AppSizes.imageSmall,
            ),

            // SLIDES: swipe + auto
            Expanded(
              child: Listener(
                // ungli rakhne par auto slide ruk jaata hai
                onPointerDown: (_) => _timer?.cancel(),
                onPointerUp: (_) => _startAutoSlide(),
                onPointerCancel: (_) => _startAutoSlide(),
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (i) => setState(() => _page = i),
                  itemBuilder: (context, i) {
                    final page = _pages[i];
                    return Padding(
                      padding: EdgeInsets.fromLTRB(
                        AppSizes.p32,
                        AppSizes.p16,
                        AppSizes.p32,
                        0,
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.asset(page.image, fit: BoxFit.contain),
                          ),
                          SizedBox(height: AppSizes.space16),
                          Text(
                            page.title,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.headlineMedium.copyWith(
                              color: textColor,
                            ),
                          ),
                          SizedBox(height: AppSizes.space8),
                          Text(
                            page.text,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.captionLarge.copyWith(
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            SizedBox(height: AppSizes.space12),

            // DOTS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (i) {
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    _goTo(i);
                    _startAutoSlide();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: i == _page ? AppSizes.h24 : 8,
                      height: AppSizes.h6,
                      decoration: BoxDecoration(
                        color: i == _page
                            ? accent
                            : accent.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(AppSizes.radius4),
                      ),
                    ),
                  ),
                );
              }),
            ),

            // BUTTON
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSizes.p24,
                AppSizes.p16,
                AppSizes.p24,
                AppSizes.p24,
              ),
              child: ElevatedButton(
                onPressed: () {},
                style: AppTheme.light.elevatedButtonTheme.style?.copyWith(
                  elevation: WidgetStatePropertyAll(0),
                  backgroundColor: WidgetStatePropertyAll(accent),
                  foregroundColor: WidgetStatePropertyAll(
                    isDark ? AppColors.darkWine : AppColors.white,
                  ),
                  overlayColor: WidgetStatePropertyAll(Colors.transparent),
                ),

                child: Text(
                  'GET STARTED',
                  style: AppTextStyles.buttonLarge.copyWith(
                    color: textColor,
                    fontWeight: AppTextStyles.extraBold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
