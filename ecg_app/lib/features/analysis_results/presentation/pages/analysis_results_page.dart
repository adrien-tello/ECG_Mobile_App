import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/constants/app_strings.dart';
import '../controller/analysis_results_controller.dart';
import '../widgets/score_circle.dart';
import '../widgets/health_badge.dart';
import '../widgets/heartbeat_chart.dart';
import '../widgets/summary_card.dart';
import '../widgets/action_buttons.dart';

class AnalysisResultsPage extends StatefulWidget {
  const AnalysisResultsPage({super.key});

  @override
  State<AnalysisResultsPage> createState() => _AnalysisResultsPageState();
}

class _AnalysisResultsPageState extends State<AnalysisResultsPage> {
  final _controller = AnalysisResultsController();
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppStrings.analysisResults,
          style: AppTextStyles.headline3.copyWith(color: textPrimary),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.share_outlined, color: textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            // Score section
            Column(
              children: [
                ScoreCircle(targetScore: _controller.targetScore),
                const SizedBox(height: 16),
                const HealthBadge(),
              ],
            ),
            const SizedBox(height: 28),
            // Heartbeat rhythm card
            HeartbeatChart(
              data: _controller.rhythmData,
              volatility: _controller.volatility,
              averageBpm: _controller.averageBpm,
              maxBpm: _controller.maxBpm,
            ),
            const SizedBox(height: 16),
            // Summary card
            const SummaryCard(),
            const SizedBox(height: 24),
            // Action buttons
            ActionButtons(
              onShare: () {},
              onBookmark: () {},
            ),
            const SizedBox(height: 24),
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
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Analysis'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
