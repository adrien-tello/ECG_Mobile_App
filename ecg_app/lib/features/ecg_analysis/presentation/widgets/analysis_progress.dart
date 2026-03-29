import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_progress_bar.dart';

class AnalysisProgress extends StatelessWidget {
  final double progress;

  const AnalysisProgress({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppStrings.progress, style: AppTextStyles.headline3.copyWith(color: textPrimary)),
            Text(
              '${(progress * 100).toInt()}%',
              style: AppTextStyles.headline3.copyWith(color: AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 10),
        CustomProgressBar(value: progress, height: 10),
        const SizedBox(height: 8),
        Text(
          AppStrings.analyzingHeartbeat,
          style: AppTextStyles.caption.copyWith(color: textSecondary),
        ),
      ],
    );
  }
}
