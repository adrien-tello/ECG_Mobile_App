import 'package:flutter/material.dart';

class DashboardController extends ChangeNotifier {
  bool isDeviceConnected = true;
  int lastBpm = 72;
  double lastEfficiency = 0.65;
  String lastAnalysisTime = '2 hours ago';

  final List<double> weeklyTrend = [68, 74, 71, 76, 72, 78, 72];
  final List<String> weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  void toggleDevice() {
    isDeviceConnected = !isDeviceConnected;
    notifyListeners();
  }
}
