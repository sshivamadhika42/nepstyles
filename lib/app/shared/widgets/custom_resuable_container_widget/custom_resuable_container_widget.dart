import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/shared/widgets/custom_resuable_container_config_widget/custom_resuable_container_config_widget.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomResuableContainerWidget extends StatefulWidget {
  final String? title;
  final String? description;
  final String? slug;
  final String? secondaryTitle;
  final String? meaning;

  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  final VoidCallback? onLike;
  final VoidCallback? onDislike;

  final int? likeCount;
  final int? dislikeCount;

  final bool showLike;
  final bool showDislike;
  final bool showActionSection;

  final IconData? icon;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final bool showIcon;

  final Color? cardColor;
  final Color? borderColor;
  final Color? activeCardColor;
  final Color? activeBorderColor;

  final EdgeInsetsGeometry? padding;
  final double? borderRadius;

  final bool showSlug;
  final bool showShadow;

  final int? maxTitleLines;
  final int? maxDescriptionLines;
  final int? maxMeaningLines;

  final Widget? topWidget;
  final Widget? leadingWidget;
  final Widget? trailingWidget;
  final Widget? middleWidget;
  final Widget? bottomWidget;

  const CustomResuableContainerWidget({
    super.key,
    this.title,
    this.description,
    this.slug,
    this.secondaryTitle,
    this.meaning,
    this.onTap,
    this.onLongPress,
    this.onLike,
    this.onDislike,
    this.likeCount,
    this.dislikeCount,
    this.showLike = true,
    this.showDislike = true,
    this.showActionSection = false,
    this.icon,
    this.iconColor,
    this.iconBackgroundColor,
    this.showIcon = true,
    this.cardColor,
    this.borderColor,
    this.activeCardColor,
    this.activeBorderColor,
    this.padding,
    this.borderRadius,
    this.showSlug = true,
    this.showShadow = true,
    this.maxTitleLines = 1,
    this.maxDescriptionLines = 3,
    this.maxMeaningLines = 3,
    this.topWidget,
    this.leadingWidget,
    this.trailingWidget,
    this.middleWidget,
    this.bottomWidget,
  });

  @override
  State<CustomResuableContainerWidget> createState() =>
      _CustomResuableContainerWidgetState();
}

