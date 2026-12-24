import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomTabSelectorWidget<T> extends StatelessWidget {
  final List<T> items;
  final T selectedItem;

  final String Function(T item) labelBuilder;
  final Widget Function(T item)? subLabelBuilder;
  final IconData Function(T item)? iconBuilder;
  final ValueChanged<T> onChanged;

  // Layout
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? tabPadding;
  final EdgeInsetsGeometry? mainContainerPadding;
  final double? tabHeight;
  final double? tabWidth;
  final double? spacing;

  // Column Alignment
  final MainAxisSize? columnMainAxisSize;
  final MainAxisAlignment? columnMainAxisAlignment;
  final CrossAxisAlignment? columnCrossAxisAlignment;

  // Row Alignment
  final MainAxisSize? rowMainAxisSize;
  final MainAxisAlignment? rowMainAxisAlignment;
  final CrossAxisAlignment? rowCrossAxisAlignment;

  // Shape
  final double? borderRadius;
  final double? borderWidth;
  final Color? mainContainerColors;
  final Color? mainContainerBorderColor;
  final double? mainContainerBorderRadius;

  // Text
  final double? fontSize;
  final TextStyle? labelTextStyle;
  final bool scaleLabelToFit;
  final FontWeight? selectedFontWeight;
  final FontWeight? unselectedFontWeight;

  // Colors
  final Color? backgroundColor;
  final Color? selectedBackgroundColor;
  final Color? borderColor;
  final Color? selectedBorderColor;
  final Color? textColor;
  final Color? selectedTextColor;
  final Color? iconColor;
  final Color? selectedIconColor;

  // Icon
  final double? iconSize;
  final double? iconTextSpacing;

  // Animation
  final Duration animationDuration;
  final double pressedScale;

  const CustomTabSelectorWidget({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.labelBuilder,
    required this.onChanged,
    this.subLabelBuilder,
    this.iconBuilder,

    // Layout
    this.padding,
    this.tabPadding,
    this.mainContainerPadding,
    this.tabHeight,
    this.tabWidth,
    this.spacing,

    // Column Alignment
    this.columnMainAxisSize,
    this.columnMainAxisAlignment,
    this.columnCrossAxisAlignment,

    // Row Alignment
    this.rowMainAxisSize,
    this.rowMainAxisAlignment,
    this.rowCrossAxisAlignment,

    // Shape
    this.borderRadius,
    this.borderWidth,
    this.mainContainerColors,
    this.mainContainerBorderColor,
    this.mainContainerBorderRadius,

    // Text
    this.fontSize,
    this.labelTextStyle,
    this.scaleLabelToFit = false,
    this.selectedFontWeight,
    this.unselectedFontWeight,

    // Colors
    this.backgroundColor,
    this.selectedBackgroundColor,
    this.borderColor,
    this.selectedBorderColor,
    this.textColor,
    this.selectedTextColor,
    this.iconColor,
    this.selectedIconColor,

    // Icon
    this.iconSize,
    this.iconTextSpacing,

    // Animation
    this.animationDuration = const Duration(milliseconds: 180),
    this.pressedScale = 0.96,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Container(
        padding: mainContainerPadding ?? EdgeInsets.all(AppSizes.p0),
        decoration: BoxDecoration(
          color: mainContainerColors,
          border: Border.all(
            width: AppSizes.thinStroke,
            color: mainContainerBorderColor ?? colorScheme.outline,
          ),
          borderRadius: BorderRadius.circular(
            mainContainerBorderRadius ?? AppSizes.radius8,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int index = 0; index < items.length; index++) ...[
              _CustomTabItem<T>(
                label: labelBuilder(items[index]),
                subLabel: subLabelBuilder?.call(items[index]),
                icon: iconBuilder?.call(items[index]),
                isSelected: items[index] == selectedItem,
                onTap: () => onChanged(items[index]),

                // Layout
                tabPadding: tabPadding,
                mainContainerPadding: mainContainerPadding,

                tabHeight: tabHeight,
                tabWidth: tabWidth,

                // Column Alignment
                columnMainAxisSize: columnMainAxisSize,
                columnMainAxisAlignment: columnMainAxisAlignment,
                columnCrossAxisAlignment: columnCrossAxisAlignment,

                // Row Alignment
                rowMainAxisSize: rowMainAxisSize,
                rowMainAxisAlignment: rowMainAxisAlignment,
                rowCrossAxisAlignment: rowCrossAxisAlignment,

                // Shape
                borderRadius: borderRadius,
                borderWidth: borderWidth,

                // Text
                fontSize: fontSize,
                labelTextStyle: labelTextStyle,
                scaleLabelToFit: scaleLabelToFit,
                selectedFontWeight: selectedFontWeight,
                unselectedFontWeight: unselectedFontWeight,

                // Colors
                backgroundColor: backgroundColor ?? colorScheme.surface,
                selectedBackgroundColor:
                    selectedBackgroundColor ?? colorScheme.primary,
                borderColor: borderColor ?? Colors.transparent,
                selectedBorderColor: selectedBorderColor ?? Colors.transparent,
                textColor: textColor ?? colorScheme.onSurfaceVariant,
                selectedTextColor: selectedTextColor ?? colorScheme.onPrimary,
                iconColor: iconColor ?? colorScheme.onSurfaceVariant,
                selectedIconColor: selectedIconColor ?? colorScheme.onPrimary,

                // Icon
                iconSize: iconSize,
                iconTextSpacing: iconTextSpacing,

                // Animation
                animationDuration: animationDuration,
                pressedScale: pressedScale,
              ),

              if (index != items.length - 1)
                SizedBox(width: spacing ?? AppSizes.w8),
            ],
          ],
        ),
      ),
    );
  }
}

