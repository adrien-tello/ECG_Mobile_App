import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/constants/app_strings.dart';
import '../controller/history_controller.dart';
import '../widgets/history_summary_bar.dart';
import '../widgets/filter_chips.dart';
import '../widgets/session_card.dart';
import '../widgets/empty_history.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final _controller = HistoryController();
  final int _selectedIndex = 2;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Groups sessions by date label
  Map<String, List<EcgSession>> _groupByDate(List<EcgSession> sessions) {
    final map = <String, List<EcgSession>>{};
    for (final s in sessions) {
      map.putIfAbsent(s.date, () => []).add(s);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final sessions = _controller.filteredSessions;
    final grouped = _groupByDate(sessions);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.historyTitle,
                style: AppTextStyles.headline3.copyWith(color: textPrimary)),
            Text(AppStrings.historySubtitle,
                style: AppTextStyles.caption.copyWith(color: textSecondary)),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.tune_rounded, color: textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Summary bar + filter chips
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                children: [
                  HistorySummaryBar(
                    totalSessions: _controller.totalSessions,
                    avgEfficiency: _controller.avgEfficiency,
                    thisWeekCount: _controller.thisWeekCount,
                  ),
                  const SizedBox(height: 20),
                  FilterChips(
                    activeFilter: _controller.activeFilter,
                    onFilterChanged: _controller.setFilter,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // Empty state
          if (sessions.isEmpty)
            const SliverToBoxAdapter(child: EmptyHistory())

          // Grouped session list
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final dates = grouped.keys.toList();
                    // Build a flat list of date headers + session cards
                    int cursor = 0;
                    for (final date in dates) {
                      final items = grouped[date]!;
                      // Header
                      if (index == cursor) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10, top: 4),
                          child: Text(
                            date,
                            style: AppTextStyles.caption.copyWith(
                              color: textSecondary,
                              letterSpacing: 1.2,
                            ),
                          ),
                        );
                      }
                      cursor++;
                      // Cards
                      for (int i = 0; i < items.length; i++) {
                        if (index == cursor) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: SessionCard(
                              session: items[i],
                              onTap: () =>
                                  Navigator.pushNamed(context, '/results'),
                            ),
                          );
                        }
                        cursor++;
                      }
                    }
                    return null;
                  },
                  childCount: grouped.values.fold<int>(
                    0,
                    (sum, list) => sum + list.length + 1,
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) {
          if (i == _selectedIndex) return;
          switch (i) {
            case 0:
              Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
              break;
            case 1:
              Navigator.pushNamed(context, '/ecg');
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
