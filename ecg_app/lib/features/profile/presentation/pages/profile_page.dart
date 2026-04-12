import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../controller/profile_controller.dart';
import '../widgets/profile_header.dart';
import '../widgets/stat_card.dart';
import '../widgets/health_info_card.dart';
import '../widgets/settings_section.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _controller = ProfileController();
  int _selectedIndex = 3;

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(AppStrings.logoutConfirmTitle,
            style: AppTextStyles.headline3.copyWith(
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            )),
        content: Text(AppStrings.logoutConfirmBody,
            style: AppTextStyles.body.copyWith(
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            )),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppStrings.cancel,
                style: AppTextStyles.button.copyWith(color: AppColors.textSecondaryDark)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _controller.logout(context);
            },
            child: Text(AppStrings.confirmLogout,
                style: AppTextStyles.button.copyWith(color: AppColors.danger)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final user = _controller.user;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(AppStrings.profileTitle,
            style: AppTextStyles.headline3.copyWith(color: textPrimary)),
        actions: [
          IconButton(
            icon: Icon(Icons.settings_outlined, color: textPrimary),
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

            // 1. Profile header
            ProfileHeader(
              user: user,
              onEditTap: () {},
            ),
            const SizedBox(height: 28),

            // 2. Quick stats
            Row(
              children: [
                StatCard(
                  icon: Icons.favorite_rounded,
                  label: AppStrings.avgHeartRate,
                  value: '${user.avgHeartRate} BPM',
                  iconColor: AppColors.danger,
                ),
                const SizedBox(width: 10),
                StatCard(
                  icon: Icons.show_chart_rounded,
                  label: AppStrings.efficiency,
                  value: '${user.efficiency.toInt()}%',
                  iconColor: AppColors.primaryLight,
                ),
                const SizedBox(width: 10),
                StatCard(
                  icon: Icons.access_time_rounded,
                  label: AppStrings.lastAnalysis,
                  value: user.lastAnalysis,
                  iconColor: AppColors.success,
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 3. Health info card
            HealthInfoCard(user: user),
            const SizedBox(height: 24),

            // 4. Account settings section
            SettingsSection(
              sectionLabel: AppStrings.accountSection,
              items: buildAccountMenuEntries(context),
            ),
            const SizedBox(height: 20),

            // 5. Preferences section
            SettingsSection(
              sectionLabel: 'PREFERENCES',
              items: buildPreferencesMenuEntries(context),
            ),
            const SizedBox(height: 28),

            // 6. Logout button
            CustomButton(
              label: AppStrings.logout,
              onTap: _confirmLogout,
              color: AppColors.danger.withValues(alpha: 0.1),
              textColor: AppColors.danger,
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
            case 1:
              Navigator.pushNamed(context, '/ecg');
              break;
            case 2:
              Navigator.pushNamed(context, '/history');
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
