import 'package:flutter/material.dart';

enum SessionStatus { normal, warning, critical }

class EcgSession {
  final String id;
  final String date;
  final String time;
  final String duration;
  final int bpm;
  final int efficiency;
  final SessionStatus status;
  final List<double> sparkline;

  const EcgSession({
    required this.id,
    required this.date,
    required this.time,
    required this.duration,
    required this.bpm,
    required this.efficiency,
    required this.status,
    required this.sparkline,
  });
}

class HistoryController extends ChangeNotifier {
  String _activeFilter = 'All';

  final List<EcgSession> _allSessions = const [
    EcgSession(
      id: '1',
      date: 'Today',
      time: '09:14 AM',
      duration: '5 min',
      bpm: 72,
      efficiency: 94,
      status: SessionStatus.normal,
      sparkline: [70, 73, 72, 75, 71, 74, 72, 73, 70, 72],
    ),
    EcgSession(
      id: '2',
      date: 'Today',
      time: '07:30 AM',
      duration: '3 min',
      bpm: 88,
      efficiency: 78,
      status: SessionStatus.warning,
      sparkline: [85, 90, 88, 92, 87, 89, 91, 88, 86, 88],
    ),
    EcgSession(
      id: '3',
      date: 'Yesterday',
      time: '08:45 PM',
      duration: '5 min',
      bpm: 68,
      efficiency: 96,
      status: SessionStatus.normal,
      sparkline: [66, 69, 68, 70, 67, 68, 69, 67, 68, 68],
    ),
    EcgSession(
      id: '4',
      date: 'Yesterday',
      time: '12:10 PM',
      duration: '5 min',
      bpm: 105,
      efficiency: 52,
      status: SessionStatus.critical,
      sparkline: [98, 108, 105, 112, 103, 107, 110, 105, 102, 105],
    ),
    EcgSession(
      id: '5',
      date: 'Mon, 14 Jul',
      time: '06:00 AM',
      duration: '5 min',
      bpm: 74,
      efficiency: 91,
      status: SessionStatus.normal,
      sparkline: [72, 75, 74, 76, 73, 74, 75, 73, 74, 74],
    ),
    EcgSession(
      id: '6',
      date: 'Mon, 14 Jul',
      time: '10:30 AM',
      duration: '3 min',
      bpm: 82,
      efficiency: 80,
      status: SessionStatus.warning,
      sparkline: [80, 84, 82, 85, 81, 83, 84, 82, 80, 82],
    ),
    EcgSession(
      id: '7',
      date: 'Sun, 13 Jul',
      time: '09:00 AM',
      duration: '5 min',
      bpm: 70,
      efficiency: 93,
      status: SessionStatus.normal,
      sparkline: [68, 71, 70, 72, 69, 70, 71, 70, 69, 70],
    ),
    EcgSession(
      id: '8',
      date: 'Sat, 12 Jul',
      time: '07:15 AM',
      duration: '5 min',
      bpm: 76,
      efficiency: 89,
      status: SessionStatus.normal,
      sparkline: [74, 77, 76, 78, 75, 76, 77, 75, 76, 76],
    ),
  ];

  String get activeFilter => _activeFilter;

  List<EcgSession> get filteredSessions {
    if (_activeFilter == 'All') return _allSessions;
    final map = {
      'Normal': SessionStatus.normal,
      'Warning': SessionStatus.warning,
      'Critical': SessionStatus.critical,
    };
    return _allSessions.where((s) => s.status == map[_activeFilter]).toList();
  }

  int get totalSessions => _allSessions.length;

  int get avgEfficiency {
    if (_allSessions.isEmpty) return 0;
    return (_allSessions.map((s) => s.efficiency).reduce((a, b) => a + b) /
            _allSessions.length)
        .round();
  }

  int get thisWeekCount =>
      _allSessions.where((s) => s.date == 'Today' || s.date == 'Yesterday').length;

  void setFilter(String filter) {
    _activeFilter = filter;
    notifyListeners();
  }

  void deleteSession(String id) {
    _allSessions.toList(); // immutable mock — in real app mutate list
    notifyListeners();
  }
}
