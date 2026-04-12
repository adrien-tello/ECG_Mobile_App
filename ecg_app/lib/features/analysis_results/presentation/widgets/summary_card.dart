import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_card.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return CustomCard(
      padding: const EdgeInsets.all(20),
      shadows: [
        BoxShadow(
          color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.06),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.summarize_outlined, color: AppColors.primaryLight, size: 18),
              ),
              const SizedBox(width: 10),
              Text(AppStrings.summary,
                  style: AppTextStyles.headline3.copyWith(color: textPrimary)),
            ],
          ),
          const SizedBox(height: 14),
          Container(height: 1, color: AppColors.primary.withValues(alpha: 0.1)),
          const SizedBox(height: 14),
          Text(
            AppStrings.summaryDescription,
            style: AppTextStyles.body.copyWith(
              color: textSecondary,
              height: 1.65,
            ),
          ),
        ],
      ),
    );
  }
}
