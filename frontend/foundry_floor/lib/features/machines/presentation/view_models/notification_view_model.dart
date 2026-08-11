import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';

class NotificationItem {
  final String id;
  final String title;
  final String detail;
  final String time;
  final String type;
  final Color color;
  final IconData icon;
  final bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.detail,
    required this.time,
    required this.type,
    required this.color,
    required this.icon,
    this.isRead = false,
  });

  NotificationItem copyWith({bool? isRead}) {
    return NotificationItem(
      id: id,
      title: title,
      detail: detail,
      time: time,
      type: type,
      color: color,
      icon: icon,
      isRead: isRead ?? this.isRead,
    );
  }
}

class NotificationNotifier extends Notifier<List<NotificationItem>> {
  @override
  List<NotificationItem> build() {
    return [
      NotificationItem(
        id: 'n1',
        title: 'Maintenance Due',
        detail: 'Furnace-01 maintenance is due tomorrow.',
        time: '10 min ago',
        type: 'Maintenance',
        color: AppColors.statusMaintenance,
        icon: Icons.build_outlined,
        isRead: false,
      ),
      NotificationItem(
        id: 'n2',
        title: 'Critical Alert',
        detail: 'High vibration detected in Compressor-02.',
        time: '30 min ago',
        type: 'Critical',
        color: AppColors.statusCritical,
        icon: Icons.warning_amber_rounded,
        isRead: false,
      ),
      NotificationItem(
        id: 'n3',
        title: 'Maintenance Completed',
        detail: 'CNC Machine-02 maintenance completed successfully.',
        time: '2h ago',
        type: 'Success',
        color: AppColors.statusHealthy,
        icon: Icons.check_circle_outline,
        isRead: false,
      ),
      NotificationItem(
        id: 'n4',
        title: 'Spare Part Low Stock',
        detail: 'Bearing 6205 is running low in stock (2 remaining).',
        time: '5h ago',
        type: 'Stock',
        color: AppColors.statusWarning,
        icon: Icons.inventory_2_outlined,
        isRead: true,
      ),
    ];
  }

  void markAsRead(String id) {
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(isRead: true) else item,
    ];
  }

  void markAllAsRead() {
    state = [
      for (final item in state) item.copyWith(isRead: true),
    ];
  }
}

final notificationProvider =
    NotifierProvider<NotificationNotifier, List<NotificationItem>>(
        NotificationNotifier.new);

final unreadNotificationCountProvider = Provider<int>((ref) {
  return ref.watch(notificationProvider).where((n) => !n.isRead).length;
});