class _CustomResuableContainerWidgetState
    extends State<CustomResuableContainerWidget> {
  bool _isHovered = false;
  bool _isPressed = false;

  bool get _isActive => _isHovered || _isPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final config = widget.slug != null
        ? CustomResuableContainerConfigWidget.fromSlug(widget.slug!)
        : null;

    final hasIcon = widget.icon != null || config?.icon != null;

    final baseCardColor = widget.cardColor ?? colorScheme.surface;

    final activeCardColor =
        widget.activeCardColor ??
        config?.slugColor.withValues(alpha: 0.05) ??
        baseCardColor;

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) {
        setState(() => _isHovered = true);
      },
      onExit: (_) {
        setState(() => _isHovered = false);
      },
      child: GestureDetector(
        onTapDown: (_) {
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          setState(() => _isPressed = false);
        },
        onTapCancel: () {
          setState(() => _isPressed = false);
        },
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: AnimatedScale(
          scale: _isPressed ? 0.98 : 1.0,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            width: double.infinity,
            padding:
                widget.padding ??
                EdgeInsets.symmetric(
                  vertical: AppSizes.cardPadding,
                  horizontal: AppSizes.cardPadding,
                ),
            decoration: BoxDecoration(
              color: _isActive ? activeCardColor : baseCardColor,
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? AppSizes.radius8,
              ),
              border: Border.all(
                color:
                    widget.borderColor ??
                    colorScheme.outline.withValues(alpha: 0.2),
                width: AppSizes.thinStroke,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.topWidget != null) ...[
                  widget.topWidget!,
                  SizedBox(height: AppSizes.h10),
                ],

                if (widget.leadingWidget != null ||
                    (widget.showIcon && hasIcon) ||
                    (widget.showSlug && widget.slug != null))
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (widget.leadingWidget != null) widget.leadingWidget!,

                      if (widget.leadingWidget != null &&
                          (widget.showIcon && hasIcon))
                        SizedBox(width: AppSizes.w8),

                      if (widget.showIcon && hasIcon)
                        Container(
                          padding: EdgeInsets.all(AppSizes.p8),
                          decoration: BoxDecoration(
                            color:
                                widget.iconBackgroundColor ??
                                config?.iconBackgroundColor ??
                                colorScheme.surfaceContainerHighest,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            widget.icon ?? config?.icon,
                            size: AppSizes.icon20,
                            color:
                                widget.iconColor ??
                                config?.iconColor ??
                                colorScheme.onSurfaceVariant,
                          ),
                        ),

                      if (widget.showIcon &&
                          hasIcon &&
                          widget.showSlug &&
                          widget.slug != null)
                        SizedBox(width: AppSizes.w8),
                    ],
                  ),

                if (widget.title != null) ...[
                  SizedBox(height: AppSizes.h10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          widget.title!,
                          maxLines: widget.maxTitleLines,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.titleLarge.copyWith(
                            fontFamily: AppTextStyles.headingFont,
                            fontWeight: FontWeight.w600,
                            fontSize: AppSizes.titleLarge,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),

                      if (widget.trailingWidget != null) ...[
                        SizedBox(width: AppSizes.w8),
                        widget.trailingWidget!,
                      ],
                    ],
                  ),
                ],

                if (widget.secondaryTitle != null) ...[
                  SizedBox(height: AppSizes.space4),
                  Text(
                    widget.secondaryTitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],

                if (widget.description != null) ...[
                  SizedBox(height: AppSizes.h4),
                  Text(
                    widget.description!,
                    maxLines: widget.maxDescriptionLines,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontSize: AppSizes.bodySmall,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],

                if (widget.meaning != null) ...[
                  SizedBox(height: AppSizes.space8),
                  Text(
                    widget.meaning!,
                    maxLines: widget.maxMeaningLines,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.1,
                    ),
                  ),
                ],

                if (widget.middleWidget != null) ...[
                  SizedBox(height: AppSizes.space8),
                  widget.middleWidget!,
                ],

                if (widget.showActionSection &&
                    (widget.showLike || widget.showDislike)) ...[
                  SizedBox(height: AppSizes.space16),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.showLike)
                        _buildAction(
                          icon: Icons.thumb_up_outlined,
                          count: widget.likeCount,
                          onTap: widget.onLike,
                          activeColor: AppColors.gold,
                        ),

                      if (widget.showLike && widget.showDislike)
                        SizedBox(width: AppSizes.space16),

                      if (widget.showDislike)
                        _buildAction(
                          icon: Icons.thumb_down_outlined,
                          count: widget.dislikeCount,
                          onTap: widget.onDislike,
                          activeColor: colorScheme.error,
                        ),
                    ],
                  ),
                ],

                if (widget.bottomWidget != null) ...[
                  SizedBox(height: AppSizes.space8),
                  widget.bottomWidget!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAction({
    required IconData icon,
    required int? count,
    required VoidCallback? onTap,
    Color? activeColor,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    final isActive = (count ?? 0) >= 1;

    final activeIcon = icon == Icons.thumb_up_outlined
        ? Icons.thumb_up
        : icon == Icons.thumb_down_outlined
        ? Icons.thumb_down
        : icon;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            isActive ? activeIcon : icon,
            size: AppSizes.icon20,
            color: isActive
                ? (activeColor ?? AppColors.gold)
                : colorScheme.onSurfaceVariant,
          ),
          SizedBox(width: AppSizes.space4),
          Text(
            '${count ?? 0}',
            style: AppTextStyles.bodyMedium.copyWith(
              color: isActive
                  ? (activeColor ?? AppColors.gold)
                  : colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
