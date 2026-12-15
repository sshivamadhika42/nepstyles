import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';

class CustomSocialAuthButtonWidget extends StatelessWidget {
  final String icon;
  final VoidCallback? onPressed;
  final bool isLoading;

  const CustomSocialAuthButtonWidget({
    super.key,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: AppSizes.w56,
        height: AppSizes.h56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.black.withValues(alpha: 0.2),
            width: AppSizes.w1,
          ),
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  width: AppSizes.w20,
                  height: AppSizes.h20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5.w,
                    color: AppColors.black.withValues(alpha: 0.3),
                  ),
                )
              : SvgPicture.asset(
                  icon,
                  width: AppSizes.w28,
                  height: AppSizes.h32,
                ),
        ),
      ),
    );
  }
}
