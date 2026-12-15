import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  // BRAND COLORS

  static const Color maroon = Color(0xFF4A1828);
  static const Color maroonDark = Color(0xFF32101D);
  static const Color espresso = Color(0xFF321D1A);
  static const Color champagne = Color(0xFFB58A58);
  static const Color gold = Color(0xFFD6B47A);
  static const Color taupe = Color(0xFFA99A8B);
  static const Color sand = Color(0xFFE8DCCB);
  static const Color ivory = Color(0xFFF6F0E8);

  // PRIMARY

  static const Color primary = Color(0xFF4A1828);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFF0DDE1);
  static const Color onPrimaryContainer = Color(0xFF32101D);
  static const Color inversePrimary = Color(0xFFE9BFC9);

  // SECONDARY

  static const Color secondary = Color(0xFF8A623B);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFF0DFC5);
  static const Color onSecondaryContainer = Color(0xFF493018);

  // TERTIARY

  static const Color tertiary = Color(0xFF76565A);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFF2DFE0);
  static const Color onTertiaryContainer = Color(0xFF392326);

  // SURFACE

  static const Color background = Color(0xFFF6F0E8);
  static const Color surface = Color(0xFFFBF8F3);
  static const Color surfaceDim = Color(0xFFE5DCD1);
  static const Color surfaceBright = Color(0xFFFFFCF8);

  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFFAF5EE);
  static const Color surfaceContainer = Color(0xFFF2EAE0);
  static const Color surfaceContainerHigh = Color(0xFFECE2D7);
  static const Color surfaceContainerHighest = Color(0xFFE5D9CD);

  static const Color surfaceVariant = Color(0xFFE5D9CD);
  static const Color onSurface = Color(0xFF291C1B);
  static const Color onSurfaceVariant = Color(0xFF665955);
  static const Color onBackground = Color(0xFF291C1B);

  // OUTLINE

  static const Color outline = Color(0xFF918078);
  static const Color outlineVariant = Color(0xFFD8C9BB);
  static const Color divider = Color(0xFFD8C9BB);

  // ERROR

  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  // INVERSE

  static const Color inverseSurface = Color(0xFF352B29);
  static const Color inverseOnSurface = Color(0xFFF8EFE6);

  // COMMON COLORS

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Color(0x00000000);
  static const Color success = Color(0xFF287A50);
  static const Color warning = Color(0xFFAD701E);
  static const Color info = Color(0xFF416B91);

  // TEXT

  static const Color textPrimary = onSurface;
  static const Color textSecondary = onSurfaceVariant;
  static const Color textDisabled = Color(0xFFAAA09A);

  // UI

  static const Color cardBorder = Color(0xFFE5D9CD);
  static const Color listDivider = Color(0xFFECE4DA);
  static const Color tabBackground = Color(0xFFEFE4D8);
  static const Color selectedTab = Color(0xFFF0DDE1);
  static const Color selectedIcon = Color(0xFF4A1828);

  // OPACITY

  static const Color primary05 = Color(0x0D4A1828);
  static const Color primary10 = Color(0x1A4A1828);
  static const Color primary15 = Color(0x264A1828);

  static const Color gold10 = Color(0x1AD6B47A);
  static const Color gold15 = Color(0x26D6B47A);

  // DARK MODE

  static const Color darkPrimary = Color(0xFFE9BFC9);
  static const Color darkOnPrimary = Color(0xFF491A29);
  static const Color darkPrimaryContainer = Color(0xFF642D3D);
  static const Color darkOnPrimaryContainer = Color(0xFFF8DCE2);

  static const Color darkSecondary = Color(0xFFDDBB91);
  static const Color darkOnSecondary = Color(0xFF392512);
  static const Color darkSecondaryContainer = Color(0xFF60452C);
  static const Color darkOnSecondaryContainer = Color(0xFFF0DFC5);

  static const Color darkTertiary = Color(0xFFE5BFC3);
  static const Color darkOnTertiary = Color(0xFF40272A);
  static const Color darkTertiaryContainer = Color(0xFF5A3D41);
  static const Color darkOnTertiaryContainer = Color(0xFFF2DFE0);

  // DARK SURFACE

  static const Color darkBackground = Color(0xFF181211);
  static const Color darkSurface = Color(0xFF1D1715);
  static const Color darkSurfaceDim = Color(0xFF15100F);
  static const Color darkSurfaceBright = Color(0xFF39302D);

  static const Color darkSurfaceContainerLowest = Color(0xFF120D0C);
  static const Color darkSurfaceContainerLow = Color(0xFF211A18);
  static const Color darkSurfaceContainer = Color(0xFF281F1D);
  static const Color darkSurfaceContainerHigh = Color(0xFF332825);
  static const Color darkSurfaceContainerHighest = Color(0xFF3E322F);

  static const Color darkSurfaceVariant = Color(0xFF3E322F);
  static const Color darkOnSurface = Color(0xFFF1E7DE);
  static const Color darkOnSurfaceVariant = Color(0xFFD0BFB4);
  static const Color darkOnBackground = Color(0xFFF1E7DE);

  // DARK OUTLINE

  static const Color darkOutline = Color(0xFFA9978B);
  static const Color darkOutlineVariant = Color(0xFF554741);
  static const Color darkDivider = Color(0xFF554741);

  // DARK INVERSE

  static const Color darkInverseSurface = Color(0xFFF1E7DE);
  static const Color darkInverseOnSurface = Color(0xFF352B29);
  static const Color darkInversePrimary = Color(0xFF7A4050);

  // DARK ALIASES

  static const Color darkIndigo = darkPrimary;
  static const Color darkGold = darkSecondary;
  static const Color darkGoldContainer = darkSecondaryContainer;
  static const Color darkPaper = darkSurface;
  static const Color darkTextPrimary = darkOnSurface;
  static const Color darkTextSecondary = darkOnSurfaceVariant;
  static const Color darkCardBorder = darkOutlineVariant;
  static const Color darkListDivider = darkOutlineVariant;

  // DARK OPACITY

  static const Color darkPrimary05 = Color(0x0DE9BFC9);
  static const Color darkPrimary10 = Color(0x1AE9BFC9);
  static const Color darkPrimary15 = Color(0x26E9BFC9);

  static const Color darkGold10 = Color(0x1ADDBB91);
  static const Color darkGold15 = Color(0x26DDBB91);
}
