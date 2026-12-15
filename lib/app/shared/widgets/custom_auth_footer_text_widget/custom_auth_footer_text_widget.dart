import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomAuthFooterTextWidget extends StatelessWidget {
  final String text;
  final String actionText;
  final VoidCallback onAction;

  const CustomAuthFooterTextWidget({
    super.key,
    required this.text,
    required this.actionText,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: AppTextStyles.bodyMedium.copyWith(
          color: colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w400,
        ),
        children: [
          TextSpan(text: '$text '),
          TextSpan(
            text: actionText,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.maroon,
              fontWeight: FontWeight.w600,
            ),
            recognizer: TapGestureRecognizer()..onTap = onAction,
          ),
        ],
      ),
    );
  }
}
