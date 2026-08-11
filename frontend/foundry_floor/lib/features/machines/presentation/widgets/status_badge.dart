import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/machine_model.dart';

/// Minimal status indicator — dot + text.
/// Less visual noise than the previous outlined pill.
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status, this.compact = false});

  final MachineStatus status;
  final bool compact;

  Color get _color {
    switch (status) {
      case MachineStatus.operational:
        return AppColors.statusOperational;
      case MachineStatus.underMaintenance:
        return AppColors.statusMaintenance;
      case MachineStatus.offline:
        return AppColors.statusOffline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Status dot
          Container(
            width: compact ? 6 : 7,
            height: compact ? 6 : 7,
            decoration: BoxDecoration(
              color: _color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            status.displayName,
            style: TextStyle(
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.w500,
              color: _color,
              letterSpacing: -0.1,
            ),
          ),
        ],
      ),
    );
  }
}
