// import 'package:material_ui/material_ui.dart';
// import 'package:nepstyles/app/constants/app_colors.dart';
// import 'package:nepstyles/app/constants/app_sizes.dart';

// import 'app_text_styles.dart';

// class AppTheme {
//   AppTheme._();

//   // LIGHT THEME

//   static ThemeData get light {
//     return ThemeData(
//       useMaterial3: true,
//       brightness: Brightness.light,

//       // COLOR SCHEME
//       colorScheme: const ColorScheme.light(
//         primary: AppColors.primary,
//         onPrimary: AppColors.onPrimary,
//         primaryContainer: AppColors.primaryContainer,
//         onPrimaryContainer: AppColors.onPrimaryContainer,

//         secondary: AppColors.secondary,
//         onSecondary: AppColors.onSecondary,
//         secondaryContainer: AppColors.secondaryContainer,
//         onSecondaryContainer: AppColors.onSecondaryContainer,

//         tertiary: AppColors.tertiary,
//         onTertiary: AppColors.onTertiary,
//         tertiaryContainer: AppColors.tertiaryContainer,
//         onTertiaryContainer: AppColors.onTertiaryContainer,

//         error: AppColors.error,
//         onError: AppColors.onError,
//         errorContainer: AppColors.errorContainer,
//         onErrorContainer: AppColors.onErrorContainer,

//         surface: AppColors.surface,
//         onSurface: AppColors.onSurface,
//         surfaceContainerLowest: AppColors.surfaceContainerLowest,
//         surfaceContainerLow: AppColors.surfaceContainerLow,
//         surfaceContainer: AppColors.surfaceContainer,
//         surfaceContainerHigh: AppColors.surfaceContainerHigh,
//         surfaceContainerHighest: AppColors.surfaceContainerHighest,

//         outline: AppColors.outline,
//         outlineVariant: AppColors.outlineVariant,

//         inverseSurface: AppColors.inverseSurface,
//         onInverseSurface: AppColors.inverseOnSurface,
//         inversePrimary: AppColors.inversePrimary,
//       ),

//       scaffoldBackgroundColor: AppColors.surface,

//       // TEXT
//       textTheme: _textTheme(brightness: Brightness.light),

//       // APP BAR
//       appBarTheme: AppBarTheme(
//         backgroundColor: AppColors.surface,
//         foregroundColor: AppColors.onSurface,
//         elevation: 0,
//         centerTitle: true,
//         toolbarHeight: AppSizes.appBarHeight,
//         surfaceTintColor: Colors.transparent,
//         titleTextStyle: AppTextStyles.headlineSmall,
//       ),

//       // DIVIDER
//       dividerTheme: DividerThemeData(
//         color: AppColors.outlineVariant,
//         thickness: AppSizes.dividerThickness,
//       ),

//       // CARD
//       cardTheme: CardThemeData(
//         color: Colors.transparent,
//         elevation: 0,
//         margin: EdgeInsets.zero,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppSizes.cardRadius),
//           side: BorderSide(
//             color: AppColors.primary10,
//             width: AppSizes.thinStroke,
//           ),
//         ),
//       ),

//       // INPUT
//       inputDecorationTheme: _inputDecorationTheme(brightness: Brightness.light),

//       // BUTTONS
//       elevatedButtonTheme: ElevatedButtonThemeData(style: _primaryButton()),

//       outlinedButtonTheme: OutlinedButtonThemeData(style: _outlinedButton()),

//       textButtonTheme: TextButtonThemeData(style: _textButton()),

//       // CHIP
//       chipTheme: _chipTheme(brightness: Brightness.light),

//       // ICON
//       iconTheme: const IconThemeData(color: AppColors.onSurface),

//       // BOTTOM SHEET
//       bottomSheetTheme: BottomSheetThemeData(
//         backgroundColor: AppColors.surface,
//         surfaceTintColor: Colors.transparent,
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(
//             top: Radius.circular(AppSizes.bottomSheetRadius),
//           ),
//         ),
//       ),

//       // DIALOG
//       dialogTheme: DialogThemeData(
//         backgroundColor: AppColors.surface,
//         surfaceTintColor: Colors.transparent,
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppSizes.radius16),
//         ),
//       ),