class _CustomTabItem<T> extends StatelessWidget {
  final String label;
  final Widget? subLabel;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;

  // Layout
  final EdgeInsetsGeometry? tabPadding;
  final EdgeInsetsGeometry? mainContainerPadding;
  final double? tabHeight;
  final double? tabWidth;

  // Column Alignment
  final MainAxisSize? columnMainAxisSize;
  final MainAxisAlignment? columnMainAxisAlignment;
  final CrossAxisAlignment? columnCrossAxisAlignment;

  // Row Alignment
  final MainAxisSize? rowMainAxisSize;
  final MainAxisAlignment? rowMainAxisAlignment;
  final CrossAxisAlignment? rowCrossAxisAlignment;

  // Shape
  final double? borderRadius;
  final double? borderWidth;

  // Text
  final double? fontSize;
  final TextStyle? labelTextStyle;
  final bool scaleLabelToFit;
  final FontWeight? selectedFontWeight;
  final FontWeight? unselectedFontWeight;

  // Colors
  final Color backgroundColor;
  final Color selectedBackgroundColor;
  final Color borderColor;
  final Color selectedBorderColor;
  final Color textColor;
  final Color selectedTextColor;
  final Color iconColor;
  final Color selectedIconColor;

  // Icon
  final double? iconSize;
  final double? iconTextSpacing;

  // Animation
  final Duration animationDuration;
  final double pressedScale;

  const _CustomTabItem({
    required this.label,
    required this.subLabel,
    required this.icon,
    required this.isSelected,
    required this.onTap,

    // Layout
    required this.tabPadding,
    required this.mainContainerPadding,
    required this.tabHeight,
    required this.tabWidth,

    // Column Alignment
    required this.columnMainAxisSize,
    required this.columnMainAxisAlignment,
    required this.columnCrossAxisAlignment,

    // Row Alignment
    required this.rowMainAxisSize,
    required this.rowMainAxisAlignment,
    required this.rowCrossAxisAlignment,

    // Shape
    required this.borderRadius,
    required this.borderWidth,

    // Text
    required this.fontSize,
    required this.labelTextStyle,
    required this.scaleLabelToFit,
    required this.selectedFontWeight,
    required this.unselectedFontWeight,

    // Colors
    required this.backgroundColor,
    required this.selectedBackgroundColor,
    required this.borderColor,
    required this.selectedBorderColor,
    required this.textColor,
    required this.selectedTextColor,
    required this.iconColor,
    required this.selectedIconColor,

    // Icon
    required this.iconSize,
    required this.iconTextSpacing,

    // Animation
    required this.animationDuration,
    required this.pressedScale,
  });

  @override
  Widget build(BuildContext context) {
    final currentTextColor = isSelected ? selectedTextColor : textColor;

    final currentIconColor = isSelected ? selectedIconColor : iconColor;

    final currentFontWeight = isSelected
        ? selectedFontWeight ?? FontWeight.w600
        : unselectedFontWeight ?? FontWeight.w500;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedScale(
        scale: 1,
        duration: animationDuration,
        child: Container(
          width: tabWidth,
          height: tabHeight,
          padding:
              tabPadding ??
              EdgeInsets.symmetric(
                horizontal: AppSizes.p10,
                vertical: AppSizes.p6,
              ),
          decoration: BoxDecoration(
            color: isSelected ? selectedBackgroundColor : backgroundColor,
            borderRadius: BorderRadius.circular(
              borderRadius ?? AppSizes.radius8,
            ),
            border: Border.all(
              color: isSelected ? selectedBorderColor : borderColor,
              width: borderWidth ?? AppSizes.thinStroke,
            ),
          ),
          child: Column(
            mainAxisSize: columnMainAxisSize ?? MainAxisSize.min,
            mainAxisAlignment:
                columnMainAxisAlignment ?? MainAxisAlignment.center,
            crossAxisAlignment:
                columnCrossAxisAlignment ?? CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: rowMainAxisSize ?? MainAxisSize.min,
                mainAxisAlignment:
                    rowMainAxisAlignment ?? MainAxisAlignment.center,
                crossAxisAlignment:
                    rowCrossAxisAlignment ?? CrossAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon,
                      size: iconSize ?? AppSizes.icon16,
                      color: currentIconColor,
                    ),
                    SizedBox(width: iconTextSpacing ?? AppSizes.w4),
                  ],
                  Flexible(
                    child: AnimatedDefaultTextStyle(
                      duration: animationDuration,
                      style: (labelTextStyle ?? AppTextStyles.labelMedium)
                          .copyWith(
                            fontSize: fontSize ?? AppSizes.labelMedium,
                            fontWeight: currentFontWeight,
                            color: currentTextColor,
                          ),
                      child: scaleLabelToFit
                          ? FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                label,
                                maxLines: 1,
                                textAlign: TextAlign.center,
                              ),
                            )
                          : Text(
                              label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                    ),
                  ),
                ],
              ),
              if (subLabel != null) ...[
                SizedBox(height: AppSizes.h2),
                subLabel!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
