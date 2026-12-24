import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/routes/app_routes.dart';
import 'package:nepstyles/app/shared/widgets/custom_auth_footer_text_widget/custom_auth_footer_text_widget.dart';
import 'package:nepstyles/app/shared/widgets/custom_divider_widget/custom_divider_widget.dart';
import 'package:nepstyles/app/shared/widgets/custom_text_form_field_and_dropdown_and_filtered_widget/custom_text_form_field_and_dropdown_and_filtered_widget.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';
import 'package:nepstyles/app/theme/app_theme.dart';
import 'package:nepstyles/app/utils/app_form_validator_extension_utils.dart';

class AuthLoginWithEmailPasswordScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AuthLoginWithEmailPasswordScreen> createState() =>
      _AuthLoginWithEmailPasswordScreenState();
}

class _AuthLoginWithEmailPasswordScreenState
    extends State<AuthLoginWithEmailPasswordScreen> {
  final _formKeyForEmailAndPassword = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = true;

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final textColor = isDark ? AppColors.warmIvory : AppColors.darkWine;

    final cursorColor = isDark
        ? AppColors.darkGold.withValues(alpha: 0.7)
        : AppColors.burgundy;

    final fieldColor = isDark
        ? AppColors.darkCardBorder.withValues(alpha: 0.3)
        // : AppColors.cardBorder;
        : Colors.transparent;

    final hintTextColor = isDark
        ? AppColors.darkOnSurfaceVariant.withValues(alpha: 0.5)
        : AppColors.onSurfaceVariant.withValues(alpha: 0.5);

    final iconOfFieldColor = isDark
        ? AppColors.darkOnSurfaceVariant.withValues(alpha: 0.5)
        : AppColors.onSurfaceVariant.withValues(alpha: 0.5);

    final fieldEnableBorderColor = isDark
        ? AppColors.darkCardBorder
        : AppColors.darkGold;

    final fieldDisableBorderColor = isDark
        ? AppColors.darkCardBorder
        : AppColors.darkGold.withValues(alpha: 0.7);

    final fieldFocusBorderColor = isDark
        ? AppColors.darkGold.withValues(alpha: 0.7)
        : AppColors.burgundy;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: AppSizes.space20),
          Form(
            key: _formKeyForEmailAndPassword,
            child: Column(
              spacing: AppSizes.space4,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  spacing: AppSizes.space4,
                  children: [
                    Text(
                      'EMAIL',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: textColor,
                        fontWeight: AppTextStyles.semiBold,
                      ),
                    ),
                    CustomTextFormFieldAndDropdownAndFilteredWidget(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) => value?.validateEmail(),
                      fillColor: fieldColor,
                      cursorColor: cursorColor,
                      prefixIcon: Icon(
                        Icons.mail_outline_sharp,
                        color: iconOfFieldColor,
                      ),
                      hintText: 'youremail@example.com',
                      hintColor: hintTextColor,
                      enabledBorderColor: fieldEnableBorderColor,
                      disabledBorderColor: fieldDisableBorderColor,
                      focusedBorderColor: fieldFocusBorderColor,
                      errorBorderColor: AppColors.onErrorContainer,
                      focusedErrorBorderColor: AppColors.onErrorContainer,
                    ),
                  ],
                ),

                SizedBox(height: AppSizes.space12),

                Column(
                  crossAxisAlignment: .start,
                  spacing: AppSizes.space4,
                  children: [
                    Text(
                      'PASSWORD',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: textColor,
                        fontWeight: AppTextStyles.semiBold,
                      ),
                    ),
                    CustomTextFormFieldAndDropdownAndFilteredWidget(
                      controller: _passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      validator: (value) => value?.validatePassword(),
                      cursorColor: cursorColor,
                      cursorErrorColor: cursorColor,
                      fillColor: fieldColor,
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        color: iconOfFieldColor,
                      ),
                      obscureText: !_isPasswordVisible,
                      suffixIcon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: iconOfFieldColor,
                      ),
                      onSuffixPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                      hintText: 'Enter your password',
                      hintColor: hintTextColor,
                      enabledBorderColor: fieldEnableBorderColor,
                      disabledBorderColor: fieldDisableBorderColor,
                      focusedBorderColor: fieldFocusBorderColor,
                      errorBorderColor: AppColors.onErrorContainer,
                      focusedErrorBorderColor: AppColors.onErrorContainer,
                    ),
                  ],
                ),

                SizedBox(height: AppSizes.space12),

                ElevatedButton(
                  // onPressed: isLoginLoading ? null : _handleLogin,
                  onPressed: _handleLoginWithEmailAndPassword,
                  // onPressed: () {},

                  style: AppTheme.light.elevatedButtonTheme.style?.copyWith(
                    elevation: WidgetStatePropertyAll(0),
                    overlayColor: WidgetStatePropertyAll(Colors.transparent),
                  ),
                  child:
                      //  isLoginLoading
                      // ?
                      //  SizedBox(
                      //     width: AppSizes.w24,
                      //     height: AppSizes.h24,
                      //     child: CircularProgressIndicator(
                      //       strokeWidth: 3.w,
                      //       color: AppColors.black.withValues(alpha: 0.3),
                      //     ),
                      //   )
                      // :
                      Text('SIGN IN', style: AppTextStyles.buttonLarge),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSizes.space20),

          Column(
            children: [
              CustomDividerWidget(
                middle: Icon(
                  Icons.star,
                  color: isDark ? AppColors.roseGold : AppColors.gold,
                ),
                leftIndent: AppSizes.w80,
                rightEndIndent: AppSizes.w80,
                dividerColor: isDark ? AppColors.roseGold : AppColors.gold,
              ),

              SizedBox(height: AppSizes.space20),

              CustomAuthFooterTextWidget(
                text: "Don't have an account?",
                actionText: ' Create One',

                onAction: () {
                  context.push(AppRoutes.authSignupScreen);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleLoginWithEmailAndPassword() {
    if (!_formKeyForEmailAndPassword.currentState!.validate()) {}
    // context.go();
  }
}