//       // PROGRESS
//       progressIndicatorTheme: const ProgressIndicatorThemeData(
//         color: AppColors.primary,
//       ),

//       // CONTROLS
//       checkboxTheme: _checkboxTheme(),

//       radioTheme: _radioTheme(),

//       switchTheme: _switchTheme(),
//     );
//   }

//   // DARK THEME

//   static ThemeData get dark {
//     return ThemeData(
//       useMaterial3: true,
//       brightness: Brightness.dark,

//       // COLOR SCHEME
//       colorScheme: const ColorScheme.dark(
//         primary: AppColors.darkPrimary,
//         onPrimary: AppColors.darkOnPrimary,
//         primaryContainer: AppColors.darkPrimaryContainer,
//         onPrimaryContainer: AppColors.darkOnPrimaryContainer,

//         secondary: AppColors.darkSecondary,
//         onSecondary: AppColors.darkOnSecondary,
//         secondaryContainer: AppColors.darkSecondaryContainer,
//         onSecondaryContainer: AppColors.darkOnSecondaryContainer,

//         tertiary: AppColors.darkTertiary,
//         onTertiary: AppColors.darkOnTertiary,

//         error: AppColors.error,
//         onError: AppColors.onError,
//         errorContainer: AppColors.errorContainer,
//         onErrorContainer: AppColors.onErrorContainer,

//         surface: AppColors.darkSurface,
//         onSurface: AppColors.darkOnSurface,
//         surfaceContainerLowest: AppColors.darkSurfaceContainerLowest,
//         surfaceContainerLow: AppColors.darkSurfaceContainerLow,
//         surfaceContainer: AppColors.darkSurfaceContainer,
//         surfaceContainerHigh: AppColors.darkSurfaceContainerHigh,
//         surfaceContainerHighest: AppColors.darkSurfaceContainerHighest,

//         outline: AppColors.darkOutline,
//         outlineVariant: AppColors.darkOutlineVariant,

//         inverseSurface: AppColors.surface,
//         onInverseSurface: AppColors.onSurface,
//         inversePrimary: AppColors.primary,
//       ),

//       scaffoldBackgroundColor: AppColors.darkSurface,

//       // TEXT
//       textTheme: _textTheme(brightness: Brightness.dark),

//       // APP BAR
//       appBarTheme: AppBarTheme(
//         backgroundColor: AppColors.darkSurface,
//         foregroundColor: AppColors.darkOnSurface,
//         elevation: 0,
//         centerTitle: true,
//         toolbarHeight: AppSizes.appBarHeight,
//         surfaceTintColor: Colors.transparent,
//         titleTextStyle: AppTextStyles.headlineSmall.copyWith(
//           color: AppColors.darkOnSurface,
//         ),
//       ),

//       // DIVIDER
//       dividerTheme: DividerThemeData(
//         color: AppColors.darkOutlineVariant,
//         thickness: AppSizes.dividerThickness,
//       ),

//       // CARD
//       cardTheme: CardThemeData(
//         color: Colors.transparent,
//         elevation: 0,
//         margin: EdgeInsets.zero,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppSizes.cardRadius),
//           side: BorderSide(
//             color: AppColors.darkPrimary10,
//             width: AppSizes.thinStroke,
//           ),
//         ),
//       ),

//       // INPUT
//       inputDecorationTheme: _inputDecorationTheme(brightness: Brightness.dark),

//       // BUTTONS
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: _primaryButton(dark: true),
//       ),

//       outlinedButtonTheme: OutlinedButtonThemeData(
//         style: _outlinedButton(dark: true),
//       ),

//       textButtonTheme: TextButtonThemeData(style: _textButton(dark: true)),

//       // CHIP
//       chipTheme: _chipTheme(brightness: Brightness.dark),

//       // ICON
//       iconTheme: const IconThemeData(color: AppColors.darkOnSurface),

