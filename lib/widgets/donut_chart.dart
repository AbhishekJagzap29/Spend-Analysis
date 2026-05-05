import 'dart:math';
import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../theme/app_theme.dart';

class SpendDonutChart extends StatefulWidget {
  final List<CategorySummary> summaries;
  final double totalSpend;

  const SpendDonutChart({
    super.key,
    required this.summaries,
    required this.totalSpend,
  });

  @override
  State<SpendDonutChart> createState() => _SpendDonutChartState();
}

class _SpendDonutChartState extends State<SpendDonutChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _sweepAnimation;
  int? _hoveredIndex;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _sweepAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _sweepAnimation,
      builder: (context, child) {
        return SizedBox(
          height: 220,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(200, 200),
                painter: _DonutPainter(
                  summaries: widget.summaries,
                  progress: _sweepAnimation.value,
                  hoveredIndex: _hoveredIndex,
                ),
              ),
              // Center label
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '₹${_formatAmount(widget.totalSpend * _sweepAnimation.value)}',
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Total Spent',
                    style: TextStyle(
                      color: AppTheme.textTertiary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatAmount(double amount) {
    if (amount >= 100000) {
      return '${(amount / 1000).toStringAsFixed(1)}k';
    }
    return amount.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<CategorySummary> summaries;
  final double progress;
  final int? hoveredIndex;

  _DonutPainter({
    required this.summaries,
    required this.progress,
    this.hoveredIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;
    const strokeWidth = 22.0;
    final rect = Rect.fromCircle(
      center: center,
      radius: radius - strokeWidth / 2,
    );

    // Background circle
    final bgPaint = Paint()
      ..color = AppTheme.cardDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius - strokeWidth / 2, bgPaint);

    // Draw segments
    double startAngle = -pi / 2;
    for (int i = 0; i < summaries.length; i++) {
      final sweep = (summaries[i].percentage / 100) * 2 * pi * progress;
      final isHovered = hoveredIndex == i;
      final segmentStroke = isHovered ? strokeWidth + 4 : strokeWidth;

      final paint = Paint()
        ..shader = LinearGradient(
          colors: [
            summaries[i].category.color,
            summaries[i].category.gradientEnd,
          ],
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = segmentStroke
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, startAngle, sweep, false, paint);

      // Glow effect
      final glowPaint = Paint()
        ..shader = LinearGradient(
          colors: [
            summaries[i].category.color.withOpacity(0.15),
            summaries[i].category.gradientEnd.withOpacity(0.05),
          ],
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = segmentStroke + 8
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

      canvas.drawArc(rect, startAngle, sweep, false, glowPaint);

      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.hoveredIndex != hoveredIndex;
  }
}
