import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomProfileCardWidget extends StatefulWidget {
  final String name;
  final String zodiacName;
  final IconData zodiacIcon;
  final bool isMe;
  final bool isOnline;
  final VoidCallback? onTap;

  const CustomProfileCardWidget({
    super.key,
    required this.name,
    required this.zodiacName,
    required this.zodiacIcon,
    this.isMe = false,
    this.isOnline = true,
    this.onTap,
  });

  @override
  State<CustomProfileCardWidget> createState() =>
      _CustomProfileCardWidgetState();
}

class _CustomProfileCardWidgetState extends State<CustomProfileCardWidget> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (!mounted) return;

    setState(() {
      _isPressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) {
        _setPressed(false);
        widget.onTap?.call();
      },
      onTapCancel: () => _setPressed(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        width: AppSizes.w150,
        padding: EdgeInsets.all(AppSizes.p12),
        decoration: BoxDecoration(
          color: _isPressed
              ? AppColors.champagne.withValues(alpha: 0.15)
              : colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSizes.radius8),
          border: Border.all(
            color: _isPressed
                ? AppColors.champagne
                : colorScheme.outline.withValues(alpha: 0.1),
            width: _isPressed ? AppSizes.thickStroke : AppSizes.thinStroke,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.espresso.withValues(
                alpha: _isPressed ? 0.12 : 0.05,
              ),
              blurRadius: _isPressed ? 14 : 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Top row
            Align(alignment: Alignment.topRight, child: _buildOnlineStatus()),

            // Name
            Text(
              widget.isMe ? '${widget.name} (You)' : widget.name,
              textAlign: TextAlign.start,
              style: AppTextStyles.bodyLarge.copyWith(
                fontFamily: AppTextStyles.headingFont,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),

            SizedBox(height: AppSizes.space8),

            // Zodiac
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  widget.zodiacIcon,
                  size: AppSizes.icon14,
                  color: AppColors.champagne,
                ),

                SizedBox(width: AppSizes.w6),

                Flexible(
                  child: Text(
                    widget.zodiacName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.labelSmall.copyWith(
                      fontWeight: FontWeight.w500,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnlineStatus() {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 4.h),
      // decoration: BoxDecoration(
      //   color: AppColors.gold.withValues(alpha: 0.08),
      //   borderRadius: BorderRadius.circular(20.r),
      //   border: Border.all(color: AppColors.gold.withValues(alpha: 0.5)),
      // ),
      // child: Row(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //     Container(
      // width: AppSizes.w8,
      // height: AppSizes.h8,
      // decoration: BoxDecoration(
      //   shape: BoxShape.circle,
      //   color: widget.isOnline
      //       ? AppColors.goldDark
      //       : AppColors.darkOutlineVariant.withValues(alpha: 0.3),
      // ),
    );
    // SizedBox(width: 4.w),
    // Text(
    //   widget.isOnline ? 'Online' : 'Offline',
    //   style: TextStyle(
    //     fontSize: 8.sp,
    //     fontWeight: FontWeight.w700,
    //     color: widget.isOnline
    //         ? AppColors.darkGoldContainer
    //         : Colors.grey,
    //   ),
    // ),
    // ],
    // ),
    // );
    // );
  }
}
