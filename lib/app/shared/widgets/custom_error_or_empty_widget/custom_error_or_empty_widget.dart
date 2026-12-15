import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomErrorOrEmptyWidget extends StatelessWidget {
  final String message;
  final Widget? action;
  final Widget? icon;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final MainAxisAlignment mainAxisAlignment;

  const CustomErrorOrEmptyWidget({
    required this.message,
    this.action,
    this.icon,
    this.width,
    this.padding,
    this.mainAxisAlignment = MainAxisAlignment.center,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      child: SizedBox(
        width: width ?? MediaQuery.sizeOf(context).width * 0.9,
        child: Padding(
          padding:
              padding ??
              EdgeInsets.symmetric(
                horizontal: AppSizes.p16,
                vertical: AppSizes.p8,
              ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: mainAxisAlignment,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Container(
                  padding: EdgeInsets.all(AppSizes.p16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.champagne.withValues(alpha: 0.12),
                    border: Border.all(
                      color: AppColors.champagne.withValues(alpha: 0.25),
                      width: AppSizes.thinStroke,
                    ),
                  ),
                  child: icon!,
                ),
                SizedBox(height: AppSizes.space16),
              ],

              Text(
                message,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
              ),

              if (action != null) ...[
                SizedBox(height: AppSizes.space16),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
