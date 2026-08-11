import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../knowledge_base/presentation/widgets/ai_dashboard_search_widget.dart';
import '../view_models/machine_list_view_model.dart';
import '../view_models/notification_view_model.dart';
import '../widgets/breakdown_chart_widget.dart';
import '../widgets/global_search_dialog.dart';
import '../widgets/health_donut_chart_widget.dart';
import '../widgets/qr_scanner_dialog.dart';
import '../widgets/maintenance_cost_chart_widget.dart';
import '../widgets/recent_activity_widget.dart';
import '../widgets/side_navigation_drawer.dart';
import '../widgets/upcoming_maintenance_widget.dart';

/// Complete Industrial Asset Management Dashboard.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardStatsProvider);

    final isDesktop = MediaQuery.of(context).size.width >= 900;
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyK, control: true): () {
          showDialog(
            context: context,
            builder: (ctx) => const GlobalSearchDialog(),
          );
        },
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          // ── Left Navigation Sidebar ──────────────────────────────────
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/'),

          // ── Main Content Area ────────────────────────────────────────
          Expanded(
            child: Column(
              children: [
                // Top App Bar
                _topAppBar(context, ref, titleColor, subtitleColor),

                // Dashboard Scrollable Body
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () => ref.read(machineListProvider.notifier).refresh(),
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        // ── Greeting Banner ────────────────────────────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Plant Operations Overview 👋',
                                  style: TextStyle(
                                    color: titleColor,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  "Real-time equipment status & operations overview.",
                                  style: TextStyle(
                                    color: subtitleColor,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // ── AI Manufacturing Search Hub ─────────────────
                        const AIDashboardSearchWidget(),

                        const SizedBox(height: 20),

                        // ── Top 4 Stat Summary Cards ───────────────────
                        Builder(builder: (context) {
                          final stats = statsAsync.whenOrNull(data: (s) => s) ??
                              const DashboardStats(total: 0, operational: 0, underMaintenance: 0, offline: 0);
                          return Row(
                            children: [
                              Expanded(
                                child: _statSummaryCard(
                                  context: context,
                                  title: 'Total Machines',
                                  value: '${stats.total}',
                                  subtitle: 'Registered plant machines',
                                  icon: Icons.precision_manufacturing_rounded,
                                  color: AppColors.primary,
                                  route: '/machines',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _statSummaryCard(
                                  context: context,
                                  title: 'Operational',
                                  value: '${stats.operational}',
                                  subtitle: 'Running normally',
                                  icon: Icons.check_circle_outline,
                                  color: AppColors.statusHealthy,
                                  route: '/machines',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _statSummaryCard(
                                  context: context,
                                  title: 'Maintenance',
                                  value: '${stats.underMaintenance}',
                                  subtitle: 'Jobs in progress',
                                  icon: Icons.build_circle_outlined,
                                  color: AppColors.statusWarning,
                                  route: '/maintenance',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _statSummaryCard(
                                  context: context,
                                  title: 'Offline / Alert',
                                  value: '${stats.offline}',
                                  subtitle: 'Requires attention',
                                  icon: Icons.error_outline_rounded,
                                  color: AppColors.statusCritical,
                                  route: '/breakdown',
                                ),
                              ),
                            ],
                          );
                        }),

                        const SizedBox(height: 20),

                        // ── Middle Section: Donut Gauge + Upcoming Maint ────────
                        Builder(builder: (context) {
                          final stats = statsAsync.whenOrNull(data: (s) => s) ??
                              const DashboardStats(total: 0, operational: 0, underMaintenance: 0, offline: 0);
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 5,
                                child: HealthDonutChartWidget(
                                  healthyCount: stats.operational,
                                  warningCount: stats.underMaintenance,
                                  criticalCount: stats.offline,
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Expanded(
                                flex: 6,
                                child: UpcomingMaintenanceWidget(),
                              ),
                            ],
                          );
                        }),

                        const SizedBox(height: 20),

                        // ── Lower Section: Cost Bar + Line Graph + Activity ─────
                        const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: MaintenanceCostChartWidget(),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              flex: 4,
                              child: BreakdownChartWidget(),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              flex: 4,
                              child: RecentActivityWidget(),
                            ),
                          ],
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

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/machines-new'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add, size: 20),
        label: const Text('Add Machine'),
      ),
    ),
    ),
    );
  }

  Widget _topAppBar(BuildContext context, WidgetRef ref, Color titleColor, Color subtitleColor) {
    final unreadCount = ref.watch(unreadNotificationCountProvider);

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.cardBg(context),
        border: const Border(bottom: BorderSide(color: AppColors.divider, width: 1)),
      ),
      child: Row(
        children: [
          Text(
            'Dashboard',
            style: TextStyle(
              color: titleColor,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),

          // Global Department Search Box
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => const GlobalSearchDialog(),
              );
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 280,
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.lightGray,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, size: 18, color: subtitleColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Search all departments (e.g. Heating Element)...',
                      style: TextStyle(color: subtitleColor, fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),

          // AI Knowledge Base Search Button
          IconButton(
            icon: const Icon(Icons.auto_awesome, color: AppColors.primary),
            tooltip: 'AI Search & Knowledge Base',
            onPressed: () => context.go('/knowledge/search'),
          ),

          // QR Code Scanner Button
          IconButton(
            icon: const Icon(Icons.qr_code_scanner_rounded, color: AppColors.primary),
            tooltip: 'Scan Machine QR',
            onPressed: () => showDialog(
              context: context,
              builder: (ctx) => const QRScannerDialog(),
            ),
          ),

          // Notification Bell with Dynamic Badge
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.notifications_none_rounded, color: titleColor),
                onPressed: () => context.go('/notifications'),
              ),
              if (unreadCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.statusCritical,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$unreadCount',
                      style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(width: 12),

          // User Profile Card
          InkWell(
            onTap: () => context.go('/users'),
            borderRadius: BorderRadius.circular(20),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.primary,
                  child: Text('RK', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rajesh Kumar',
                      style: TextStyle(color: titleColor, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Admin',
                      style: TextStyle(color: subtitleColor, fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statSummaryCard({
    required BuildContext context,
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return Card(
      child: InkWell(
        onTap: () => context.go(route),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: subtitleColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      value,
                      style: TextStyle(
                        color: titleColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: subtitleColor,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
