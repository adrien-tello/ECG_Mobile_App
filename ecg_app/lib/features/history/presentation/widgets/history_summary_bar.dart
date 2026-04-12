import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_card.dart';

class HistorySummaryBar extends StatelessWidget {
  final int totalSessions;
  final int avgEfficiency;
  final int thisWeekCount;

  const HistorySummaryBar({
    super.key,
    required this.totalSessions,
    required this.avgEfficiency,
    required this.thisWeekCount,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return CustomCard(
      padding: EdgeInsets.zero,
      color: isDark ? AppColors.surfaceDark : AppColors.cardLight,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              AppColors.gradientStart.withValues(alpha: isDark ? 0.6 : 0.08),
              AppColors.gradientEnd.withValues(alpha: isDark ? 0.4 : 0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
        child: Row(
          children: [
            _SummaryCell(
              value: '$totalSessions',
              label: AppStrings.totalSessions,
              color: AppColors.primaryLight,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
            ),
            _VerticalDivider(),
            _SummaryCell(
              value: '$avgEfficiency%',
              label: AppStrings.avgScore,
              color: AppColors.success,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
            ),
            _VerticalDivider(),
            _SummaryCell(
              value: '$thisWeekCount',
              label: AppStrings.thisWeek,
              color: AppColors.warning,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCell extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  final Color textPrimary;
  final Color textSecondary;

  const _SummaryCell({
    required this.value,
    required this.label,
    required this.color,
    required this.textPrimary,
    required this.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: AppTextStyles.headline2.copyWith(color: color)),
          const SizedBox(height: 4),
          Text(label,
              style: AppTextStyles.caption.copyWith(color: textSecondary),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      color: AppColors.primary.withValues(alpha: 0.15),
    );
  }
}