//       // BOTTOM SHEET
//       bottomSheetTheme: BottomSheetThemeData(
//         backgroundColor: AppColors.darkSurface,
//         surfaceTintColor: Colors.transparent,
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(
//             top: Radius.circular(AppSizes.bottomSheetRadius),
//           ),
//         ),
//       ),

//       // DIALOG
//       dialogTheme: DialogThemeData(
//         backgroundColor: AppColors.darkSurface,
//         surfaceTintColor: Colors.transparent,
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppSizes.radius16),
//         ),
//       ),

//       // PROGRESS
//       progressIndicatorTheme: const ProgressIndicatorThemeData(
//         color: AppColors.darkSecondary,
//       ),

//       // CONTROLS
//       checkboxTheme: _checkboxTheme(dark: true),

//       radioTheme: _radioTheme(dark: true),

//       switchTheme: _switchTheme(dark: true),
//     );
//   }

//   // TEXT THEME

//   static TextTheme _textTheme({required Brightness brightness}) {
//     final bool isDark = brightness == Brightness.dark;

//     final Color primaryText = isDark
//         ? AppColors.darkTextPrimary
//         : AppColors.textPrimary;

//     final Color secondaryText = isDark
//         ? AppColors.darkTextSecondary
//         : AppColors.textSecondary;

//     return TextTheme(
//       // DISPLAY
//       displayLarge: AppTextStyles.displayLarge.copyWith(color: primaryText),
//       displayMedium: AppTextStyles.displayMedium.copyWith(color: primaryText),
//       displaySmall: AppTextStyles.displaySmall.copyWith(color: primaryText),

//       // HEADLINE
//       headlineLarge: AppTextStyles.headlineLarge.copyWith(color: primaryText),
//       headlineMedium: AppTextStyles.headlineMedium.copyWith(color: primaryText),
//       headlineSmall: AppTextStyles.headlineSmall.copyWith(color: primaryText),

//       // TITLE
//       titleLarge: AppTextStyles.titleLarge.copyWith(color: primaryText),
//       titleMedium: AppTextStyles.titleMedium.copyWith(color: primaryText),
//       titleSmall: AppTextStyles.titleSmall.copyWith(color: primaryText),

//       // BODY
//       bodyLarge: AppTextStyles.bodyLarge.copyWith(color: primaryText),
//       bodyMedium: AppTextStyles.bodyMedium.copyWith(color: primaryText),
//       bodySmall: AppTextStyles.bodySmall.copyWith(color: secondaryText),

//       // LABEL
//       labelLarge: AppTextStyles.labelLarge.copyWith(color: primaryText),
//       labelMedium: AppTextStyles.labelMedium.copyWith(color: primaryText),
//       labelSmall: AppTextStyles.labelSmall.copyWith(color: secondaryText),
//     );
//   }

//   // BUTTONS

//   static ButtonStyle _primaryButton({bool dark = false}) {
//     return ElevatedButton.styleFrom(
//       backgroundColor: dark ? AppColors.darkPrimary : AppColors.primary,

//       foregroundColor: dark ? AppColors.darkOnPrimary : AppColors.onPrimary,

//       minimumSize: Size(double.infinity, AppSizes.buttonHeight),

//       elevation: 0,

//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(AppSizes.radius12),
//       ),
//     );
//   }

//   static ButtonStyle _outlinedButton({bool dark = false}) {
//     return OutlinedButton.styleFrom(
//       elevation: 0,

//       foregroundColor: dark ? AppColors.darkOnSurface : AppColors.primary,

//       side: BorderSide(
//         width: AppSizes.thickStroke,
//         color: dark
//             ? AppColors.darkOnSecondaryContainer.withValues(alpha: 0.5)
//             : AppColors.darkOnSecondaryContainer.withValues(alpha: 0.5),
//       ),

//       minimumSize: Size(double.infinity, AppSizes.buttonHeight),

//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(AppSizes.radius12),
//       ),
//     );
//   }

//   static ButtonStyle _textButton({bool dark = false}) {
//     return TextButton.styleFrom(
//       foregroundColor: dark ? AppColors.darkSecondary : AppColors.primary,

