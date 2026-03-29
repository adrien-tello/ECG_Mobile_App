import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class EcgController extends ChangeNotifier {
  final List<double> ecgData = [];
  double progress = 0.0;
  int bpm = 72;
  double efficiency = 0.65;
  double signalStrength = 0.88;
  bool isAnalyzing = true;

  static const int _maxPoints = 80;
  static const double _targetProgress = 0.65;

  Timer? _ecgTimer;
  Timer? _progressTimer;
  double _phase = 0.0;

  EcgController() {
    _initData();
    _startEcgSimulation();
    _startProgressAnimation();
  }

  void _initData() {
    for (int i = 0; i < _maxPoints; i++) {
      ecgData.add(_ecgValue(_phase));
      _phase += 0.15;
    }
  }

  double _ecgValue(double t) {
    final base = sin(t) * 0.1;
    final qrs = _qrsComplex(t % (2 * pi));
    return base + qrs;
  }

  double _qrsComplex(double t) {
    if (t > 1.8 && t < 2.0) return -0.3;
    if (t > 2.0 && t < 2.15) return 1.8;
    if (t > 2.15 && t < 2.3) return -0.5;
    if (t > 2.3 && t < 2.5) return 0.2;
    return 0.0;
  }

  void _startEcgSimulation() {
    _ecgTimer = Timer.periodic(const Duration(milliseconds: 40), (_) {
      ecgData.add(_ecgValue(_phase));
      _phase += 0.15;
      if (ecgData.length > _maxPoints) ecgData.removeAt(0);
      notifyListeners();
    });
  }

  void _startProgressAnimation() {
    _progressTimer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      if (progress < _targetProgress) {
        progress = (progress + 0.003).clamp(0.0, _targetProgress);
        notifyListeners();
      } else {
        _progressTimer?.cancel();
      }
    });
  }

  void stopAnalysis() {
    isAnalyzing = false;
    _ecgTimer?.cancel();
    _progressTimer?.cancel();
    notifyListeners();
  }

  @override
  void dispose() {
    _ecgTimer?.cancel();
    _progressTimer?.cancel();
    super.dispose();
  }
}
