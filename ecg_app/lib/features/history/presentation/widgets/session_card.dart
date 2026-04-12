import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_card.dart';
import '../controller/history_controller.dart';

class SessionCard extends StatelessWidget {
  final EcgSession session;
  final VoidCallback onTap;

  const SessionCard({super.key, required this.session, required this.onTap});

  Color get _statusColor {
    switch (session.status) {
      case SessionStatus.normal:
        return AppColors.success;
      case SessionStatus.warning:
        return AppColors.warning;
      case SessionStatus.critical:
        return AppColors.danger;
    }
  }

  String get _statusLabel {
    switch (session.status) {
      case SessionStatus.normal:
        return 'Normal';
      case SessionStatus.warning:
        return 'Warning';
      case SessionStatus.critical:
        return 'Critical';
    }
  }

  IconData get _statusIcon {
    switch (session.status) {
      case SessionStatus.normal:
        return Icons.check_circle_rounded;
      case SessionStatus.warning:
        return Icons.warning_amber_rounded;
      case SessionStatus.critical:
        return Icons.error_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final color = _statusColor;

    return GestureDetector(
      onTap: onTap,
      child: CustomCard(
        padding: const EdgeInsets.all(16),
        shadows: [
          BoxShadow(
            color: color.withValues(alpha: 0.07),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
        child: Row(
          children: [
            // Left: status indicator + time
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_statusIcon, color: color, size: 12),
                      const SizedBox(width: 4),
                      Text(
                        _statusLabel,
                        style: AppTextStyles.caption.copyWith(
                          color: color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(session.time,
                    style: AppTextStyles.headline3.copyWith(color: textPrimary)),
                const SizedBox(height: 3),
                Text(session.date,
                    style: AppTextStyles.caption.copyWith(color: textSecondary)),
              ],
            ),
            const SizedBox(width: 14),
            // Center: sparkline
            Expanded(
              child: SizedBox(
                height: 52,
                child: _Sparkline(data: session.sparkline, color: color),
              ),
            ),
            const SizedBox(width: 14),
            // Right: stats
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _StatPill(
                  icon: Icons.favorite_rounded,
                  value: '${session.bpm}',
                  unit: AppStrings.bpm,
                  color: AppColors.danger,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 8),
                _StatPill(
                  icon: Icons.show_chart_rounded,
                  value: '${session.efficiency}%',
                  unit: AppStrings.efficiency,
                  color: AppColors.primaryLight,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 8),
                _StatPill(
                  icon: Icons.timer_outlined,
                  value: session.duration,
                  unit: AppStrings.sessionDuration,
                  color: textSecondary,
                  textSecondary: textSecondary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Sparkline extends StatelessWidget {
  final List<double> data;
  final Color color;

  const _Sparkline({required this.data, required this.color});

  @override
  Widget build(BuildContext context) {
    final spots = List.generate(data.length, (i) => FlSpot(i.toDouble(), data[i]));
    return LineChart(
      LineChartData(
        minY: data.reduce((a, b) => a < b ? a : b) - 5,
        maxY: data.reduce((a, b) => a > b ? a : b) + 5,
        clipData: const FlClipData.all(),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: const FlTitlesData(show: false),
        lineTouchData: const LineTouchData(enabled: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: 0.35,
            color: color,
            barWidth: 2,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  color.withValues(alpha: 0.18),
                  color.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ],
      ),
      duration: Duration.zero,
    );
  }
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String value;
  final String unit;
  final Color color;
  final Color textSecondary;

  const _StatPill({
    required this.icon,
    required this.value,
    required this.unit,
    required this.color,
    required this.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 12),
        const SizedBox(width: 4),
        Text(value,
            style: AppTextStyles.caption.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            )),
      ],
    );
  }
}
