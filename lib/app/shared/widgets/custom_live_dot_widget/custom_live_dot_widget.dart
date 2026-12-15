import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';

class CustomLiveDotWidget extends StatefulWidget {
  final bool isLive;
  final double? size;

  const CustomLiveDotWidget({super.key, this.isLive = true, this.size});

  @override
  State<CustomLiveDotWidget> createState() => _CustomLiveDotWidgetState();
}

class _CustomLiveDotWidgetState extends State<CustomLiveDotWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dotSize = widget.size ?? AppSizes.w10;

    if (!widget.isLive) {
      return Container(
        width: dotSize,
        height: dotSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.taupe.withValues(alpha: 0.65),
        ),
      );
    }

    return SizedBox(
      width: dotSize * 2.5,
      height: dotSize * 2.5,
      child: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: dotSize * (1 + _animation.value * 1.2),
                  height: dotSize * (1 + _animation.value * 1.2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.maroon.withValues(
                      alpha: 0.8 * (1 - _animation.value),
                    ),
                  ),
                ),
                Container(
                  width: dotSize,
                  height: dotSize,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.champagne,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
