import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';


class AppTextStyles {
  AppTextStyles._();

  // FONT FAMILIES
  // Set these when fonts are added to pubspec.yaml.

  static const String? headingFont = null;
  static const String? bodyFont = null;

  // DISPLAY

  static final TextStyle displayLarge = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.displayLarge,
    fontWeight: FontWeight.w700,
    height: 1.15,
    letterSpacing: -1.2,
  );

  static final TextStyle displayMedium = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.displayMedium,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: -0.8,
  );

  static final TextStyle displaySmall = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.displaySmall,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: -0.5,
  );

  // HEADLINE

  static final TextStyle headlineLarge = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.headlineLarge,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  static final TextStyle headlineMedium = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.headlineMedium,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static final TextStyle headlineSmall = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.headlineSmall,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  // TITLE

  static final TextStyle titleLarge = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.titleLarge,
    fontWeight: FontWeight.w600,
    height: 1.35,
  );

  static final TextStyle titleMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.titleMedium,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static final TextStyle titleSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.titleSmall,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  // BODY

  static final TextStyle bodyLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodyLarge,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  static final TextStyle bodyMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodyMedium,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static final TextStyle bodySmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodySmall,
    fontWeight: FontWeight.w400,
    height: 1.45,
  );

  // LABEL

  static final TextStyle labelLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelLarge,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static final TextStyle labelMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelMedium,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );

  static final TextStyle labelSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelSmall,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );

  // CAPTION

  static final TextStyle captionLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.captionLarge,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  static final TextStyle captionMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.captionMedium,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  static final TextStyle captionSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.captionSmall,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  // COMPONENT STYLES

  static TextStyle get button => labelLarge;

  static TextStyle get inputLabel => labelMedium;

  static TextStyle get inputHint => bodyMedium;

  static TextStyle get chip => labelSmall;

  static TextStyle get navigation => labelSmall;

  static TextStyle get overline =>
      labelSmall.copyWith(fontWeight: FontWeight.w700, letterSpacing: 1.2);
}
