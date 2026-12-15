import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Reusable device and screen utility.
///
/// Provides device category, screen size, orientation
/// and responsive layout helpers.
abstract final class AppDeviceUtils {
  AppDeviceUtils._();

  // Screen dimensions

  static double screenWidth(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  static double screenHeight(BuildContext context) {
    return MediaQuery.sizeOf(context).height;
  }

  static Size screenSize(BuildContext context) {
    return MediaQuery.sizeOf(context);
  }

  static double devicePixelRatio(BuildContext context) {
    return MediaQuery.devicePixelRatioOf(context);
  }

  // Screen orientation

  static bool isPortrait(BuildContext context) {
    return MediaQuery.orientationOf(context) == Orientation.portrait;
  }

  static bool isLandscape(BuildContext context) {
    return MediaQuery.orientationOf(context) == Orientation.landscape;
  }

  // Device category based on logical width

  static bool isMobile(BuildContext context) {
    return screenWidth(context) < 600;
  }

  static bool isTablet(BuildContext context) {
    final width = screenWidth(context);
    return width >= 600 && width < 1024;
  }

  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= 1024;
  }

  // Responsive breakpoints

  static bool isSmallScreen(BuildContext context) {
    return screenWidth(context) < 360;
  }

  static bool isMediumScreen(BuildContext context) {
    final width = screenWidth(context);
    return width >= 360 && width < 600;
  }

  static bool isLargeScreen(BuildContext context) {
    return screenWidth(context) >= 600;
  }

  // Safe area

  static double topSafeArea(BuildContext context) {
    return MediaQuery.paddingOf(context).top;
  }

  static double bottomSafeArea(BuildContext context) {
    return MediaQuery.paddingOf(context).bottom;
  }

  static EdgeInsets safeAreaPadding(BuildContext context) {
    return MediaQuery.paddingOf(context);
  }

  // Keyboard

  static bool isKeyboardVisible(BuildContext context) {
    return MediaQuery.viewInsetsOf(context).bottom > 0;
  }

  static double keyboardHeight(BuildContext context) {
    return MediaQuery.viewInsetsOf(context).bottom;
  }

  // Responsive sizing

  static double responsiveWidth(
    BuildContext context, {
    required double percentage,
  }) {
    return screenWidth(context) * (percentage / 100);
  }

  static double responsiveHeight(
    BuildContext context, {
    required double percentage,
  }) {
    return screenHeight(context) * (percentage / 100);
  }

  // Clamp a value between minimum and maximum

  static double responsiveValue(
    BuildContext context, {
    required double min,
    required double max,
    double? percentage,
  }) {
    final width = screenWidth(context);
    final value = width * ((percentage ?? 100) / 100);

    return math.min(math.max(value, min), max);
  }
}
