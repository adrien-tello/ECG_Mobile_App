 import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/heart_dashboard/presentation/pages/heart_dashboard_page.dart';
import 'features/ecg_analysis/presentation/pages/ecg_analysis_page.dart';
import 'features/analysis_results/presentation/pages/analysis_results_page.dart';
import 'features/profile/presentation/pages/profile_page.dart';
import 'features/history/presentation/pages/history_page.dart';

void main() {
  runApp(const EcgApp());
}

class EcgApp extends StatelessWidget {
  const EcgApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ECG Monitor',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: '/',
      routes: {
        '/': (_) => const HeartDashboardPage(),
        '/ecg': (_) => const EcgAnalysisPage(),
        '/results': (_) => const AnalysisResultsPage(),
        '/profile': (_) => const ProfilePage(),
        '/history': (_) => const HistoryPage(),
      },
    );
  }
}
