import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/app_images.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../controller/ecg_controller.dart';
import '../widgets/ecg_card.dart';
import '../widgets/analysis_progress.dart';
import '../widgets/signal_card.dart';

class EcgAnalysisPage extends StatefulWidget {
  const EcgAnalysisPage({super.key});

  @override
  State<EcgAnalysisPage> createState() => _EcgAnalysisPageState();
}

class _EcgAnalysisPageState extends State<EcgAnalysisPage> {
  late final EcgController _controller;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = EcgController();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(AppStrings.ecgAnalysis, style: AppTextStyles.headline3.copyWith(color: textPrimary)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(AppImages.bluetoothConnected, color: AppColors.primary),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.heartAnalysis,
              style: AppTextStyles.headline1.copyWith(color: textPrimary),
            ),
            const SizedBox(height: 4),
            Text(
              AppStrings.deviceConnected,
              style: AppTextStyles.body.copyWith(color: textSecondary),
            ),
            const SizedBox(height: 20),
            EcgCard(controller: _controller),
            const SizedBox(height: 20),
            AnalysisProgress(progress: _controller.progress),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: SignalCard(
                    title: AppStrings.efficiency,
                    value: '${(_controller.efficiency * 100).toInt()}%',
                    subtitle: AppStrings.normal,
                    icon: AppImages.heart,
                    iconColor: AppColors.primary,
                    progressValue: _controller.efficiency,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SignalCard(
                    title: AppStrings.signalQuality,
                    value: '${(_controller.signalStrength * 100).toInt()}%',
                    subtitle: AppStrings.excellent,
                    icon: AppImages.signal,
                    iconColor: AppColors.success,
                    progressValue: _controller.signalStrength,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            CustomButton(
              label: AppStrings.cancel,
              onTap: () => Navigator.pop(context),
              color: AppColors.danger.withValues(alpha: 0.1),
              textColor: AppColors.danger,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) {
          if (i == _selectedIndex) return;
          setState(() => _selectedIndex = i);
          switch (i) {
            case 0:
              Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
              break;
            case 2:
              Navigator.pushNamed(context, '/history');
              break;
            case 3:
              Navigator.pushNamed(context, '/profile');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'ECG'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
