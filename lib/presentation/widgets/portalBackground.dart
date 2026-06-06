import 'package:flutter/material.dart';
import 'package:rickandmorty/consrants.dart';

class PortalBackground extends StatelessWidget {
  final Widget child;
  const PortalBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Constants.portalGreen;
    final Color bgColor = Constants.spaceBlue;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0.0, -0.3),
          radius: 1.2,
          colors: [
            primaryColor.withValues(alpha: 0.8),
            primaryColor.withValues(alpha: 0.4),
            bgColor,
          ],
          stops: const [0.2, 0.5, 1.0],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _PortalGlowPainter(primaryColor),
            ),
          ),
          child, // ← غيرنا portal لـ child
        ],
      ),
    );
  }
}

class _PortalGlowPainter extends CustomPainter {
  final Color glowColor;
  _PortalGlowPainter(this.glowColor);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = glowColor.withValues(alpha: 0.3);

    final center = Offset(size.width / 2, size.height / 2);
    for (double radius = 60; radius < size.width; radius += 80) {
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}