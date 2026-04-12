import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/app_images.dart';
import '../controller/dashboard_controller.dart';
import '../widgets/device_status_card.dart';
import '../widgets/start_button.dart';
import '../widgets/stats_card.dart';
import '../widgets/trend_card.dart';

class HeartDashboardPage extends StatefulWidget {
  const HeartDashboardPage({super.key});

  @override
  State<HeartDashboardPage> createState() => _HeartDashboardPageState();
}

class _HeartDashboardPageState extends State<HeartDashboardPage> {
  final _controller = DashboardController();
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(AppImages.menu, color: textPrimary),
          onPressed: () {},
        ),
        title: Text(AppStrings.heartAnalysis, style: AppTextStyles.headline3.copyWith(color: textPrimary)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/profile'),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                child: Icon(AppImages.profile, color: AppColors.primary, size: 20),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning 👋',
              style: AppTextStyles.body.copyWith(color: textSecondary),
            ),
            const SizedBox(height: 4),
            Text(
              'Monitor Your Heart',
              style: AppTextStyles.headline1.copyWith(color: textPrimary),
            ),
            const SizedBox(height: 20),
            DeviceStatusCard(isConnected: _controller.isDeviceConnected),
            const SizedBox(height: 28),
            Center(
              child: StartButton(
                onTap: () => Navigator.pushNamed(context, '/ecg'),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              AppStrings.lastAnalysis,
              style: AppTextStyles.headline3.copyWith(color: textPrimary),
            ),
            const SizedBox(height: 4),
            Text(
              _controller.lastAnalysisTime,
              style: AppTextStyles.caption.copyWith(color: textSecondary),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: StatsCard(
                    title: AppStrings.heartRate,
                    value: '${_controller.lastBpm}',
                    unit: AppStrings.bpm,
                    icon: AppImages.heart,
                    color: AppColors.danger,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatsCard(
                    title: AppStrings.efficiency,
                    value: '${(_controller.lastEfficiency * 100).toInt()}%',
                    unit: AppStrings.normal,
                    icon: AppImages.chart,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TrendCard(
              data: _controller.weeklyTrend,
              labels: _controller.weekDays,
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
            case 1:
              Navigator.pushNamed(context, '/ecg');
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
