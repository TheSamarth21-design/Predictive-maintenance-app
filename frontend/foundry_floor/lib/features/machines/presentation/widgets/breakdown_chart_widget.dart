import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';

/// Breakdown Incident Frequency Line Graph Widget with clickable navigation to /breakdown.
class BreakdownChartWidget extends StatelessWidget {
  const BreakdownChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return Card(
      child: InkWell(
        onTap: () => context.go('/breakdown'),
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
                    'Breakdown Incidents',
                    style: TextStyle(
                      color: subtitleColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.steelGray),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '2 Incidents',
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.statusHealthy.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      '-50%',
                      style: TextStyle(
                        color: AppColors.statusHealthy,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 100,
                width: double.infinity,
                child: CustomPaint(
                  painter: _LineGraphPainter(color: AppColors.statusCritical),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LineGraphPainter extends CustomPainter {
  _LineGraphPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, size.height * 0.7)
      ..cubicTo(size.width * 0.2, size.height * 0.3, size.width * 0.4, size.height * 0.9, size.width * 0.6, size.height * 0.4)
      ..cubicTo(size.width * 0.8, size.height * 0.1, size.width * 0.9, size.height * 0.8, size.width, size.height * 0.2);

    final linePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [color.withValues(alpha: 0.25), color.withValues(alpha: 0.0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
