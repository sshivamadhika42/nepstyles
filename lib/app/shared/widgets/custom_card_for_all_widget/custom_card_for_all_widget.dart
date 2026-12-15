import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomCardForAllWidget extends StatefulWidget {
  final VoidCallback? onTap;
  final Widget? leading;
  final bool? isLeadingActive;
  final Widget? trailing;

  final Widget? title;
  final Widget? subTitle;

  final double? spaceHight;
  final double? spaceWidth;

  final Border? cardBorder;

  const CustomCardForAllWidget({
    super.key,
    this.onTap,
    this.leading,
    this.trailing,
    this.title,
    this.subTitle,
    this.spaceHight,
    this.spaceWidth,
    this.cardBorder,
    this.isLeadingActive,
  });

  @override
  State<CustomCardForAllWidget> createState() => _CustomCardForAllWidgetState();
}

class _CustomCardForAllWidgetState extends State<CustomCardForAllWidget> {
  // bool _isChatPressed = false;

  Widget? _buildLeading() {
    if (widget.isLeadingActive == false) return null;

    if (widget.leading != null) return widget.leading;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.p6,
        horizontal: AppSizes.p6,
      ),
      decoration: BoxDecoration(
        color: AppColors.maroon,
        borderRadius: BorderRadius.circular(AppSizes.radius8),
      ),
      child: Icon(Icons.school, color: AppColors.ivory, size: AppSizes.icon20),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final Widget? leadingWidget = _buildLeading();
    final double gapWidth = widget.spaceWidth ?? AppSizes.space16;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.verticalPadding,
        horizontal: AppSizes.horizontalPadding,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius8),
        border:
            widget.cardBorder ??
            Border.all(
              color: AppColors.champagne.withValues(alpha: 0.35),
              width: AppSizes.w1,
            ),
      ),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(AppSizes.radius8),
        child: Row(
          children: [
            if (leadingWidget != null) ...[
              leadingWidget,
              SizedBox(width: gapWidth),
            ],

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  widget.title ??
                      Text(
                        'Ask the Guru',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.headlineSmall.copyWith(
                          fontSize: 20.sp,
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                  SizedBox(height: widget.spaceHight ?? AppSizes.h4),

                  widget.subTitle ??
                      Text(
                        'Instant Vedic answers to your questions.',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w400,
                          height: 1.1.h,
                        ),
                      ),
                ],
              ),
            ),

            if (widget.trailing != null) ...[
              SizedBox(width: gapWidth),
              widget.trailing!,
            ],
          ],
        ),
      ),
    );
  }
}
