import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomBottomNavBarWidget extends StatelessWidget {
  final String label;

  final Widget? icon;
  final Widget? activeIcon;

  final String? iconPath;
  final String? activeIconPath;

  final bool isSelected;
  final VoidCallback onTap;

  const CustomBottomNavBarWidget({
    super.key,
    required this.label,
    this.icon,
    this.activeIcon,
    this.iconPath,
    this.activeIconPath,
    required this.isSelected,
    required this.onTap,
  }) : assert(
         icon != null || iconPath != null,
         'Either icon or iconPath must be provided.',
       );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final selectedColor = AppColors.maroon;
    final unselectedColor = colorScheme.onSurfaceVariant;

    return Material(
      color: Colors.transparent,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 0),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.p6,
            vertical: AppSizes.p8,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                scale: isSelected ? 1.0 : 0.85,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: _buildIcon(context),
              ),

              SizedBox(height: AppSizes.space4),

              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                style: AppTextStyles.labelSmall.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? selectedColor : unselectedColor,
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: AppSizes.w12,
                    color: isSelected ? selectedColor : unselectedColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final selectedWidget = isSelected ? activeIcon : icon;

    final selectedPath = isSelected ? activeIconPath : iconPath;

    final iconColor = isSelected
        ? AppColors.maroon
        : colorScheme.onSurfaceVariant;

    if (selectedWidget != null) {
      return SizedBox(
        height: AppSizes.isSmallPhone ? AppSizes.icon14 : AppSizes.icon16,
        width: AppSizes.isSmallPhone ? AppSizes.icon14 : AppSizes.icon16,
        child: IconTheme(
          data: IconThemeData(color: iconColor),
          child: selectedWidget,
        ),
      );
    }

    if (selectedPath != null) {
      return SvgPicture.asset(
        selectedPath,
        height: AppSizes.isSmallPhone ? AppSizes.icon12 : AppSizes.icon16,
        width: AppSizes.isSmallPhone ? AppSizes.icon14 : AppSizes.icon16,
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
      );
    }

    return const SizedBox.shrink();
  }
}
