import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_strings.dart';
import '../controller/ecg_controller.dart';
import 'ecg_chart.dart';

class EcgCard extends StatelessWidget {
  final EcgController controller;

  const EcgCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B2A),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.ecgLine.withValues(alpha: 0.08),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${controller.bpm}',
                    style: AppTextStyles.bpmLarge.copyWith(color: Colors.white),
                  ),
                  Text(
                    AppStrings.bpm,
                    style: AppTextStyles.caption.copyWith(color: AppColors.textSecondaryDark),
                  ),
                ],
              ),
              _RealTimeBadge(),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: EcgChart(data: controller.ecgData),
          ),
        ],
      ),
    );
  }
}

class _RealTimeBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            AppStrings.realTime,
            style: AppTextStyles.caption.copyWith(color: AppColors.success),
          ),
        ],
      ),
    );
  }
}
