// ignore_for_file: use_null_aware_elements

import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomAppbarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomAppbarWidget({
    super.key,
    this.title,
    this.titleSpacing,
    this.appBarTitle,
    this.showLogo = false,
    this.logo,
    this.leadingIcon,
    this.actions,
    this.customIconWidget,
    this.leading,
    this.leadingWidth,
    this.centerTitle = false,
    this.backgroundColor = AppColors.surface,
    this.borderColor = AppColors.outlineVariant,
    this.automaticallyImplyLeading = false,
    this.onBackPressed,
    this.showNotification = false,
    this.onNotificationTap,
    this.showNotificationBadge = false,
    this.notificationColor,
    this.notificationIcon,
    this.customNotificationIcon,
  });

  // TITLE
  final String? title;
  final double? titleSpacing;
  final Widget? appBarTitle;

  // LOGO
  final bool showLogo;
  final String? logo;

  // LEADING
  final IconData? leadingIcon;
  final Widget? leading;
  final double? leadingWidth;
  final bool automaticallyImplyLeading;
  final VoidCallback? onBackPressed;

  // ACTIONS
  final List<Widget>? actions;
  final Widget? customIconWidget;

  // ALIGNMENT
  final bool centerTitle;

  // COLORS
  final Color backgroundColor;
  final Color borderColor;

  // NOTIFICATION
  final IconData? notificationIcon;
  final Widget? customNotificationIcon;
  final bool showNotification;
  final VoidCallback? onNotificationTap;
  final bool showNotificationBadge;
  final Color? notificationColor;

  @override
  Size get preferredSize => Size.fromHeight(AppSizes.appBarHeight);

  Widget _buildAsset(String assetPath, {BoxFit fit = BoxFit.contain}) {
    final extension = assetPath.split('.').last.toLowerCase();

    if (extension == 'svg') {
      return SvgPicture.asset(
        assetPath,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
      );
    }

    return Image.asset(
      assetPath,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppBar(
      backgroundColor: backgroundColor,
      foregroundColor: colorScheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      shape: Border(
        bottom: BorderSide(color: borderColor, width: AppSizes.thinStroke),
      ),
      centerTitle: centerTitle,
      titleSpacing: titleSpacing ?? 0,
      actionsPadding: EdgeInsets.only(
        right: AppSizes.responsiveHorizontalPadding,
      ),
      automaticallyImplyLeading: automaticallyImplyLeading,

      // LEADING
      leadingWidth: leading != null ? leadingWidth : 0,
      leading:
          leading ??
          (onBackPressed != null
              ? IconButton(
                  onPressed: onBackPressed,
                  icon: Icon(
                    leadingIcon ?? Icons.arrow_back_rounded,
                    color: colorScheme.onSurface,
                    size: AppSizes.isTablet ? AppSizes.icon22 : AppSizes.icon20,
                  ),
                )
              : leadingIcon != null
              ? Icon(
                  leadingIcon,
                  color: colorScheme.onSurface,
                  size: AppSizes.isTablet ? AppSizes.icon24 : AppSizes.icon22,
                )
              : null),

      // TITLE
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showLogo && logo != null) ...[
            Container(
              width: AppSizes.appBarLogoSize,
              height: AppSizes.appBarLogoSize,
              padding: EdgeInsets.all(
                AppSizes.isTablet
                    ? AppSizes.icon8
                    : AppSizes.isSmallPhone
                    ? AppSizes.icon6
                    : AppSizes.icon8,
              ),
              child: _buildAsset(logo!),
            ),
          ],

          Flexible(
            child:
                appBarTitle ??
                (title != null
                    ? Text(
                        title!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.headlineMedium.copyWith(
                          fontSize: AppSizes.appBarTitleSize,
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    : const SizedBox.shrink()),
          ),
        ],
      ),

      // ACTIONS + NOTIFICATION
      actions: [
        if (customIconWidget != null) customIconWidget!,

        if (actions != null) ...actions!,

        if (showNotification)
          _NotificationActionIcon(
            onTap: onNotificationTap,
            showBadge: showNotificationBadge,
            color: notificationColor,
            notificationIcon: notificationIcon,
            customIconWidget: customNotificationIcon,
          ),
      ],
    );
  }
}

// NOTIFICATION ACTION

class _NotificationActionIcon extends StatelessWidget {
  const _NotificationActionIcon({
    required this.onTap,
    required this.showBadge,
    this.color,
    required this.notificationIcon,
    required this.customIconWidget,
  });

  final VoidCallback? onTap;
  final bool showBadge;
  final Color? color;

  final IconData? notificationIcon;
  final Widget? customIconWidget;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final Color iconColor = color ?? colorScheme.onSurface;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: onTap,
          splashRadius: AppSizes.radius20,
          constraints: BoxConstraints(
            minWidth: AppSizes.w40,
            minHeight: AppSizes.w40,
          ),
          padding: EdgeInsets.all(AppSizes.p8),
          icon:
              customIconWidget ??
              Icon(
                notificationIcon ?? Icons.notifications_outlined,
                color: iconColor,
                size: AppSizes.h24,
              ),
        ),

        if (showBadge)
          Positioned(
            right: AppSizes.w12,
            top: AppSizes.w12,
            child: Container(
              width: AppSizes.w8,
              height: AppSizes.h8,
              decoration: BoxDecoration(
                color: AppColors.error,
                shape: BoxShape.circle,
                border: Border.all(color: colorScheme.surface, width: 1),
              ),
            ),
          ),
      ],
    );
  }
}
