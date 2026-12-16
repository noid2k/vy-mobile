import 'package:flutter/material.dart';

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;

  final Animation<double>? phase;
  DashedBorderPainter({
    this.phase,
    this.color = const Color(0xFF00FF00),
    this.strokeWidth = 1.0,
    this.dashLength = 30.0,
    this.gapLength = 6.0,
  }) : super(repaint: phase);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()..addRect((Offset.zero & size).deflate(strokeWidth / 2));

    final dashPath = Path();
    for (final metric in path.computeMetrics()) {
      final period = dashLength + gapLength;
      double distance = ((phase?.value ?? 0) - 1) * period;
      while (distance < metric.length) {
        final end = (distance + dashLength).clamp(0.0, metric.length);
        if (end > 0) {
          dashPath.addPath(
            metric.extractPath(distance.clamp(0, end), end),
            Offset.zero,
          );
        }
        distance += period;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(DashedBorderPainter oldDelegate) =>
      phase != oldDelegate.phase ||
      color != oldDelegate.color ||
      strokeWidth != oldDelegate.strokeWidth ||
      dashLength != oldDelegate.dashLength ||
      gapLength != oldDelegate.gapLength;
}

class DashedBorder extends StatelessWidget {
  final Widget child;
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;

  const DashedBorder({
    super.key,
    required this.child,
    this.color = const Color(0xFF00FF00),
    this.strokeWidth = 1.0,
    this.dashLength = 30.0,
    this.gapLength = 6.0,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: DashedBorderPainter(
        color: color,
        strokeWidth: strokeWidth,
        dashLength: dashLength,
        gapLength: gapLength,
      ),
      child: child,
    );
  }
}
