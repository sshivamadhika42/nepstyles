import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomUpgradeToPaidWidget extends StatelessWidget {
  // Main Card
  final Widget? lockIcon;
  final String? title;
  final String? subtitle;
  final String? upgradeButtonText;
  final VoidCallback? onUpgrade;

  // Bottom Buttons
  final String? firstButtonText;
  final String? secondButtonText;
  final VoidCallback? onFirstButtonTap;
  final VoidCallback? onSecondButtonTap;

  // Regenerate
  final String? regenerateText;
  final VoidCallback? onRegenerate;

  // Card Layout
  final EdgeInsetsGeometry? cardPadding;
  final EdgeInsetsGeometry? outerPadding;
  final double? cardBorderRadius;
  final double? cardBorderWidth;
  final Color? cardBorderColor;
  final Color? cardBackgroundColor;

  // Spacing
  final double? iconTitleSpacing;
  final double? titleSubtitleSpacing;
  final double? subtitleButtonSpacing;
  final double? cardBottomSpacing;
  final double? buttonsRegenerateSpacing;
  final double? buttonSpacing;

  // Icon
  final double? iconSize;
  final Color? iconColor;

  // Text Styles
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final TextStyle? upgradeButtonStyle;
  final TextStyle? bottomButtonStyle;
  final TextStyle? regenerateStyle;

  // Upgrade Button
  final ButtonStyle? upgradeButtonStyleOverride;
  final Color? upgradeButtonBackgroundColor;
  final Color? upgradeButtonForegroundColor;
  final double? upgradeButtonElevation;

  // Bottom Buttons
  final ButtonStyle? bottomButtonStyleOverride;
  final Color? bottomButtonBackgroundColor;
  final Color? bottomButtonBorderColor;
  final Color? bottomButtonPressedBorderColor;

  // Regenerate
  final bool showRegenerate;

  const CustomUpgradeToPaidWidget({
    super.key,
    this.lockIcon,
    this.title,
    this.subtitle,
    this.upgradeButtonText,
    this.onUpgrade,
    this.firstButtonText,
    this.secondButtonText,
    this.onFirstButtonTap,
    this.onSecondButtonTap,
    this.regenerateText,
    this.onRegenerate,
    this.cardPadding,
    this.outerPadding,
    this.cardBorderRadius,
    this.cardBorderWidth,
    this.cardBorderColor,
    this.cardBackgroundColor,
    this.iconTitleSpacing,
    this.titleSubtitleSpacing,
    this.subtitleButtonSpacing,
    this.cardBottomSpacing,
    this.buttonsRegenerateSpacing,
    this.buttonSpacing,
    this.iconSize,
    this.iconColor,
    this.titleStyle,
    this.subtitleStyle,
    this.upgradeButtonStyle,
    this.bottomButtonStyle,
    this.regenerateStyle,
    this.upgradeButtonStyleOverride,
    this.upgradeButtonBackgroundColor,
    this.upgradeButtonForegroundColor,
    this.upgradeButtonElevation,
    this.bottomButtonStyleOverride,
    this.bottomButtonBackgroundColor,
    this.bottomButtonBorderColor,
    this.bottomButtonPressedBorderColor,
    this.showRegenerate = true,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: outerPadding,
      child: Column(
        children: [
          _buildUpgradeCard(context),

          if (firstButtonText != null || secondButtonText != null) ...[
            SizedBox(height: cardBottomSpacing ?? AppSizes.space16),
            _buildBottomButtons(context),
          ],

          if (showRegenerate && regenerateText != null) ...[
            SizedBox(height: buttonsRegenerateSpacing ?? AppSizes.space16),
            _buildRegenerateButton(context),
          ],
        ],
      ),
    );
  }

  // Upgrade Card
  Widget _buildUpgradeCard(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding:
          cardPadding ??
          EdgeInsets.symmetric(
            horizontal: AppSizes.horizontalPadding,
            vertical: AppSizes.verticalPadding,
          ),
      decoration: BoxDecoration(
        color:
            cardBackgroundColor ??
            (isDark ? AppColors.darkSurface : AppColors.surface),
        border: Border.all(
          color:
              cardBorderColor ??
              (isDark
                  ? AppColors.darkOutline.withValues(alpha: 0.3)
                  : AppColors.outline.withValues(alpha: 0.3)),
          width: cardBorderWidth ?? AppSizes.thinStroke,
        ),
        borderRadius: BorderRadius.circular(
          cardBorderRadius ?? AppSizes.radius8,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          lockIcon ??
              Icon(
                Icons.lock,
                size: iconSize ?? AppSizes.icon32,
                color: iconColor ?? AppColors.gold,
              ),

          SizedBox(height: iconTitleSpacing ?? AppSizes.space12),

          if (title != null)
            Text(
              title!,
              textAlign: TextAlign.center,
              style:
                  titleStyle ??
                  AppTextStyles.titleLarge.copyWith(
                    color: theme.colorScheme.onSurface,
                    height: 1.3,
                  ),
            ),

          if (title != null && subtitle != null)
            SizedBox(height: titleSubtitleSpacing ?? AppSizes.space12),

          if (subtitle != null)
            Text(
              subtitle!,
              textAlign: TextAlign.center,
              style:
                  subtitleStyle ??
                  AppTextStyles.bodyMedium.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
            ),

          if (upgradeButtonText != null) ...[
            SizedBox(height: subtitleButtonSpacing ?? AppSizes.space16),
            ElevatedButton(
              onPressed: onUpgrade,
              style: _upgradeButtonStyle(context),
              child: Text(
                upgradeButtonText!,
                style: upgradeButtonStyle ?? AppTextStyles.labelLarge,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // Bottom Buttons
  Widget _buildBottomButtons(BuildContext context) {
    return Row(
      spacing: buttonSpacing ?? AppSizes.space12,
      children: [
        if (firstButtonText != null)
          Expanded(
            child: ElevatedButton(
              onPressed: onFirstButtonTap,
              style: _bottomButtonStyle(context),
              child: Text(
                firstButtonText!,
                style: bottomButtonStyle ?? AppTextStyles.labelMedium,
              ),
            ),
          ),

        if (secondButtonText != null)
          Expanded(
            child: ElevatedButton(
              onPressed: onSecondButtonTap,
              style: _bottomButtonStyle(context),
              child: Text(
                secondButtonText!,
                style: bottomButtonStyle ?? AppTextStyles.labelMedium,
              ),
            ),
          ),
      ],
    );
  }

  // Regenerate
  Widget _buildRegenerateButton(BuildContext context) {
    return GestureDetector(
      onTap: onRegenerate,
      child: Text(
        regenerateText!,
        style:
            regenerateStyle ??
            AppTextStyles.labelSmall.copyWith(
              color: AppColors.gold,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }

  // Upgrade Button Style
  ButtonStyle _upgradeButtonStyle(BuildContext context) {
    final theme = Theme.of(context);

    return (upgradeButtonStyleOverride ??
            theme.elevatedButtonTheme.style ??
            const ButtonStyle())
        .copyWith(
          elevation: WidgetStatePropertyAll(upgradeButtonElevation ?? 0),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          backgroundColor: upgradeButtonBackgroundColor == null
              ? null
              : WidgetStatePropertyAll(upgradeButtonBackgroundColor),
          foregroundColor: upgradeButtonForegroundColor == null
              ? null
              : WidgetStatePropertyAll(upgradeButtonForegroundColor),
        );
  }

  // Bottom Button Style
  ButtonStyle _bottomButtonStyle(BuildContext context) {
    final theme = Theme.of(context);

    return (bottomButtonStyleOverride ??
            theme.outlinedButtonTheme.style ??
            const ButtonStyle())
        .copyWith(
          elevation: const WidgetStatePropertyAll(0),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          backgroundColor: WidgetStatePropertyAll(
            bottomButtonBackgroundColor ??
                theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.2,
                ),
          ),
          side: WidgetStateProperty.resolveWith<BorderSide>((states) {
            if (states.contains(WidgetState.pressed)) {
              return BorderSide(
                width: AppSizes.thickStroke,
                color:
                    bottomButtonPressedBorderColor ??
                    theme.colorScheme.outline.withValues(alpha: 0.5),
              );
            }

            return BorderSide(
              width: AppSizes.thinStroke,
              color:
                  bottomButtonBorderColor ??
                  theme.colorScheme.outline.withValues(alpha: 0.2),
            );
          }),
        );
  }
}
