import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_card.dart';
import '../controller/profile_controller.dart';

class HealthInfoCard extends StatelessWidget {
  final UserProfile user;

  const HealthInfoCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return CustomCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Icon(Icons.monitor_heart_outlined,
                        color: AppColors.primaryLight, size: 16),
                  ),
                  const SizedBox(width: 10),
                  Text(AppStrings.healthInfo,
                      style: AppTextStyles.headline3.copyWith(color: textPrimary)),
                ],
              ),
              Icon(Icons.edit_outlined, color: textSecondary, size: 18),
            ],
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: AppColors.primary.withValues(alpha: 0.08)),
          const SizedBox(height: 16),
          Row(
            children: [
              _InfoCell(label: AppStrings.age, value: '${user.age} yrs',
                  textPrimary: textPrimary, textSecondary: textSecondary),
              _Divider(),
              _InfoCell(label: AppStrings.weight, value: user.weight,
                  textPrimary: textPrimary, textSecondary: textSecondary),
              _Divider(),
              _InfoCell(label: AppStrings.height, value: user.height,
                  textPrimary: textPrimary, textSecondary: textSecondary),
              _Divider(),
              _InfoCell(label: AppStrings.bloodType, value: user.bloodType,
                  textPrimary: textPrimary, textSecondary: textSecondary),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoCell extends StatelessWidget {
  final String label;
  final String value;
  final Color textPrimary;
  final Color textSecondary;

  const _InfoCell({
    required this.label,
    required this.value,
    required this.textPrimary,
    required this.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: AppTextStyles.headline3.copyWith(color: textPrimary, fontSize: 16),
              textAlign: TextAlign.center),
          const SizedBox(height: 4),
          Text(label,
              style: AppTextStyles.caption.copyWith(color: textSecondary),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 36,
      color: AppColors.primary.withValues(alpha: 0.1),
    );
  }
}
