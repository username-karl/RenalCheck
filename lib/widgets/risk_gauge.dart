import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RiskGauge extends StatefulWidget {
  final double score;
  final String riskLevel;
  final double size;

  const RiskGauge({
    super.key,
    required this.score,
    required this.riskLevel,
    this.size = 200,
  });

  @override
  State<RiskGauge> createState() => _RiskGaugeState();
}

class _RiskGaugeState extends State<RiskGauge> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: widget.score)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void didUpdateWidget(RiskGauge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.score != widget.score) {
      _animation = Tween<double>(begin: _animation.value, end: widget.score)
          .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
      _controller
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return SizedBox(
          width: widget.size,
          height: widget.size * 0.65,
          child: CustomPaint(
            painter: _GaugePainter(
              value: _animation.value,
              maxValue: 10,
            ),
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(top: widget.size * 0.15),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.score == 0 ? '--' : _animation.value.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: widget.size * 0.16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.onSurface,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    Text(
                      widget.riskLevel,
                      style: TextStyle(
                        fontSize: widget.size * 0.05,
                        fontWeight: FontWeight.w600,
                        color: _getRiskColor(widget.riskLevel),
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Color _getRiskColor(String level) {
    switch (level) {
      case 'LOW RISK':
        return AppColors.success;
      case 'MODERATE RISK':
        return AppColors.warning;
      case 'HIGH RISK':
        return AppColors.error;
      default:
        return AppColors.onSurfaceVariant;
    }
  }
}

class _GaugePainter extends CustomPainter {
  final double value;
  final double maxValue;

  _GaugePainter({required this.value, required this.maxValue});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.9);
    final radius = size.width * 0.42;
    const startAngle = math.pi;
    const sweepAngle = math.pi;
    final strokeWidth = size.width * 0.06;

    // Background arc
    final bgPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = AppColors.surfaceContainerHigh;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      bgPaint,
    );

    // Gradient arc segments
    final segments = [
      (AppColors.success, 0.33),
      (const Color(0xFFFFC107), 0.33),
      (AppColors.warning, 0.17),
      (AppColors.error, 0.17),
    ];

    double currentAngle = startAngle;
    for (final (color, fraction) in segments) {
      final segmentSweep = sweepAngle * fraction;
      final segPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth * 0.85
        ..strokeCap = StrokeCap.butt
        ..color = color.withValues(alpha: 0.25);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        currentAngle,
        segmentSweep,
        false,
        segPaint,
      );
      currentAngle += segmentSweep;
    }

    // Needle
    if (value > 0) {
      final needleAngle = startAngle + (sweepAngle * (value / maxValue));
      final needleLength = radius * 0.75;
      final needleEnd = Offset(
        center.dx + needleLength * math.cos(needleAngle),
        center.dy + needleLength * math.sin(needleAngle),
      );

      final needlePaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..color = AppColors.onSurface;

      canvas.drawLine(center, needleEnd, needlePaint);

      // Center circle
      canvas.drawCircle(center, 6, Paint()..color = AppColors.onSurface);
      canvas.drawCircle(center, 3, Paint()..color = AppColors.surfaceContainerLowest);
    }
  }

  @override
  bool shouldRepaint(_GaugePainter oldDelegate) => oldDelegate.value != value;
}
