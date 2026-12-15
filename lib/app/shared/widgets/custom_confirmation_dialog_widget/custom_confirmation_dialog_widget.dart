import 'dart:async';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';
import 'package:nepstyles/app/theme/app_theme.dart';

class CustomConfirmationDialogWidget extends StatefulWidget {
  final String? title;
  final String? message;

  final String? cancelText;
  final String? confirmText;

  final IconData? icon;
  final Widget? customIcon;

  final Color? iconColor;
  final Color? iconBackgroundColor;
  final Color? confirmButtonColor;
  final Color? confirmTextColor;

  final VoidCallback? onCancel;
  final FutureOr<void> Function()? onConfirm;

  final bool? showIcon;
  final bool? barrierDismissible;

  const CustomConfirmationDialogWidget({
    super.key,
    this.title,
    this.message,
    this.cancelText,
    this.confirmText,
    this.icon,
    this.customIcon,
    this.iconColor,
    this.iconBackgroundColor,
    this.confirmButtonColor,
    this.confirmTextColor,
    this.onCancel,
    this.onConfirm,
    this.showIcon,
    this.barrierDismissible,
  });

  @override
  State<CustomConfirmationDialogWidget> createState() =>
      _CustomConfirmationDialogWidgetState();
}

class _CustomConfirmationDialogWidgetState
    extends State<CustomConfirmationDialogWidget> {
  bool _isLoading = false;

  Future<void> _handleConfirm() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await widget.onConfirm?.call();

      if (!mounted) return;

      context.pop(true);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius20),
        side: BorderSide(
          color: AppColors.champagne.withValues(alpha: 0.2),
          width: AppSizes.thinStroke,
        ),
      ),
      titlePadding: EdgeInsets.fromLTRB(
        AppSizes.p20,
        AppSizes.p20,
        AppSizes.p20,
        AppSizes.p8,
      ),
      contentPadding: EdgeInsets.fromLTRB(
        AppSizes.p20,
        AppSizes.p4,
        AppSizes.p20,
        AppSizes.p8,
      ),
      actionsPadding: EdgeInsets.fromLTRB(
        AppSizes.p20,
        AppSizes.p4,
        AppSizes.p20,
        AppSizes.p16,
      ),

      title: Column(
        children: [
          if (widget.showIcon ?? true) ...[
            Container(
              width: AppSizes.w56,
              height: AppSizes.h52,
              decoration: BoxDecoration(
                color:
                    widget.iconBackgroundColor ??
                    AppColors.champagne.withValues(alpha: 0.14),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.champagne.withValues(alpha: 0.2),
                  width: AppSizes.thinStroke,
                ),
              ),
              child:
                  widget.customIcon ??
                  Icon(
                    widget.icon ?? Icons.help_outline_rounded,
                    color: widget.iconColor ?? AppColors.maroon,
                    size: AppSizes.icon26,
                  ),
            ),
            SizedBox(height: AppSizes.space16),
          ],

          Text(
            widget.title ?? 'Are you sure?',
            textAlign: TextAlign.center,
            style: AppTextStyles.headlineSmall.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),

      content: Text(
        widget.message ?? 'Are you sure you want to continue?',
        textAlign: TextAlign.center,
        style: AppTextStyles.bodySmall.copyWith(
          color: colorScheme.onSurfaceVariant,
          height: 1.1.h,
        ),
      ),

      actions: [
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: AppSizes.buttonHeightSmall,
                child: OutlinedButton(
                  onPressed: () {
                    widget.onCancel?.call();
                    if (context.canPop()) {
                      context.pop(false);
                    }
                  },
                  style: AppTheme.light.outlinedButtonTheme.style?.copyWith(
                    overlayColor: const WidgetStatePropertyAll(
                      Colors.transparent,
                    ),
                    padding: WidgetStatePropertyAll(
                      EdgeInsets.symmetric(vertical: AppSizes.p12),
                    ),
                    side: WidgetStateProperty.resolveWith<BorderSide>((states) {
                      if (states.contains(WidgetState.pressed)) {
                        return BorderSide(
                          width: AppSizes.thickStroke,
                          color: AppColors.champagne.withValues(alpha: 0.6),
                        );
                      }

                      return BorderSide(
                        width: AppSizes.thinStroke,
                        color: AppColors.taupe.withValues(alpha: 0.4),
                      );
                    }),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.radius12),
                      ),
                    ),
                  ),
                  child: Text(
                    widget.cancelText ?? 'Cancel',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(width: AppSizes.space12),

            Expanded(
              child: SizedBox(
                height: AppSizes.buttonHeightSmall,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleConfirm,
                  style: AppTheme.light.elevatedButtonTheme.style?.copyWith(
                    elevation: const WidgetStatePropertyAll(0),
                    overlayColor: const WidgetStatePropertyAll(
                      Colors.transparent,
                    ),
                    backgroundColor: WidgetStatePropertyAll(
                      widget.confirmButtonColor ?? AppColors.maroon,
                    ),
                    foregroundColor: WidgetStatePropertyAll(
                      widget.confirmTextColor ?? AppColors.ivory,
                    ),
                    padding: WidgetStatePropertyAll(
                      EdgeInsets.symmetric(vertical: AppSizes.p12),
                    ),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.radius12),
                      ),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          width: 22.w,
                          height: AppSizes.h24,
                          child: CircularProgressIndicator(
                            strokeWidth: 3.w,
                            color: AppColors.ivory.withValues(alpha: 0.8),
                          ),
                        )
                      : Text(
                          widget.confirmText ?? 'Confirm',
                          style: AppTextStyles.labelLarge.copyWith(
                            color: widget.confirmTextColor ?? AppColors.ivory,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
