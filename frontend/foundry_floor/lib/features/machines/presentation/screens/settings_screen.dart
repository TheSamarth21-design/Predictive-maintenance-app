import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../widgets/side_navigation_drawer.dart';

/// Plant Settings & Preferences Screen with working stateful toggles.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _automatedReminders = true;
  bool _darkModeForced = false;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 900;
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/settings'),
          Expanded(
            child: Column(
              children: [
                _topBar(context, titleColor),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      Text('Settings', style: TextStyle(color: titleColor, fontSize: 22, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text('Plant preferences, API connections & notifications configuration', style: TextStyle(color: subtitleColor, fontSize: 14)),
                      const SizedBox(height: 20),

                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Plant Information', style: TextStyle(color: titleColor, fontSize: 16, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 16),
                              _settingTile('Plant Name', 'CastCare Foundry Plant #1', titleColor, subtitleColor),
                              _settingTile('Location', 'Machine Shop & Foundry Area, Line 1', titleColor, subtitleColor),
                              _settingTile('API Endpoint', 'http://127.0.0.1:8000/api/v1', titleColor, subtitleColor),
                              _settingTile('Server Connection', 'Healthy (Connected)', titleColor, subtitleColor),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Preferences', style: TextStyle(color: titleColor, fontSize: 16, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 16),
                              SwitchListTile(
                                value: _pushNotifications,
                                onChanged: (val) {
                                  setState(() => _pushNotifications = val);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Push Notifications ${val ? "Enabled" : "Disabled"}')),
                                  );
                                },
                                title: Text('Push Notifications for Critical Alerts', style: TextStyle(color: titleColor, fontSize: 15)),
                                activeColor: AppColors.primary,
                              ),
                              const Divider(height: 1),
                              SwitchListTile(
                                value: _automatedReminders,
                                onChanged: (val) {
                                  setState(() => _automatedReminders = val);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Automated Reminders ${val ? "Enabled" : "Disabled"}')),
                                  );
                                },
                                title: Text('Automated Maintenance Due Reminders', style: TextStyle(color: titleColor, fontSize: 15)),
                                activeColor: AppColors.primary,
                              ),
                              const Divider(height: 1),
                              SwitchListTile(
                                value: _darkModeForced,
                                onChanged: (val) {
                                  setState(() => _darkModeForced = val);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('High Contrast Dark Mode ${val ? "Enabled" : "Disabled"}')),
                                  );
                                },
                                title: Text('High Contrast Dark Mode Forced', style: TextStyle(color: titleColor, fontSize: 15)),
                                activeColor: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBar(BuildContext context, Color titleColor) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.cardBg(context),
        border: const Border(bottom: BorderSide(color: AppColors.divider, width: 1)),
      ),
      child: Row(
        children: [
          Text('Plant Settings', style: TextStyle(color: titleColor, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.view_in_ar_rounded, color: AppColors.primary),
            onPressed: () => context.go('/twin'),
          ),
        ],
      ),
    );
  }

  Widget _settingTile(String title, String value, Color titleColor, Color subtitleColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: subtitleColor, fontSize: 14)),
          Text(value, style: TextStyle(color: titleColor, fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
