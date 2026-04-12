import 'package:flutter/material.dart';

class AnalysisResultsController extends ChangeNotifier {
  double score = 0.0;
  final double targetScore = 0.92;

  final int averageBpm = 74;
  final int maxBpm = 102;
  final double volatility = -2.0;

  final List<double> rhythmData = [72, 75, 74, 80, 78, 76, 82, 79, 74, 77, 102, 85, 74, 72, 75, 74];

  void animateScore() {
    Future.delayed(const Duration(milliseconds: 300), () {
      score = targetScore;
      notifyListeners();
    });
  }
}
