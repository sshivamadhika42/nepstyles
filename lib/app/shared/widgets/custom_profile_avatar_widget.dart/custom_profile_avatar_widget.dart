import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';

class CustomProfileAvatarWidget extends StatelessWidget {
  final String? imageUrl;
  final String? localImage;
  final String? fallbackText;

  final VoidCallback? onTap;

  final double? size;
  final double borderWidth;

  final bool showBorder;
  final bool showDecoration;

  const CustomProfileAvatarWidget({
    super.key,
    this.imageUrl,
    this.localImage,
    this.fallbackText,
    this.onTap,
    this.size,
    this.borderWidth = 1.5,
    this.showBorder = true,
    this.showDecoration = true,
  });

  double get _size => size ?? AppSizes.w28;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: _size,
        height: _size,
        padding: EdgeInsets.all(showBorder ? AppSizes.p2 : 0),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: showDecoration
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.gold.withValues(alpha: 0.25),
                    AppColors.champagne.withValues(alpha: 0.65),
                    AppColors.maroon.withValues(alpha: 0.75),
                  ],
                )
              : null,
          border: !showDecoration && showBorder
              ? Border.all(
                  color: AppColors.champagne.withValues(alpha: 0.6),
                  width: borderWidth,
                )
              : null,
          boxShadow: showDecoration
              ? [
                  BoxShadow(
                    color: AppColors.champagne.withValues(alpha: 0.18),
                    blurRadius: AppSizes.p8,
                    spreadRadius: AppSizes.p2 / AppSizes.p2,
                  ),
                ]
              : null,
        ),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: _buildImage(),
        ),
      ),
    );
  }

  Widget _buildImage() {
    // Network image
    if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      return Image.network(
        imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildFallback();
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }

          return _buildLoader();
        },
      );
    }

    // Local image / SVG
    if (localImage != null && localImage!.trim().isNotEmpty) {
      final extension = localImage!.split('.').last.toLowerCase();

      if (extension == 'svg') {
        return SvgPicture.asset(localImage!, fit: BoxFit.cover);
      }

      return Image.asset(
        localImage!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildFallback();
        },
      );
    }

    return _buildFallback();
  }

  Widget _buildFallback() {
    return Container(
      color: AppColors.ivory,
      alignment: Alignment.center,
      child: fallbackText != null && fallbackText!.isNotEmpty
          ? Text(
              fallbackText!.trim().substring(0, 1).toUpperCase(),
              style: TextStyle(
                fontSize: _size * 0.38,
                fontWeight: FontWeight.w600,
                color: AppColors.maroon,
              ),
            )
          : Icon(
              Icons.person_rounded,
              size: _size * 0.55,
              color: AppColors.maroon.withValues(alpha: 0.65),
            ),
    );
  }

  Widget _buildLoader() {
    return Container(
      color: AppColors.ivory,
      alignment: Alignment.center,
      child: SizedBox(
        width: _size * 0.35,
        height: _size * 0.35,
        child: CircularProgressIndicator(
          strokeWidth: 1.8.w,
          color: AppColors.champagne,
        ),
      ),
    );
  }
}
