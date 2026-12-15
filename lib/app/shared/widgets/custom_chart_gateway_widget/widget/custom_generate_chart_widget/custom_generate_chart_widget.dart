import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';
import 'package:nepstyles/app/theme/app_theme.dart';

class CustomGenerateChartWidget extends StatelessWidget {
  final String profileName;
  final VoidCallback onGenerate;
  final double? topSpacing;
  final double? bottomSpacing;
  final double? verticalMargin;
  final double? horizontalMargin;

  final Color? borderColors;

  const CustomGenerateChartWidget({
    super.key,
    required this.profileName,
    required this.onGenerate,
    this.topSpacing,
    this.bottomSpacing,
    this.verticalMargin,
    this.horizontalMargin,
    this.borderColors,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        SizedBox(height: topSpacing ?? 0),

        Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(
            vertical: verticalMargin ?? 0,
            horizontal: horizontalMargin ?? 0,
          ),
          padding: EdgeInsets.symmetric(
            vertical: AppSizes.verticalPadding,
            horizontal: AppSizes.horizontalPadding,
          ),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            border: Border.all(
              color:
                  borderColors ?? AppColors.champagne.withValues(alpha: 0.35),
            ),
            borderRadius: BorderRadius.circular(AppSizes.radius4),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                // AppImages.chartIcon,
                '',
                height: AppSizes.logoSmall,
                colorFilter: const ColorFilter.mode(
                  AppColors.champagne,
                  BlendMode.srcIn,
                ),
              ),

              SizedBox(height: AppSizes.space16),

              Text(
                'No chart generated yet for $profileName',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),

              SizedBox(height: AppSizes.space16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onGenerate,
                  style: AppTheme.light.elevatedButtonTheme.style?.copyWith(
                    elevation: const WidgetStatePropertyAll(0),
                    backgroundColor: const WidgetStatePropertyAll(
                      AppColors.maroon,
                    ),
                    foregroundColor: const WidgetStatePropertyAll(
                      AppColors.ivory,
                    ),
                    overlayColor: const WidgetStatePropertyAll(
                      Colors.transparent,
                    ),
                  ),
                  child: Text(
                    'GENERATE CHART',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.ivory,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: bottomSpacing ?? 0),
      ],
    );
  }
}
