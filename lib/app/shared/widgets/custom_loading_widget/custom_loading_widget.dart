import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomLoadingWidget extends StatefulWidget {
  const CustomLoadingWidget({
    super.key,
    this.animationSize = 50,
    this.textStyle,
    this.text,
    this.color,
  });

  final double animationSize;
  final TextStyle? textStyle;
  final String? text;
  final Color? color;

  @override
  State<CustomLoadingWidget> createState() => _CustomLoadingWidgetState();
}

class _CustomLoadingWidgetState extends State<CustomLoadingWidget>
    with TickerProviderStateMixin {
  late final AnimationController _rotationController;
  late final AnimationController _dotsController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();

    _dotsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _dotsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = widget.color ?? AppColors.champagne;
    final size = widget.animationSize;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: AnimatedBuilder(
              animation: _rotationController,
              builder: (context, child) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    // Outer rotating ring
                    Transform.rotate(
                      angle: _rotationController.value * 2 * math.pi,
                      child: SizedBox(
                        width: size,
                        height: size,
                        child: CircularProgressIndicator(
                          value: 0.72,
                          strokeWidth: size * 0.045,
                          strokeCap: StrokeCap.round,
                          backgroundColor: primaryColor.withValues(alpha: 0.12),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            primaryColor,
                          ),
                        ),
                      ),
                    ),

                    // Inner rotating ring
                    Transform.rotate(
                      angle: -_rotationController.value * 2 * math.pi,
                      child: SizedBox(
                        width: size * 0.68,
                        height: size * 0.68,
                        child: CircularProgressIndicator(
                          value: 0.55,
                          strokeWidth: size * 0.035,
                          strokeCap: StrokeCap.round,
                          backgroundColor: AppColors.maroon.withValues(
                            alpha: 0.08,
                          ),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.maroon.withValues(alpha: 0.65),
                          ),
                        ),
                      ),
                    ),

                    // Center sparkle
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        size: size * 0.32,
                        color: primaryColor,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          SizedBox(height: size * 0.22),

          // Animated loading text
          AnimatedBuilder(
            animation: _dotsController,
            builder: (context, child) {
              final dotCount = (_dotsController.value * 4).floor();

              return Text(
                widget.text ?? 'Loading${'.' * dotCount}',
                textAlign: TextAlign.center,
                style:
                    widget.textStyle ??
                    AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.espresso,
                      fontWeight: FontWeight.w500,
                    ),
              );
            },
          ),
        ],
      ),
    );
  }
}
