import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';

class CustomResuableContainerConfigWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final Color slugColor;

  const CustomResuableContainerConfigWidget({
    required this.icon,
    required this.iconColor,
    required this.iconBackgroundColor,
    required this.slugColor,
  });

  static CustomResuableContainerConfigWidget fromSlug(String slug) {
    switch (slug.toLowerCase()) {
      // General Nature
      case 'general-nature':
        return CustomResuableContainerConfigWidget(
          icon: Icons.psychology_outlined,
          iconColor: AppColors.maroon,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.maroon,
        );

      // Physical Traits
      case 'physical-traits':
        return CustomResuableContainerConfigWidget(
          icon: Icons.accessibility_new_outlined,
          iconColor: AppColors.espresso,
          iconBackgroundColor: AppColors.sand,
          slugColor: AppColors.espresso,
        );

      // Health
      case 'health':
        return CustomResuableContainerConfigWidget(
          icon: Icons.favorite_border_rounded,
          iconColor: const Color(0xFFC95B6B),
          iconBackgroundColor: const Color(0xFFFCECEF),
          slugColor: const Color(0xFFC95B6B),
        );

      // Education
      case 'education':
        return CustomResuableContainerConfigWidget(
          icon: Icons.school_outlined,
          iconColor: AppColors.maroon,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.maroon,
        );

      // Career
      case 'career':
        return CustomResuableContainerConfigWidget(
          icon: Icons.work_outline_rounded,
          iconColor: AppColors.espresso,
          iconBackgroundColor: AppColors.sand,
          slugColor: AppColors.espresso,
        );

      // Business
      case 'business':
        return CustomResuableContainerConfigWidget(
          icon: Icons.business_center_outlined,
          iconColor: AppColors.champagne,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.champagne,
        );

      // Wealth
      case 'wealth':
        return CustomResuableContainerConfigWidget(
          icon: Icons.account_balance_wallet_outlined,
          iconColor: AppColors.champagne,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.champagne,
        );

      // Inheritance
      case 'inheritance':
        return CustomResuableContainerConfigWidget(
          icon: Icons.account_balance_outlined,
          iconColor: AppColors.espresso,
          iconBackgroundColor: AppColors.sand,
          slugColor: AppColors.espresso,
        );

      // Marriage
      case 'marriage':
        return CustomResuableContainerConfigWidget(
          icon: Icons.favorite_outline_rounded,
          iconColor: AppColors.maroon,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.maroon,
        );

      // Child
      case 'child':
        return CustomResuableContainerConfigWidget(
          icon: Icons.child_care_outlined,
          iconColor: const Color(0xFF5E8274),
          iconBackgroundColor: const Color(0xFFEDF5F1),
          slugColor: const Color(0xFF5E8274),
        );

      // Social Life
      case 'social-life':
        return CustomResuableContainerConfigWidget(
          icon: Icons.groups_outlined,
          iconColor: AppColors.espresso,
          iconBackgroundColor: AppColors.sand,
          slugColor: AppColors.espresso,
        );

      // Auspicious Signs
      case 'auspicious-signs':
        return CustomResuableContainerConfigWidget(
          icon: Icons.auto_awesome_outlined,
          iconColor: AppColors.champagne,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.champagne,
        );

      // Existing support
      case 'love':
      case 'relationship':
        return CustomResuableContainerConfigWidget(
          icon: Icons.favorite_border_rounded,
          iconColor: AppColors.maroon,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.maroon,
        );

      case 'finance':
        return CustomResuableContainerConfigWidget(
          icon: Icons.account_balance_wallet_outlined,
          iconColor: AppColors.champagne,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.champagne,
        );

      case 'family':
        return CustomResuableContainerConfigWidget(
          icon: Icons.groups_outlined,
          iconColor: const Color(0xFF5E8274),
          iconBackgroundColor: const Color(0xFFEDF5F1),
          slugColor: const Color(0xFF5E8274),
        );

      case 'personal-growth':
      case 'personal_growth':
      case 'growth':
        return CustomResuableContainerConfigWidget(
          icon: Icons.auto_awesome_outlined,
          iconColor: AppColors.maroon,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.maroon,
        );

      default:
        return CustomResuableContainerConfigWidget(
          icon: Icons.auto_awesome_outlined,
          iconColor: AppColors.champagne,
          iconBackgroundColor: AppColors.ivory,
          slugColor: AppColors.champagne,
        );
    }
  }
}
