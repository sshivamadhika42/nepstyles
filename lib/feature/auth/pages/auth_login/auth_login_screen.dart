import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_images.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/shared/widgets/custom_tab_selector_widget/custom_tab_selector_widget.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';
import 'package:nepstyles/feature/auth/pages/auth_login/auth_login_with_email_password/auth_login_with_email_password_screen.dart';
import 'package:nepstyles/feature/auth/pages/auth_login/auth_login_with_mobile_otp/auth_login_with_mobile_otp_screen.dart';

enum AuthOption { loginWithEmailAndPassword, loginWithNumberAndOtp }

class AuthLoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AuthLoginScreen> createState() => _AuthLoginScreenState();
}

class _AuthLoginScreenState extends State<AuthLoginScreen> {
  AuthOption _selectedTab = AuthOption.loginWithEmailAndPassword;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.warmIvory : AppColors.darkWine;
    final subColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.textSecondary;
    final accent = isDark
        ? AppColors.darkTextPrimary
        : AppColors.darkTextPrimary;
    final mainTabColor = isDark
        ? AppColors.darkCardBorder.withValues(alpha: 0.3)
        : AppColors.darkOnSecondaryContainer;
    final selectedTabColor = isDark
        ? AppColors.darkBackground
        : AppColors.burgundy;
    final mainTabBorderColor = isDark
        ? AppColors.roseGold.withValues(alpha: 0.3)
        : AppColors.burgundy.withValues(alpha: 0.3);

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.horizontalPadding,
          vertical: AppSizes.verticalPadding,
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  height: AppSizes.imageLarge.h,
                  width: AppSizes.imageLarge,
                  fit: BoxFit.contain,

                  isDark ? AppImages.logoDark : AppImages.logoLight,
                ),

                if (_selectedTab == AuthOption.loginWithEmailAndPassword) ...[
                  Text(
                    'Welcome Back',
                    style: AppTextStyles.displayMedium.copyWith(
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: AppSizes.space4),

                  Text(
                    'SignIn with email and password.',
                    style: AppTextStyles.bodyMedium.copyWith(color: subColor),
                  ),
                ] else ...[
                  Text(
                    'Welcome Back',
                    style: AppTextStyles.displayMedium.copyWith(
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: AppSizes.space4),

                  Text(
                    'SignIn with mobile number and otp.',
                    style: AppTextStyles.bodyMedium.copyWith(color: subColor),
                  ),
                ],

                SizedBox(height: AppSizes.space20),

                CustomTabSelectorWidget<AuthOption>(
                  // padding: EdgeInsets.symmetric(
                  //   vertical: AppSizes.verticalPadding,
                  // ),
                  items: AuthOption.values,

                  selectedItem: _selectedTab,

                  // TAB LABEL
                  labelBuilder: (AuthOption item) {
                    switch (item) {
                      case AuthOption.loginWithEmailAndPassword:
                        return 'Email';

                      case AuthOption.loginWithNumberAndOtp:
                        return 'Mobile OTP';
                    }
                  },

                  // TAB CHANGE
                  onChanged: (AuthOption value) {
                    setState(() {
                      _selectedTab = value;
                    });
                  },

                  tabPadding: EdgeInsets.symmetric(
                    horizontal: AppSizes.p32,
                    vertical: AppSizes.p6,
                  ),

                  mainContainerPadding: EdgeInsets.symmetric(
                    horizontal: AppSizes.p6,
                    vertical: AppSizes.p4,
                  ),

                  // // SHAPE
                  borderRadius: AppSizes.radius18,
                  borderColor: Colors.transparent,
                  mainContainerBorderColor: mainTabBorderColor,

                  // // TEXT
                  textColor: textColor,
                  selectedTextColor: accent,
                  selectedFontWeight: AppTextStyles.extraXBold,
                  unselectedFontWeight: AppTextStyles.extraXBold,

                  // // ICON
                  iconBuilder: (AuthOption item) {
                    switch (item) {
                      case AuthOption.loginWithEmailAndPassword:
                        return Icons.email_outlined;

                      case AuthOption.loginWithNumberAndOtp:
                        return Icons.call_outlined;
                    }
                  },
                  iconSize: AppSizes.icon20,
                  iconColor: textColor,
                  selectedIconColor: accent,
                  iconTextSpacing: AppSizes.space8,

                  // // COLORS
                  backgroundColor: Colors.transparent,
                  mainContainerColors: mainTabColor,

                  mainContainerBorderRadius: AppSizes.radius24,

                  selectedBackgroundColor: selectedTabColor,
                ),

                _buildSelectedContent(isDark),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // BUILD TAB  SELECTED CONTENT
  Widget _buildSelectedContent(bool isDark) {
    switch (_selectedTab) {
      case AuthOption.loginWithEmailAndPassword:
        return AuthLoginWithEmailPasswordScreen();

      case AuthOption.loginWithNumberAndOtp:
        return AuthLoginWithMobileOtpScreen();
    }
  }
}
