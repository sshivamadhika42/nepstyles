import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';

class AppTextStyles {
  AppTextStyles._();

  // FONT FAMILIES

  static final String? headingFont = GoogleFonts.playfairDisplay().fontFamily;

  static final String? bodyFont = GoogleFonts.inter().fontFamily;

  // FONT WEIGHTS

  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight extraXBold = FontWeight.w900;

  // DISPLAY

  static final TextStyle displayLarge = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.displayLarge,
    fontWeight: bold,
    height: 1.15,
    letterSpacing: -1.2,
  );

  static final TextStyle displayMedium = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.displayMedium,
    fontWeight: semiBold,
    height: 1.2,
    letterSpacing: -0.8,
  );

  static final TextStyle displaySmall = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.displaySmall,
    fontWeight: medium,
    height: 1.25,
    letterSpacing: -0.5,
  );

  // HEADLINES

  static final TextStyle headlineLarge = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.headlineLarge,
    fontWeight: bold,
    height: 1.2,
  );

  static final TextStyle headlineMedium = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.headlineMedium,
    fontWeight: semiBold,
    height: 1.25,
  );

  static final TextStyle headlineSmall = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.headlineSmall,
    fontWeight: medium,
    height: 1.3,
  );

  // TITLES

  static final TextStyle titleLarge = TextStyle(
    fontFamily: headingFont,
    fontSize: AppSizes.titleLarge,
    fontWeight: semiBold,
    height: 1.35,
  );

  static final TextStyle titleMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.titleMedium,
    fontWeight: medium,
    height: 1.4,
  );

  static final TextStyle titleSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.titleSmall,
    fontWeight: medium,
    height: 1.4,
  );

  // BODY

  static final TextStyle bodyLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodyLarge,
    fontWeight: regular,
    height: 1.55,
  );

  static final TextStyle bodyMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodyMedium,
    fontWeight: regular,
    height: 1.5,
  );

  static final TextStyle bodySmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodySmall,
    fontWeight: regular,
    height: 1.45,
  );

  // LABELS

  static final TextStyle labelLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelLarge,
    fontWeight: semiBold,
    height: 1.4,
  );

  static final TextStyle labelMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelMedium,
    fontWeight: medium,
    height: 1.4,
  );

  static final TextStyle labelSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelSmall,
    fontWeight: regular,
    height: 1.4,
  );

  // CAPTIONS

  static final TextStyle captionLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.captionLarge,
    fontWeight: regular,
    height: 1.4,
  );

  static final TextStyle captionMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.captionMedium,
    fontWeight: regular,
    height: 1.4,
  );

  static final TextStyle captionSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.captionSmall,
    fontWeight: regular,
    height: 1.4,
  );

  // SEMANTIC VARIANTS

  static TextStyle get pageTitle => headlineMedium;

  static TextStyle get sectionTitle => headlineSmall;

  static TextStyle get body => bodyMedium;

  static TextStyle get description => bodySmall;

  static TextStyle get dataLabel => labelMedium;

  static TextStyle get caption => captionSmall;

  // BUTTONS

  static final TextStyle buttonSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodySmall,
    fontWeight: medium,
    height: 1.35,
    letterSpacing: 0.1,
  );

  static final TextStyle buttonMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodyMedium,
    fontWeight: semiBold,
    height: 1.4,
    letterSpacing: 0.1,
  );

  static final TextStyle buttonLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodyLarge,
    fontWeight: semiBold,
    height: 1.4,
    letterSpacing: 0.1,
  );

  static TextStyle get button => buttonMedium;

  // INPUTS

  static final TextStyle inputSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodySmall,
    fontWeight: regular,
    height: 1.4,
  );

  static final TextStyle inputMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodyMedium,
    fontWeight: regular,
    height: 1.5,
  );

  static final TextStyle inputLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.bodyLarge,
    fontWeight: regular,
    height: 1.5,
  );

  static TextStyle get input => inputMedium;

  static TextStyle get inputLabel => labelMedium;

  static TextStyle get inputHint =>
      inputMedium.copyWith(color: const Color(0xFF999999));

  // CHIPS

  static final TextStyle chipSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.captionSmall,
    fontWeight: medium,
    height: 1.4,
  );

  static final TextStyle chipMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelSmall,
    fontWeight: medium,
    height: 1.4,
  );

  static final TextStyle chipLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelMedium,
    fontWeight: medium,
    height: 1.4,
  );

  static TextStyle get chip => chipMedium;

  // BADGES

  static final TextStyle badgeSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.captionSmall,
    fontWeight: semiBold,
    height: 1.4,
  );

  static final TextStyle badgeMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelSmall,
    fontWeight: semiBold,
    height: 1.4,
  );

  static final TextStyle badgeLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelMedium,
    fontWeight: semiBold,
    height: 1.4,
  );

  static TextStyle get badge => badgeMedium;

  // NAVIGATION

  static final TextStyle navigationLabelSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.captionSmall,
    fontWeight: regular,
    height: 1.4,
  );

  static final TextStyle navigationLabelMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelSmall,
    fontWeight: medium,
    height: 1.4,
  );

  static final TextStyle navigationLabelLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: AppSizes.labelMedium,
    fontWeight: medium,
    height: 1.4,
  );

  static TextStyle get navigation => navigationLabelMedium;

  static TextStyle get navigationLabel => navigationLabelMedium;

  static TextStyle get navigationLabelActive =>
      navigationLabelMedium.copyWith(fontWeight: semiBold);

  // OVERLINE

  static TextStyle get overline =>
      labelSmall.copyWith(fontWeight: semiBold, letterSpacing: 1.2);

  // ERROR

  static TextStyle get errorSmall =>
      labelSmall.copyWith(color: const Color(0xFFD32F2F));

  static TextStyle get errorMedium =>
      labelMedium.copyWith(color: const Color(0xFFD32F2F));

  static TextStyle get errorLarge =>
      labelLarge.copyWith(color: const Color(0xFFD32F2F));

  static TextStyle get error => errorSmall;

  // STATUS

  static TextStyle get statusSmall => labelSmall;

  static TextStyle get statusMedium => labelMedium;

  static TextStyle get statusLarge => labelLarge;

  static TextStyle get status => statusMedium;

  // COLOR HELPERS

  static TextStyle primary(TextStyle style) {
    return style.copyWith(color: const Color(0xFF1A1A1A));
  }

  static TextStyle secondary(TextStyle style) {
    return style.copyWith(color: const Color(0xFF777777));
  }

  static TextStyle gold(TextStyle style) {
    return style.copyWith(color: const Color(0xFFC49A52));
  }

  static TextStyle white(TextStyle style) {
    return style.copyWith(color: const Color(0xFFFFFFFF));
  }

  static TextStyle muted(TextStyle style) {
    return style.copyWith(color: const Color(0xFF999999));
  }
}
