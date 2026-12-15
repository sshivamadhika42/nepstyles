import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/shared/widgets/custom_confirmation_dialog_widget/custom_confirmation_dialog_widget.dart';

Future<bool?> showConfirmationDialog({
  required BuildContext context,
  String? title,
  String? message,
  String? cancelText,
  String? confirmText,
  IconData? icon,
  Widget? customIcon,
  Color? iconColor,
  Color? iconBackgroundColor,
  Color? confirmButtonColor,
  Color? confirmTextColor,
  VoidCallback? onCancel,
  FutureOr<void> Function()? onConfirm,
  bool? showIcon,
  bool? barrierDismissible,
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: barrierDismissible ?? true,
    builder: (_) {
      return CustomConfirmationDialogWidget(
        title: title,
        message: message,
        cancelText: cancelText,
        confirmText: confirmText,
        icon: icon,
        customIcon: customIcon,
        iconColor: iconColor,
        iconBackgroundColor: iconBackgroundColor,
        confirmButtonColor: confirmButtonColor,
        confirmTextColor: confirmTextColor,
        onCancel: onCancel,
        onConfirm: onConfirm,
        showIcon: showIcon,
        barrierDismissible: barrierDismissible,
      );
    },
  );
}