//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(AppSizes.radius12),
//       ),

//       overlayColor: Colors.transparent,

//       splashFactory: NoSplash.splashFactory,
//     );
//   }

//   // INPUT

//   static InputDecorationTheme _inputDecorationTheme({
//     required Brightness brightness,
//   }) {
//     final bool dark = brightness == Brightness.dark;

//     return InputDecorationTheme(
//       filled: false,

//       contentPadding: EdgeInsets.symmetric(
//         horizontal: AppSizes.p16,
//         vertical: AppSizes.p14,
//       ),

//       hintStyle: AppTextStyles.inputHint.copyWith(
//         color: dark
//             ? AppColors.darkOnSurfaceVariant
//             : AppColors.onSurfaceVariant,
//       ),

//       labelStyle: AppTextStyles.inputLabel.copyWith(
//         color: dark ? AppColors.darkOnSurface : AppColors.onSurface,
//       ),

//       enabledBorder: UnderlineInputBorder(
//         borderSide: BorderSide(
//           color: dark ? AppColors.darkOutline : AppColors.outlineVariant,
//           width: AppSizes.thinStroke,
//         ),
//       ),

//       focusedBorder: UnderlineInputBorder(
//         borderSide: BorderSide(
//           color: dark ? AppColors.darkSecondary : AppColors.primary,
//           width: AppSizes.thickStroke,
//         ),
//       ),

//       errorBorder: UnderlineInputBorder(
//         borderSide: BorderSide(
//           color: AppColors.error,
//           width: AppSizes.thinStroke,
//         ),
//       ),

//       focusedErrorBorder: UnderlineInputBorder(
//         borderSide: BorderSide(
//           color: AppColors.error,
//           width: AppSizes.thickStroke,
//         ),
//       ),
//     );
//   }

//   // CHIP

//   static ChipThemeData _chipTheme({required Brightness brightness}) {
//     final bool dark = brightness == Brightness.dark;

//     return ChipThemeData(
//       backgroundColor: dark
//           ? AppColors.darkPrimaryContainer
//           : AppColors.champagne,

//       labelStyle: AppTextStyles.chip.copyWith(
//         color: dark ? AppColors.darkOnPrimaryContainer : AppColors.primary,
//       ),

//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(AppSizes.radius12),
//       ),

//       side: BorderSide.none,
//     );
//   }

//   // CHECKBOX

//   static CheckboxThemeData _checkboxTheme({bool dark = false}) {
//     return CheckboxThemeData(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(AppSizes.radius2),
//       ),

//       side: BorderSide(
//         color: dark ? AppColors.darkOutline : AppColors.outline,
//         width: AppSizes.thinStroke,
//       ),

//       fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
//         if (states.contains(WidgetState.selected)) {
//           return dark ? AppColors.darkSecondary : AppColors.primary;
//         }

//         return Colors.transparent;
//       }),
//     );
//   }

//   // RADIO

//   static RadioThemeData _radioTheme({bool dark = false}) {
//     return RadioThemeData(
//       fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
//         if (states.contains(WidgetState.selected)) {
//           return dark ? AppColors.darkSecondary : AppColors.primary;
//         }

//         return dark ? AppColors.darkOutline : AppColors.outline;
//       }),
//     );
//   }

//   // SWITCH

//   static SwitchThemeData _switchTheme({bool dark = false}) {
//     return SwitchThemeData(
//       thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
//         if (states.contains(WidgetState.selected)) {
//           return dark ? AppColors.darkSecondary : AppColors.primary;
//         }

//         return dark
//             ? AppColors.darkOnSurfaceVariant
//             : AppColors.onSurfaceVariant;
//       }),

//       trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
//         if (states.contains(WidgetState.selected)) {
//           return dark ? AppColors.darkSecondaryContainer : AppColors.champagne;
//         }

//         return dark
//             ? AppColors.darkSurfaceContainerHigh
//             : AppColors.surfaceContainerHigh;
//       }),
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';

