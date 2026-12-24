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

class AuthQuickOtpSignupScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AuthQuickOtpSignupScreen> createState() =>
      _AuthQuickOtpSignupScreenState();
}

class _AuthQuickOtpSignupScreenState extends State<AuthQuickOtpSignupScreen> {
  final _formKeyMobileNumAndOTP = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _mobileNumController = TextEditingController();
  final _otpController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _fullNameController.dispose();
    _mobileNumController.dispose();
    _otpController.dispose();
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
        ? AppColors.darkGold
        : AppColors.burgundy;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: AppSizes.space20),

          Form(
            key: _formKeyMobileNumAndOTP,
            child: Column(
              spacing: AppSizes.space4,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  spacing: AppSizes.space4,
                  children: [
                    Text(
                      'FULL NAME',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: textColor,
                        fontWeight: AppTextStyles.semiBold,
                      ),
                    ),
                    CustomTextFormFieldAndDropdownAndFilteredWidget(
                      controller: _fullNameController,
                      keyboardType: TextInputType.name,
                      validator: (value) => value?.validateFullName(),
                      fillColor: fieldColor,
                      cursorColor: cursorColor,
                      prefixIcon: Icon(
                        Icons.person_2_outlined,
                        color: iconOfFieldColor,
                      ),
                      hintText: 'Shivam Mandal',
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
                      'MOBILE NUMBER',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: textColor,
                        fontWeight: AppTextStyles.semiBold,
                      ),
                    ),
                    CustomTextFormFieldAndDropdownAndFilteredWidget(
                      controller: _mobileNumController,
                      keyboardType: TextInputType.numberWithOptions(),
                      validator: (value) => value?.validateMobileNumber(),
                      fillColor: fieldColor,
                      cursorColor: cursorColor,
                      prefixIcon: Icon(
                        Icons.call_outlined,
                        color: iconOfFieldColor,
                      ),
                      hintText: '980000000',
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
                      '6-digit OTP',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: textColor,
                        fontWeight: AppTextStyles.semiBold,
                      ),
                    ),
                    Row(
                      spacing: AppSizes.space8,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child:
                              CustomTextFormFieldAndDropdownAndFilteredWidget(
                                controller: _otpController,
                                keyboardType: TextInputType.number,
                                validator: (value) => value?.validateOtp(),
                                cursorColor: cursorColor,
                                cursorErrorColor: cursorColor,
                                fillColor: fieldColor,
                                prefixIcon: Icon(
                                  Icons.key_outlined,
                                  color: iconOfFieldColor,
                                ),
                                hintText: '123456',
                                hintColor: hintTextColor,
                                enabledBorderColor: fieldEnableBorderColor,
                                disabledBorderColor: fieldDisableBorderColor,
                                focusedBorderColor: fieldFocusBorderColor,
                                errorBorderColor: AppColors.onErrorContainer,
                                focusedErrorBorderColor:
                                    AppColors.onErrorContainer,
                              ),
                        ),

                        SizedBox(
                          width: AppSizes.w100,
                          height: AppSizes.h44 - AppSizes.h2,
                          child: OutlinedButton(
                            onPressed: _handleSendOTP,

                            style: AppTheme.light.outlinedButtonTheme.style
                                ?.copyWith(
                                  minimumSize: WidgetStatePropertyAll(
                                    Size.zero,
                                  ),
                                  padding: WidgetStatePropertyAll(
                                    EdgeInsets.zero,
                                  ),
                                  elevation: WidgetStatePropertyAll(0),
                                  overlayColor: WidgetStatePropertyAll(
                                    Colors.transparent,
                                  ),
                                  backgroundColor: WidgetStatePropertyAll(
                                    isDark
                                        ? AppColors.darkCardBorder.withValues(
                                            alpha: 0.3,
                                          )
                                        : AppColors.darkOnSecondaryContainer,
                                  ),

                                  side: WidgetStatePropertyAll(
                                    BorderSide(
                                      color: fieldEnableBorderColor,
                                      width: AppSizes.w1,
                                    ),
                                  ),
                                  shape: WidgetStatePropertyAll(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        AppSizes.radius14,
                                      ),

                                      // style: OutlinedButton.styleFrom(
                                      //   minimumSize: Size.zero,
                                      //   padding: EdgeInsets.zero,
                                      //   foregroundColor: fieldFocusBorderColor,
                                      //   side: BorderSide(
                                      //     color: fieldFocusBorderColor,
                                      //     width: AppSizes.w1,
                                      //   ),
                                      //   shape: RoundedRectangleBorder(
                                      //     borderRadius: BorderRadius.circular(
                                      //       AppSizes.radius14,
                                      //     ),
                                      //   ),
                                      // ),
                                    ),
                                  ),
                                ),

                            child: Text(
                              'SEND OTP',
                              style: AppTextStyles.buttonSmall.copyWith(
                                color: fieldFocusBorderColor,
                                fontWeight: AppTextStyles.extraXBold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: AppSizes.space12),

                ElevatedButton(
                  // onPressed: isLoginLoading ? null : _handleLogin,
                  onPressed: _handleLoginWithMobileNumAndOTP,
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
                text: 'Already have an account?',
                actionText: 'Sign in',

                onAction: () {
                  context.push(AppRoutes.authLoginScreen);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleSendOTP() {
    if (!_formKeyMobileNumAndOTP.currentState!.validate()) {}
    // context.go();
  }

  void _handleLoginWithMobileNumAndOTP() {
    if (!_formKeyMobileNumAndOTP.currentState!.validate()) {}
    // context.go();
  }
}
