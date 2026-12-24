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
import 'package:nepstyles/app/utils/app_date_utils.dart';
import 'package:nepstyles/app/utils/app_form_validator_extension_utils.dart';

class AuthFullRegisterSignupScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AuthFullRegisterSignupScreen> createState() =>
      _AuthFullRegisterSignupScreenState();
}

class _AuthFullRegisterSignupScreenState
    extends State<AuthFullRegisterSignupScreen> {
  final _formKeyForMobileNumAndOtp = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileNumController = TextEditingController();
  final _genderController = TextEditingController();
  final _birthdayController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _selectedGender;
  DateTime? _selectedBirthday;

  bool _isDropdownOpen = false;
  final List<String> _genderOptions = ['Male', 'Female', 'Other'];

  @override
  void dispose() {
    super.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _mobileNumController.dispose();
    _genderController.dispose();
    _birthdayController.dispose();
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

    final dropDownFieldColor = isDark
        ? AppColors.darkBackground
        : AppColors.background;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: AppSizes.space20),

          Form(
            key: _formKeyForMobileNumAndOtp,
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
                      'EMAIL ADDRESS',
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
                        Icons.email_outlined,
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
                        // GENDER DROPDOWN
                        Expanded(
                          child:
                              CustomTextFormFieldAndDropdownAndFilteredWidget<
                                String
                              >(
                                controller: _genderController,
                                keyboardType: TextInputType.text,
                                readOnly: true,
                                showDropdownOnTap: true,
                                dropdownOffset: AppSizes.space40,
                                dropdownBorderColor: fieldEnableBorderColor,
                                dropdownColor: dropDownFieldColor,
                                dropdownItemTextStyle: AppTextStyles
                                    .captionLarge
                                    .copyWith(
                                      color: isDark
                                          ? AppColors.surfaceContainer
                                          : AppColors.burgundy,
                                    ),
                                filterEnabled: false,
                                items: _genderOptions,
                                itemLabel: (item) => item,
                                onSelected: (value) {
                                  setState(() {
                                    _selectedGender = value;
                                  });
                                },
                                validator: (value) => value?.validateGender(),
                                cursorColor: cursorColor,
                                fillColor: fieldColor,
                                prefixIcon: Icon(
                                  Icons.person_outline,
                                  color: iconOfFieldColor,
                                ),
                                suffixIcon: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: iconOfFieldColor,
                                ),

                                hintText: 'Gender',
                                hintColor: hintTextColor,
                                enabledBorderColor: fieldEnableBorderColor,
                                disabledBorderColor: fieldDisableBorderColor,
                                focusedBorderColor: fieldFocusBorderColor,
                                errorBorderColor: AppColors.onErrorContainer,
                                focusedErrorBorderColor:
                                    AppColors.onErrorContainer,
                              ),
                        ),

                        // BIRTHDAY DATE PICKER
                        Expanded(
                          child:
                              CustomTextFormFieldAndDropdownAndFilteredWidget<
                                String
                              >(
                                controller: _birthdayController,
                                readOnly: true,
                                showDropdownOnTap: false,
                                onTap: _selectBirthday,
                                validator: (value) {
                                  if (_selectedBirthday == null) {
                                    return 'Select birthday';
                                  }
                                  return null;
                                },
                                cursorColor: cursorColor,
                                fillColor: fieldColor,
                                prefixIcon: Icon(
                                  Icons.calendar_month_outlined,
                                  color: iconOfFieldColor,
                                ),
                                suffixIcon: Icon(
                                  Icons.arrow_drop_down_rounded,
                                  color: iconOfFieldColor,
                                ),
                                hintText: 'Birthday',
                                hintColor: hintTextColor,
                                enabledBorderColor: fieldEnableBorderColor,
                                disabledBorderColor: fieldDisableBorderColor,
                                focusedBorderColor: fieldFocusBorderColor,
                                errorBorderColor: AppColors.onErrorContainer,
                                focusedErrorBorderColor:
                                    AppColors.onErrorContainer,
                              ),
                        ),
                      ],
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
                      fillColor: fieldColor,
                      cursorColor: cursorColor,
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        color: iconOfFieldColor,
                      ),
                      hintText: 'Minimun 8 characters',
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
                      'CONFIRM PASSWORD',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: textColor,
                        fontWeight: AppTextStyles.semiBold,
                      ),
                    ),
                    CustomTextFormFieldAndDropdownAndFilteredWidget(
                      controller: _passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      validator: (value) =>
                          value?.validateConfirmPassword(value),
                      fillColor: fieldColor,
                      cursorColor: cursorColor,
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        color: iconOfFieldColor,
                      ),
                      hintText: 'Same as above password',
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

  Future<void> _selectBirthday() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: AppDateUtils.today(),
      helpText: 'SELECT YOUR BIRTHDAY',
    );

    if (pickedDate != null) {
      setState(() {
        _selectedBirthday = pickedDate;
        _birthdayController.text = AppDateUtils.format(
          pickedDate,
          separator: '/',
        );
      });
    }
  }

  void _handleSendOTP() {
    if (!_formKeyForMobileNumAndOtp.currentState!.validate()) {}
    // context.go();
  }

  void _handleLoginWithMobileNumAndOTP() {
    if (!_formKeyForMobileNumAndOtp.currentState!.validate()) {}
    // context.go();
  }
}