import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();

  // LIGHT THEME

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      colorScheme: const ColorScheme.light(
        primary: AppColors.burgundy,
        onPrimary: AppColors.white,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,

        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.onSecondaryContainer,

        tertiary: AppColors.tertiary,
        onTertiary: AppColors.onTertiary,
        tertiaryContainer: AppColors.tertiaryContainer,
        onTertiaryContainer: AppColors.onTertiaryContainer,

        error: AppColors.error,
        onError: AppColors.onError,
        errorContainer: AppColors.errorContainer,
        onErrorContainer: AppColors.onErrorContainer,

        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        surfaceContainerLowest: AppColors.surfaceContainerLowest,
        surfaceContainerLow: AppColors.surfaceContainerLow,
        surfaceContainer: AppColors.surfaceContainer,
        surfaceContainerHigh: AppColors.surfaceContainerHigh,
        surfaceContainerHighest: AppColors.surfaceContainerHighest,

        outline: AppColors.outline,
        outlineVariant: AppColors.outlineVariant,

        inverseSurface: AppColors.inverseSurface,
        onInverseSurface: AppColors.inverseOnSurface,
        inversePrimary: AppColors.inversePrimary,
      ),

      scaffoldBackgroundColor: AppColors.background,

      textTheme: _textTheme(brightness: Brightness.light),

      // APP BAR
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: AppSizes.appBarHeight,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: AppTextStyles.headlineSmall.copyWith(
          color: AppColors.onSurface,
        ),
      ),

      // DIVIDER
      dividerTheme: DividerThemeData(
        color: AppColors.divider,
        thickness: AppSizes.dividerThickness,
      ),

      // CARD
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          side: BorderSide(
            color: AppColors.cardBorder,
            width: AppSizes.thinStroke,
          ),
        ),
      ),

      // INPUT
      inputDecorationTheme: _inputDecorationTheme(brightness: Brightness.light),

      // BUTTONS
      elevatedButtonTheme: ElevatedButtonThemeData(style: _primaryButton()),

      outlinedButtonTheme: OutlinedButtonThemeData(style: _outlinedButton()),

      textButtonTheme: TextButtonThemeData(style: _textButton()),

      // CHIP
      chipTheme: _chipTheme(brightness: Brightness.light),

      // ICON
      iconTheme: const IconThemeData(color: AppColors.onSurface),

      // BOTTOM SHEET
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSizes.bottomSheetRadius),
          ),
        ),
      ),

      // DIALOG
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius16),
        ),
      ),

      // PROGRESS
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.burgundy,
        linearTrackColor: AppColors.primaryContainer,
      ),

      // CONTROLS
      checkboxTheme: _checkboxTheme(),
      radioTheme: _radioTheme(),
      switchTheme: _switchTheme(),
    );
  }

  // DARK THEME

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      colorScheme: const ColorScheme.dark(
        // Burgundy remains primary in dark mode too.
        primary: AppColors.burgundy,
        onPrimary: AppColors.white,
        primaryContainer: AppColors.darkPrimaryContainer,
        onPrimaryContainer: AppColors.darkOnPrimaryContainer,

        secondary: AppColors.darkSecondary,
        onSecondary: AppColors.darkOnSecondary,
        secondaryContainer: AppColors.darkSecondaryContainer,
        onSecondaryContainer: AppColors.darkOnSecondaryContainer,

        tertiary: AppColors.darkTertiary,
        onTertiary: AppColors.darkOnTertiary,
        tertiaryContainer: AppColors.darkTertiaryContainer,
        onTertiaryContainer: AppColors.darkOnTertiaryContainer,

        error: AppColors.error,
        onError: AppColors.onError,
        errorContainer: AppColors.errorContainer,
        onErrorContainer: AppColors.errorContainer,

        surface: AppColors.darkSurface,
        onSurface: AppColors.darkOnSurface,
        surfaceContainerLowest: AppColors.darkSurfaceContainerLowest,
        surfaceContainerLow: AppColors.darkSurfaceContainerLow,
        surfaceContainer: AppColors.darkSurfaceContainer,
        surfaceContainerHigh: AppColors.darkSurfaceContainerHigh,
        surfaceContainerHighest: AppColors.darkSurfaceContainerHighest,

        outline: AppColors.darkOutline,
        outlineVariant: AppColors.darkOutlineVariant,

        inverseSurface: AppColors.surface,
        onInverseSurface: AppColors.onSurface,
        inversePrimary: AppColors.darkPrimary,
      ),

      scaffoldBackgroundColor: AppColors.darkBackground,

      textTheme: _textTheme(brightness: Brightness.dark),

      // APP BAR
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.darkOnSurface,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: AppSizes.appBarHeight,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: AppTextStyles.headlineSmall.copyWith(
          color: AppColors.darkOnSurface,
        ),
      ),

      // DIVIDER
      dividerTheme: DividerThemeData(
        color: AppColors.darkDivider,
        thickness: AppSizes.dividerThickness,
      ),

      // CARD
      cardTheme: CardThemeData(
        color: AppColors.darkSurfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          side: BorderSide(
            color: AppColors.darkCardBorder,
            width: AppSizes.thinStroke,
          ),
        ),
      ),

      // INPUT
      inputDecorationTheme: _inputDecorationTheme(brightness: Brightness.dark),

      // BUTTONS
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: _primaryButton(dark: true),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: _outlinedButton(dark: true),
      ),

      textButtonTheme: TextButtonThemeData(style: _textButton(dark: true)),

      // CHIP
      chipTheme: _chipTheme(brightness: Brightness.dark),

      // ICON
      iconTheme: const IconThemeData(color: AppColors.darkOnSurface),

      // BOTTOM SHEET
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.darkSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSizes.bottomSheetRadius),
          ),
        ),
      ),

      // DIALOG
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.darkSurfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius16),
        ),
      ),

      // PROGRESS
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.darkSecondary,
        linearTrackColor: AppColors.darkSurfaceContainerHigh,
      ),

      // CONTROLS
      checkboxTheme: _checkboxTheme(dark: true),
      radioTheme: _radioTheme(dark: true),
      switchTheme: _switchTheme(dark: true),
    );
  }

  // TEXT THEME

  static TextTheme _textTheme({required Brightness brightness}) {
    final bool isDark = brightness == Brightness.dark;

    final Color primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.textPrimary;

    final Color secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.textSecondary;

    return TextTheme(
      // DISPLAY
      displayLarge: AppTextStyles.displayLarge.copyWith(color: primaryText),
      displayMedium: AppTextStyles.displayMedium.copyWith(color: primaryText),
      displaySmall: AppTextStyles.displaySmall.copyWith(color: primaryText),

      // HEADLINE
      headlineLarge: AppTextStyles.headlineLarge.copyWith(color: primaryText),
      headlineMedium: AppTextStyles.headlineMedium.copyWith(color: primaryText),
      headlineSmall: AppTextStyles.headlineSmall.copyWith(color: primaryText),

      // TITLE
      titleLarge: AppTextStyles.titleLarge.copyWith(color: primaryText),
      titleMedium: AppTextStyles.titleMedium.copyWith(color: primaryText),
      titleSmall: AppTextStyles.titleSmall.copyWith(color: primaryText),

      // BODY
      bodyLarge: AppTextStyles.bodyLarge.copyWith(color: primaryText),
      bodyMedium: AppTextStyles.bodyMedium.copyWith(color: primaryText),
      bodySmall: AppTextStyles.bodySmall.copyWith(color: secondaryText),

      // LABEL
      labelLarge: AppTextStyles.labelLarge.copyWith(color: primaryText),
      labelMedium: AppTextStyles.labelMedium.copyWith(color: primaryText),
      labelSmall: AppTextStyles.labelSmall.copyWith(color: secondaryText),
    );
  }

  // BUTTONS

  static ButtonStyle _primaryButton({bool dark = false}) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.burgundy,
      foregroundColor: AppColors.white,
      disabledBackgroundColor: dark
          ? AppColors.darkSurfaceContainerHigh
          : AppColors.surfaceContainerHigh,
      disabledForegroundColor: dark
          ? AppColors.darkTextSecondary
          : AppColors.textDisabled,
      minimumSize: Size(double.infinity, AppSizes.buttonHeight),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius14),
      ),
    );
  }

  static ButtonStyle _outlinedButton({bool dark = false}) {
    return OutlinedButton.styleFrom(
      elevation: 0,
      foregroundColor: dark ? AppColors.darkSecondary : AppColors.burgundy,
      side: BorderSide(
        width: AppSizes.thickStroke,
        color: dark ? AppColors.darkOutline : AppColors.outline,
      ),
      minimumSize: Size(double.infinity, AppSizes.buttonHeight),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius14),
      ),
    );
  }

  static ButtonStyle _textButton({bool dark = false}) {
    return TextButton.styleFrom(
      foregroundColor: AppColors.burgundy,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius14),
      ),
      overlayColor: Colors.transparent,
      splashFactory: NoSplash.splashFactory,
    );
  }

  // INPUT

  static InputDecorationTheme _inputDecorationTheme({
    required Brightness brightness,
  }) {
    final bool dark = brightness == Brightness.dark;

    return InputDecorationTheme(
      filled: false,

      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSizes.p16,
        vertical: AppSizes.p14,
      ),

      hintStyle: AppTextStyles.inputHint.copyWith(
        color: dark
            ? AppColors.darkOnSurfaceVariant
            : AppColors.onSurfaceVariant,
      ),

      labelStyle: AppTextStyles.inputLabel.copyWith(
        color: dark ? AppColors.darkOnSurface : AppColors.onSurface,
      ),

      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: dark ? AppColors.darkOutline : AppColors.outlineVariant,
          width: AppSizes.thinStroke,
        ),
      ),

      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: AppColors.burgundy,
          width: AppSizes.thickStroke,
        ),
      ),

      errorBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: AppColors.error,
          width: AppSizes.thinStroke,
        ),
      ),

      focusedErrorBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: AppColors.error,
          width: AppSizes.thickStroke,
        ),
      ),
    );
  }

  // CHIP

  static ChipThemeData _chipTheme({required Brightness brightness}) {
    final bool dark = brightness == Brightness.dark;

    return ChipThemeData(
      backgroundColor: dark
          ? AppColors.darkSurfaceContainerHigh
          : AppColors.surfaceContainer,

      selectedColor: dark
          ? AppColors.darkPrimaryContainer
          : AppColors.primaryContainer,

      labelStyle: AppTextStyles.chip.copyWith(
        color: dark ? AppColors.darkOnSurface : AppColors.onSurface,
      ),

      secondaryLabelStyle: AppTextStyles.chip.copyWith(
        color: dark
            ? AppColors.darkOnPrimaryContainer
            : AppColors.onPrimaryContainer,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius12),
      ),

      side: BorderSide(
        color: dark ? AppColors.darkOutlineVariant : AppColors.outlineVariant,
        width: AppSizes.thinStroke,
      ),
    );
  }

  // CHECKBOX

  static CheckboxThemeData _checkboxTheme({bool dark = false}) {
    return CheckboxThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius2),
      ),

      side: BorderSide(
        color: dark ? AppColors.darkOutline : AppColors.outline,
        width: AppSizes.thinStroke,
      ),

      fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.burgundy;
        }

        return Colors.transparent;
      }),

      checkColor: const WidgetStatePropertyAll(AppColors.white),
    );
  }

  // RADIO

  static RadioThemeData _radioTheme({bool dark = false}) {
    return RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.burgundy;
        }

        return dark ? AppColors.darkOutline : AppColors.outline;
      }),
    );
  }

  // SWITCH

  static SwitchThemeData _switchTheme({bool dark = false}) {
    return SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.white;
        }

        return dark
            ? AppColors.darkOnSurfaceVariant
            : AppColors.onSurfaceVariant;
      }),

      trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.burgundy;
        }

        return dark
            ? AppColors.darkSurfaceContainerHigh
            : AppColors.surfaceContainerHigh;
      }),

      trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.burgundy;
        }

        return dark ? AppColors.darkOutline : AppColors.outline;
      }),
    );
  }
}
