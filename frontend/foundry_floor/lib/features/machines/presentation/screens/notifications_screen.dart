import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../view_models/notification_view_model.dart';
import '../widgets/side_navigation_drawer.dart';

/// Dynamic Notifications Center Screen.
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications = ref.watch(notificationProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 900;
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/notifications'),
          Expanded(
            child: Column(
              children: [
                _topBar(context, titleColor),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Notifications & Alerts', style: TextStyle(color: titleColor, fontSize: 22, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 2),
                              Text('Plant operational events, critical warnings & task updates', style: TextStyle(color: subtitleColor, fontSize: 14)),
                            ],
                          ),
                          TextButton(
                            onPressed: () {
                              ref.read(notificationProvider.notifier).markAllAsRead();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('All notifications marked as read.')),
                              );
                            },
                            child: const Text('Mark all as read', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ...notifications.map((item) => _itemCard(context, ref, item, titleColor, subtitleColor)),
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
          Text('Notifications Center', style: TextStyle(color: titleColor, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.view_in_ar_rounded, color: AppColors.primary),
            onPressed: () => context.go('/twin'),
          ),
        ],
      ),
    );
  }

  Widget _itemCard(BuildContext context, WidgetRef ref, NotificationItem item, Color titleColor, Color subtitleColor) {
    return Card(
      child: InkWell(
        onTap: () {
          ref.read(notificationProvider.notifier).markAsRead(item.id);
          if (item.type == 'Maintenance') context.go('/maintenance');
          if (item.type == 'Critical') context.go('/breakdown');
          if (item.type == 'Stock') context.go('/spare-parts');
        },
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: item.isRead ? Colors.transparent : item.color.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item.icon, color: item.color, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(item.title, style: TextStyle(color: titleColor, fontSize: 15, fontWeight: FontWeight.w700)),
                        if (!item.isRead) ...[
                          const SizedBox(width: 8),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(item.detail, style: TextStyle(color: subtitleColor, fontSize: 13)),
                  ],
                ),
              ),
              Text(item.time, style: TextStyle(color: subtitleColor, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
