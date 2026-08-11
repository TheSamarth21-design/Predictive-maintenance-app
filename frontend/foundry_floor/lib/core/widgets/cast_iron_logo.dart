import 'package:flutter/material.dart';

/// Cast Iron Foundry Logo Widget representing a molten iron casting ladle & foundry shield.
class CastIronLogoWidget extends StatelessWidget {
  const CastIronLogoWidget({
    super.key,
    this.size = 32,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.25),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFEF4444).withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _CastIronLogoPainter(),
      ),
    );
  }
}

class _CastIronLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Ladle Vessel Body (Foundry Crucible)
    final ladlePath = Path()
      ..moveTo(w * 0.2, h * 0.3)
      ..lineTo(w * 0.8, h * 0.3)
      ..lineTo(w * 0.7, h * 0.75)
      ..arcToPoint(Offset(w * 0.3, h * 0.75), radius: Radius.circular(w * 0.2))
      ..close();

    final ladlePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawPath(ladlePath, ladlePaint);

    // 2. Molten Cast Iron Glow (Liquid Gold/Orange Iron Inside Crucible)
    final moltenPath = Path()
      ..moveTo(w * 0.26, h * 0.38)
      ..quadraticBezierTo(w * 0.5, h * 0.5, w * 0.74, h * 0.38)
      ..lineTo(w * 0.68, h * 0.7)
      ..arcToPoint(Offset(w * 0.32, h * 0.7), radius: Radius.circular(w * 0.15))
      ..close();

    final moltenPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFDE047), Color(0xFFF97316), Color(0xFFEF4444)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(moltenPath, moltenPaint);

    // 3. Pouring Molten Metal Stream Drop
    final streamPath = Path()
      ..moveTo(w * 0.76, h * 0.32)
      ..quadraticBezierTo(w * 0.88, h * 0.5, w * 0.82, h * 0.9)
      ..quadraticBezierTo(w * 0.78, h * 0.6, w * 0.74, h * 0.35)
      ..close();

    final streamPaint = Paint()
      ..color = const Color(0xFFFDE047)
      ..style = PaintingStyle.fill;
    canvas.drawPath(streamPath, streamPaint);

    // 4. Sparkle Droplet
    canvas.drawCircle(Offset(w * 0.86, h * 0.85), w * 0.06, streamPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
