import 'package:flutter/foundation.dart';

/// Reusable platform detection utility.
///
/// Supports:
/// Android, iOS, Web, Windows, Linux and macOS.
abstract final class AppPlatformUtils {
  AppPlatformUtils._();

  // Platform detection

  static bool get isWeb => kIsWeb;

  static bool get isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static bool get isIOS =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  static bool get isWindows =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;

  static bool get isLinux =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

  static bool get isMacOS =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;

  static bool get isFuchsia =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.fuchsia;

  // Device categories

  static bool get isMobile => isAndroid || isIOS;

  static bool get isDesktop => isWindows || isLinux || isMacOS;

  static bool get isAppleDevice => isIOS || isMacOS;

  // Platform groups

  static bool get isNative => !kIsWeb;

  static bool get isWebOrDesktop => isWeb || isDesktop;

  static bool get isMobileOrWeb => isMobile || isWeb;

  // Platform name

  static String get platformName {
    if (isWeb) return 'Web';
    if (isAndroid) return 'Android';
    if (isIOS) return 'iOS';
    if (isWindows) return 'Windows';
    if (isLinux) return 'Linux';
    if (isMacOS) return 'macOS';
    if (isFuchsia) return 'Fuchsia';

    return 'Unknown';
  }

  // Platform-specific feature checks

  static bool get supportsAppleSignIn => isIOS || isMacOS;

  static bool get supportsGoogleSignIn => true;

  static bool get supportsNativeFileSystem => isNative;

  static bool get supportsBiometrics => isAndroid || isIOS;
}
