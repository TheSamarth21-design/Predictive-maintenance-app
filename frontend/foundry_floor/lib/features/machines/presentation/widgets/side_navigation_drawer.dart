import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/cast_iron_logo.dart';
import '../view_models/notification_view_model.dart';

/// Dark Blue (#0D47A1) Left Navigation Drawer with Cast Iron Foundry Logo.
class SideNavigationDrawer extends ConsumerWidget {
  const SideNavigationDrawer({super.key, required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unreadCount = ref.watch(unreadNotificationCountProvider);

    return Container(
      width: 240,
      height: double.infinity,
      color: AppColors.primaryDark,
      child: Column(
        children: [
          // ── Brand Header with Cast Iron Foundry Logo ─────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: const Row(
              children: [
                CastIronLogoWidget(size: 36),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CastCare',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                      ),
                    ),
                    Text(
                      'Cast Iron Foundry Management',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(color: Colors.white24, height: 1),

          const SizedBox(height: 12),

          // ── Navigation Items ──────────────────────────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _navTile(
                  context: context,
                  icon: Icons.dashboard_rounded,
                  label: 'Dashboard',
                  route: '/',
                  isActive: currentRoute == '/',
                ),
                const SizedBox(height: 12),
                _sectionHeader('OPERATIONS'),
                _navTile(
                  context: context,
                  icon: Icons.precision_manufacturing_outlined,
                  label: 'Machines',
                  route: '/machines',
                  isActive: currentRoute == '/machines',
                ),
                _navTile(
                  context: context,
                  icon: Icons.build_outlined,
                  label: 'Maintenance',
                  route: '/maintenance',
                  isActive: currentRoute == '/maintenance',
                ),
                _navTile(
                  context: context,
                  icon: Icons.warning_amber_rounded,
                  label: 'Breakdowns',
                  route: '/breakdown',
                  isActive: currentRoute == '/breakdown',
                ),
                _navTile(
                  context: context,
                  icon: Icons.bar_chart_rounded,
                  label: 'Reports',
                  route: '/reports',
                  isActive: currentRoute == '/reports',
                ),
                const SizedBox(height: 12),
                _sectionHeader('ASSETS'),
                _navTile(
                  context: context,
                  icon: Icons.inventory_2_outlined,
                  label: 'Spare Parts',
                  route: '/spare-parts',
                  isActive: currentRoute == '/spare-parts',
                ),
                _navTile(
                  context: context,
                  icon: Icons.storefront_rounded,
                  label: 'Vendors',
                  route: '/vendors',
                  isActive: currentRoute == '/vendors',
                ),
                const SizedBox(height: 12),
                _sectionHeader('KNOWLEDGE'),
                _navTile(
                  context: context,
                  icon: Icons.auto_awesome,
                  label: 'Factory Assistant',
                  route: '/knowledge/search',
                  isActive: currentRoute == '/knowledge/search' || currentRoute == '/knowledge',
                ),
                _navTile(
                  context: context,
                  icon: Icons.description_outlined,
                  label: 'Documents & Manuals',
                  route: '/knowledge',
                  isActive: currentRoute == '/knowledge',
                ),
                const SizedBox(height: 12),
                _sectionHeader('ADMINISTRATION'),
                _navTile(
                  context: context,
                  icon: Icons.notifications_none_rounded,
                  label: 'Notifications',
                  route: '/notifications',
                  isActive: currentRoute == '/notifications',
                  badgeCount: unreadCount,
                ),
                _navTile(
                  context: context,
                  icon: Icons.people_outline_rounded,
                  label: 'Users',
                  route: '/users',
                  isActive: currentRoute == '/users',
                ),
                _navTile(
                  context: context,
                  icon: Icons.settings_outlined,
                  label: 'Settings',
                  route: '/settings',
                  isActive: currentRoute == '/settings',
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 14, top: 6, bottom: 6),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white38,
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _navTile({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String route,
    required bool isActive,
    int? badgeCount,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.go(route),
          borderRadius: BorderRadius.circular(10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.fastOutSlowIn,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isActive ? Colors.white : Colors.white70,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: isActive ? Colors.white : Colors.white70,
                      fontSize: 14,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
                if (badgeCount != null && badgeCount > 0)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.statusCritical,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$badgeCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
