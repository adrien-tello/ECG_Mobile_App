import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_strings.dart';
import '../controller/profile_controller.dart';

class ProfileHeader extends StatelessWidget {
  final UserProfile user;
  final VoidCallback onEditTap;

  const ProfileHeader({super.key, required this.user, required this.onEditTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Column(
      children: [
        // Avatar
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [AppColors.gradientStart, AppColors.gradientEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  user.avatarInitials,
                  style: AppTextStyles.headline2.copyWith(color: Colors.white),
                ),
              ),
            ),
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
                  width: 2,
                ),
              ),
              child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 13),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(user.name, style: AppTextStyles.headline2.copyWith(color: textPrimary)),
        const SizedBox(height: 4),
        Text(user.email, style: AppTextStyles.body.copyWith(color: textSecondary)),
        const SizedBox(height: 16),
        // Edit Profile button
        GestureDetector(
          onTap: onEditTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 9),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.6)),
              color: AppColors.primary.withValues(alpha: 0.1),
            ),
            child: Text(
              AppStrings.editProfile,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.primaryLight,
                letterSpacing: 0.8,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
