import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/machine_model.dart';

/// Machine Item Card with Amazon-style press micro-scaling & Hero image morphing.
class MachineCard extends StatefulWidget {
  const MachineCard({
    super.key,
    required this.machine,
    required this.onTap,
  });

  final MachineModel machine;
  final VoidCallback onTap;

  @override
  State<MachineCard> createState() => _MachineCardState();
}

class _MachineCardState extends State<MachineCard> {
  double _scale = 1.0;

  Color get _statusColor {
    switch (widget.machine.currentStatus) {
      case MachineStatus.operational:
        return AppColors.statusHealthy;
      case MachineStatus.underMaintenance:
        return AppColors.statusWarning;
      case MachineStatus.offline:
        return AppColors.statusCritical;
    }
  }

  @override
  Widget build(BuildContext context) {
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.98),
      onTapUp: (_) => setState(() => _scale = 1.0),
      onTapCancel: () => setState(() => _scale = 1.0),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 150),
        curve: Curves.fastOutSlowIn,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // ── Hero Shared Element Thumbnail (Amazon Product Style) ──────
                Hero(
                  tag: 'machine_image_${widget.machine.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      width: 64,
                      height: 64,
                      child: widget.machine.imageUrl != null && widget.machine.imageUrl!.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: widget.machine.imageUrl!,
                              fit: BoxFit.cover,
                              placeholder: (_, __) => _placeholder(),
                              errorWidget: (_, __, ___) => _placeholder(),
                            )
                          : _placeholder(),
                    ),
                  ),
                ),
                const SizedBox(width: 14),

                // ── Machine Name & Location ────────────────────────────────
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.machine.name,
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${widget.machine.plant ?? 'Foundry Area'} • ${widget.machine.location ?? 'Line 1'}',
                        style: TextStyle(
                          color: subtitleColor,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // ── Dynamic Status Pill Badge ──────────────────────────────
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    widget.machine.currentStatus.displayName,
                    style: TextStyle(
                      color: _statusColor,
                      fontSize: 12,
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

  Widget _placeholder() {
    return Container(
      color: AppColors.lightGray,
      child: const Icon(
        Icons.precision_manufacturing_outlined,
        size: 28,
        color: AppColors.steelGray,
      ),
    );
  }
}
