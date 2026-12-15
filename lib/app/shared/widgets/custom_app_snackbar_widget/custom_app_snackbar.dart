import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

enum CustomAppSnackbarType { success, error, warning, info, custom }

class AppSnackbar extends StatefulWidget {
  const AppSnackbar({
    super.key,
    required this.message,
    this.title,
    this.type = CustomAppSnackbarType.info,
    this.icon,
    this.backgroundColor,
    this.iconColor,
    this.duration = const Duration(seconds: 3),
    this.actionLabel,
    this.onAction,
    this.onDismiss,
  });

  final String message;
  final String? title;
  final CustomAppSnackbarType type;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? iconColor;
  final Duration duration;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onDismiss;

  IconData get resolvedIcon {
    if (icon != null) return icon!;

    switch (type) {
      case CustomAppSnackbarType.success:
        return Icons.check_circle_rounded;

      case CustomAppSnackbarType.error:
        return Icons.error_rounded;

      case CustomAppSnackbarType.warning:
        return Icons.warning_rounded;

      case CustomAppSnackbarType.info:
        return Icons.info_rounded;

      case CustomAppSnackbarType.custom:
        return Icons.notifications_rounded;
    }
  }

  Color get resolvedAccentColor {
    if (iconColor != null) return iconColor!;

    switch (type) {
      case CustomAppSnackbarType.success:
        return const Color(0xFF65B98A);

      case CustomAppSnackbarType.error:
        return AppColors.error;

      case CustomAppSnackbarType.warning:
        return const Color(0xFFE5AD58);

      case CustomAppSnackbarType.info:
        return AppColors.champagne;

      case CustomAppSnackbarType.custom:
        return AppColors.gold;
    }
  }

  Color get resolvedBackgroundColor {
    if (backgroundColor != null) return backgroundColor!;

    switch (type) {
      case CustomAppSnackbarType.success:
      case CustomAppSnackbarType.error:
      case CustomAppSnackbarType.warning:
      case CustomAppSnackbarType.info:
      case CustomAppSnackbarType.custom:
        return AppColors.espresso;
    }
  }

  @override
  State<AppSnackbar> createState() => _AppSnackbarState();
}

class _AppSnackbarState extends State<AppSnackbar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;

  bool _dismissed = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
      reverseDuration: const Duration(milliseconds: 250),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _show();
  }

  Future<void> _show() async {
    await _controller.forward();

    if (!mounted) return;

    await Future.delayed(widget.duration);

    if (!mounted) return;

    await _dismiss();
  }

  Future<void> _dismiss() async {
    if (_dismissed) return;

    _dismissed = true;

    await _controller.reverse();

    if (!mounted) return;

    widget.onDismiss?.call();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: AppSizes.p16,
            right: AppSizes.p16,
            top: AppSizes.p8,
          ),
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Material(
                color: Colors.transparent,
                child: _buildContent(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final accentColor = widget.resolvedAccentColor;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.p12,
        vertical: AppSizes.p12,
      ),
      decoration: BoxDecoration(
        color: widget.resolvedBackgroundColor,
        borderRadius: BorderRadius.circular(AppSizes.radius16),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.4),
          width: AppSizes.thinStroke,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.espresso.withValues(alpha: 0.25),
            blurRadius: AppSizes.radius24,
            offset: Offset(0, AppSizes.h10),
          ),
          BoxShadow(
            color: accentColor.withValues(alpha: 0.10),
            blurRadius: AppSizes.radius18,
            spreadRadius: 1.r,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: AppSizes.w40,
            height: AppSizes.h40,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.14),
              shape: BoxShape.circle,
              border: Border.all(color: accentColor.withValues(alpha: 0.2)),
            ),
            child: Icon(
              widget.resolvedIcon,
              color: accentColor,
              size: AppSizes.icon22,
            ),
          ),

          SizedBox(width: AppSizes.p12),

          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.title != null &&
                    widget.title!.trim().isNotEmpty) ...[
                  Text(
                    widget.title!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.titleSmall.copyWith(
                      color: AppColors.ivory,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2.h),
                ],

                Text(
                  widget.message,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.ivory.withValues(alpha: 0.78),
                    fontWeight: FontWeight.w400,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),

          if (widget.actionLabel != null && widget.onAction != null) ...[
            SizedBox(width: AppSizes.p8),

            TextButton(
              onPressed: () {
                widget.onAction?.call();
                _dismiss();
              },
              style: TextButton.styleFrom(
                foregroundColor: accentColor,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.p8,
                  vertical: AppSizes.p4,
                ),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                widget.actionLabel!,
                style: AppTextStyles.labelSmall.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],

          SizedBox(width: 2.w),

          GestureDetector(
            onTap: _dismiss,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: EdgeInsets.all(AppSizes.p4),
              child: Icon(
                Icons.close_rounded,
                color: AppColors.ivory.withValues(alpha: 0.55),
                size: AppSizes.icon18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
