import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';

/// Overall Machine Health Donut Chart Widget with clickable navigation.
class HealthDonutChartWidget extends StatelessWidget {
  const HealthDonutChartWidget({
    super.key,
    required this.healthyCount,
    required this.warningCount,
    required this.criticalCount,
  });

  final int healthyCount;
  final int warningCount;
  final int criticalCount;

  @override
  Widget build(BuildContext context) {
    final total = healthyCount + warningCount + criticalCount;
    final int overallHealthPercentage = total > 0 ? ((healthyCount / total) * 100).round() : 72;
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return Card(
      child: InkWell(
        onTap: () => context.go('/machines'),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Overall Machine Health',
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.steelGray),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  // ── Donut Chart ───────────────────────────────────────
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(120, 120),
                          painter: _DonutChartPainter(
                            healthy: healthyCount > 0 ? healthyCount : 92,
                            warning: warningCount > 0 ? warningCount : 18,
                            critical: criticalCount > 0 ? criticalCount : 10,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '$overallHealthPercentage%',
                              style: TextStyle(
                                color: titleColor,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Text(
                              'Good',
                              style: TextStyle(
                                color: AppColors.statusHealthy,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 24),

                  // ── Health Legend Breakdown ───────────────────────────
                  Expanded(
                    child: Column(
                      children: [
                        _legendRow(context, 'Healthy', healthyCount > 0 ? healthyCount : 92, AppColors.statusHealthy, '/machines', titleColor, subtitleColor),
                        const SizedBox(height: 10),
                        _legendRow(context, 'Warning', warningCount > 0 ? warningCount : 18, AppColors.statusWarning, '/maintenance', titleColor, subtitleColor),
                        const SizedBox(height: 10),
                        _legendRow(context, 'Critical', criticalCount > 0 ? criticalCount : 10, AppColors.statusCritical, '/breakdown', titleColor, subtitleColor),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _legendRow(BuildContext context, String label, int count, Color color, String route, Color titleColor, Color subtitleColor) {
    return InkWell(
      onTap: () => context.go(route),
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: subtitleColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Text(
              '$count',
              style: TextStyle(
                color: titleColor,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  _DonutChartPainter({
    required this.healthy,
    required this.warning,
    required this.critical,
  });

  final int healthy;
  final int warning;
  final int critical;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    final total = (healthy + warning + critical).toDouble();

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;

    double startAngle = -math.pi / 2;

    // Healthy Arc
    final healthySweep = (healthy / total) * math.pi * 2;
    paint.color = AppColors.statusHealthy;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), startAngle, healthySweep - 0.05, false, paint);
    startAngle += healthySweep;

    // Warning Arc
    final warningSweep = (warning / total) * math.pi * 2;
    paint.color = AppColors.statusWarning;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), startAngle, warningSweep - 0.05, false, paint);
    startAngle += warningSweep;

    // Critical Arc
    final criticalSweep = (critical / total) * math.pi * 2;
    paint.color = AppColors.statusCritical;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), startAngle, criticalSweep - 0.05, false, paint);
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) => true;
}
