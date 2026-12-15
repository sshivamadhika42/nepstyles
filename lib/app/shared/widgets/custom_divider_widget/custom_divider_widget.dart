import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';

class CustomDividerWidget extends StatelessWidget {
  final Widget? middle;

  final Color? dividerColor;
  final double? thickness;

  // LEFT DIVIDER
  final double? leftIndent;
  final double? leftEndIndent;

  // RIGHT DIVIDER
  final double? rightIndent;
  final double? rightEndIndent;

  // OUTER PADDING
  final double? horizontalPadding;

  // SPACE BETWEEN DIVIDER AND MIDDLE
  final double? middleSpacing;

  const CustomDividerWidget({
    super.key,
    this.middle,
    this.dividerColor,
    this.thickness,
    this.leftIndent,
    this.leftEndIndent,
    this.rightIndent,
    this.rightEndIndent,
    this.horizontalPadding,
    this.middleSpacing,
  });

  @override
  Widget build(BuildContext context) {
    final Color color =
        dividerColor ?? AppColors.champagne.withValues(alpha: 0.35);

    // ONLY LINE
    if (middle == null) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding ?? AppSizes.space16,
        ),
        child: Divider(
          color: color,
          thickness: thickness ?? AppSizes.w1,
          indent: leftIndent,
          endIndent: rightEndIndent,
        ),
      );
    }

    // DIVIDER + MIDDLE WIDGET
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding ?? AppSizes.space16,
      ),
      child: Row(
        children: [
          // LEFT DIVIDER
          Expanded(
            child: Divider(
              color: color,
              thickness: thickness ?? AppSizes.w1,
              indent: leftIndent,
              endIndent: leftEndIndent,
            ),
          ),

          SizedBox(width: middleSpacing ?? AppSizes.space12),

          // MIDDLE WIDGET
          Row(mainAxisSize: MainAxisSize.min, children: [middle!]),

          SizedBox(width: middleSpacing ?? AppSizes.space12),

          // RIGHT DIVIDER
          Expanded(
            child: Divider(
              color: color,
              thickness: thickness ?? AppSizes.w1,
              indent: rightIndent,
              endIndent: rightEndIndent,
            ),
          ),
        ],
      ),
    );
  }
}
