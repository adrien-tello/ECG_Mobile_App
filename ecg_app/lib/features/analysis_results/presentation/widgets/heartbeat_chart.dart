import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_card.dart';

class HeartbeatChart extends StatelessWidget {
  final List<double> data;
  final double volatility;
  final int averageBpm;
  final int maxBpm;

  const HeartbeatChart({
    super.key,
    required this.data,
    required this.volatility,
    required this.averageBpm,
    required this.maxBpm,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    final spots = List.generate(data.length, (i) => FlSpot(i.toDouble(), data[i]));

    return CustomCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppStrings.heartbeatRhythm,
                  style: AppTextStyles.headline3.copyWith(color: textPrimary)),
              _VolatilityBadge(volatility: volatility, textSecondary: textSecondary),
            ],
          ),
          const SizedBox(height: 16),
          // Chart
          SizedBox(
            height: 110,
            child: LineChart(
              LineChartData(
                minY: 60,
                maxY: 115,
                clipData: const FlClipData.all(),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 20,
                  getDrawingHorizontalLine: (_) => FlLine(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    strokeWidth: 1,
                  ),
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  show: true,
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: (data.length - 1) / 5,
                      getTitlesWidget: (value, meta) {
                        final labels = ['0m', '1m', '2m', '3m', '4m', '5m'];
                        final idx = (value / ((data.length - 1) / 5)).round();
                        if (idx < 0 || idx >= labels.length) return const SizedBox();
                        return Text(
                          labels[idx],
                          style: AppTextStyles.caption.copyWith(color: textSecondary, fontSize: 10),
                        );
                      },
                    ),
                  ),
                ),
                lineTouchData: const LineTouchData(enabled: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    curveSmoothness: 0.4,
                    color: AppColors.primaryLight,
                    barWidth: 2.5,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.primary.withValues(alpha: 0.25),
                          AppColors.primary.withValues(alpha: 0.0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              duration: const Duration(milliseconds: 0),
            ),
          ),
          const SizedBox(height: 16),
          // Bottom stats
          Row(
            children: [
              Expanded(
                child: _StatItem(
                  label: AppStrings.averageBpm,
                  value: '$averageBpm',
                  unit: AppStrings.bpm,
                  color: AppColors.primaryLight,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
              ),
              Container(width: 1, height: 36, color: AppColors.primary.withValues(alpha: 0.15)),
              Expanded(
                child: _StatItem(
                  label: AppStrings.maxHr,
                  value: '$maxBpm',
                  unit: AppStrings.bpm,
                  color: AppColors.warning,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _VolatilityBadge extends StatelessWidget {
  final double volatility;
  final Color textSecondary;

  const _VolatilityBadge({required this.volatility, required this.textSecondary});

  @override
  Widget build(BuildContext context) {
    final isNegative = volatility < 0;
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '${volatility > 0 ? '+' : ''}${volatility.toInt()}%',
            style: AppTextStyles.caption.copyWith(
              color: isNegative ? AppColors.danger : AppColors.success,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(
            text: ' ${AppStrings.volatilityLabel}',
            style: AppTextStyles.caption.copyWith(color: textSecondary),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final Color color;
  final Color textPrimary;
  final Color textSecondary;

  const _StatItem({
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
    required this.textPrimary,
    required this.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: AppTextStyles.caption.copyWith(color: textSecondary)),
        const SizedBox(height: 4),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value,
                style: AppTextStyles.headline3.copyWith(color: color),
              ),
              TextSpan(
                text: ' $unit',
                style: AppTextStyles.caption.copyWith(color: textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
