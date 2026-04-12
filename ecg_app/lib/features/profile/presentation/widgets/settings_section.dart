import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom_card.dart';
import 'menu_item.dart';

class MenuEntry {
  final IconData icon;
  final String title;
  final Color? iconColor;
  final bool isDestructive;
  final VoidCallback onTap;

  const MenuEntry({
    required this.icon,
    required this.title,
    required this.onTap,
    this.iconColor,
    this.isDestructive = false,
  });
}

class SettingsSection extends StatelessWidget {
  final String sectionLabel;
  final List<MenuEntry> items;

  const SettingsSection({
    super.key,
    required this.sectionLabel,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            sectionLabel,
            style: AppTextStyles.caption.copyWith(
              color: textSecondary,
              letterSpacing: 1.4,
            ),
          ),
        ),
        CustomCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Column(
            children: List.generate(items.length, (i) {
              final entry = items[i];
              return Column(
                children: [
                  MenuItem(
                    icon: entry.icon,
                    title: entry.title,
                    iconColor: entry.iconColor,
                    isDestructive: entry.isDestructive,
                    onTap: entry.onTap,
                  ),
                  if (i < items.length - 1)
                    Divider(
                      height: 1,
                      color: AppColors.primary.withValues(alpha: 0.07),
                      indent: 52,
                    ),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}

List<MenuEntry> buildAccountMenuEntries(BuildContext context) => [
      MenuEntry(
        icon: Icons.person_outline_rounded,
        title: 'Personal Information',
        onTap: () {},
      ),
      MenuEntry(
        icon: Icons.medical_information_outlined,
        title: 'Medical Information',
        iconColor: AppColors.success,
        onTap: () {},
      ),
      MenuEntry(
        icon: Icons.bluetooth_connected_rounded,
        title: 'Connected Devices',
        iconColor: AppColors.primaryLight,
        onTap: () {},
      ),
    ];

List<MenuEntry> buildPreferencesMenuEntries(BuildContext context) => [
      MenuEntry(
        icon: Icons.notifications_outlined,
        title: 'Notifications',
        onTap: () {},
      ),
      MenuEntry(
        icon: Icons.lock_outline_rounded,
        title: 'Privacy & Security',
        onTap: () {},
      ),
      MenuEntry(
        icon: Icons.help_outline_rounded,
        title: 'Help & Support',
        iconColor: AppColors.warning,
        onTap: () {},
      ),
    ];
