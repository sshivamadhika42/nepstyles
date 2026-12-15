import 'package:material_ui/material_ui.dart';

import 'custom_app_snackbar.dart';

class CustomAppSnackbarService {
  CustomAppSnackbarService._();

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static OverlayEntry? _currentEntry;

  static void show({
    required String message,
    String? title,
    CustomAppSnackbarType type = CustomAppSnackbarType.info,
    IconData? icon,
    Color? backgroundColor,
    Color? iconColor,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final overlay = navigatorKey.currentState?.overlay;

    if (overlay == null) return;

    _currentEntry?.remove();
    _currentEntry = null;

    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) {
        return AppSnackbar(
          message: message,
          title: title,
          type: type,
          icon: icon,
          backgroundColor: backgroundColor,
          iconColor: iconColor,
          duration: duration,
          actionLabel: actionLabel,
          onAction: onAction,
          onDismiss: () {
            if (entry.mounted) {
              entry.remove();
            }

            if (_currentEntry == entry) {
              _currentEntry = null;
            }
          },
        );
      },
    );

    _currentEntry = entry;

    overlay.insert(entry);
  }

  static void success(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      message: message,
      title: title ?? 'Success',
      type: CustomAppSnackbarType.success,
      duration: duration,
    );
  }

  static void error(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 4),
  }) {
    show(
      message: message,
      title: title ?? 'Something went wrong',
      type: CustomAppSnackbarType.error,
      duration: duration,
    );
  }

  static void warning(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      message: message,
      title: title ?? 'Warning',
      type: CustomAppSnackbarType.warning,
      duration: duration,
    );
  }

  static void info(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      message: message,
      title: title ?? 'Info',
      type: CustomAppSnackbarType.info,
      duration: duration,
    );
  }

  static void custom({
    required String message,
    String? title,
    required IconData icon,
    required Color color,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    show(
      message: message,
      title: title,
      type: CustomAppSnackbarType.custom,
      icon: icon,
      iconColor: color,
      duration: duration,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }

  static void hide() {
    _currentEntry?.remove();
    _currentEntry = null;
  }
}
