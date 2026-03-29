import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/heart_dashboard/presentation/pages/heart_dashboard_page.dart';
import 'features/ecg_analysis/presentation/pages/ecg_analysis_page.dart';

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
      },
    );
  }
}
