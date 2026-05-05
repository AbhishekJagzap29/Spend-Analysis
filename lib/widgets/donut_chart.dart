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
    final visibleSummaries = widget.summaries.take(5).toList();

    return AnimatedBuilder(
      animation: _sweepAnimation,
      builder: (context, child) {
        return Container(
          margin: AppTheme.sectionPadding,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppTheme.cardDark,
            borderRadius: AppTheme.radiusLg,
            border: Border.all(
              color: AppTheme.dividerColor.withOpacity(0.5),
            ),
            boxShadow: AppTheme.softShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Spending Mix',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${widget.summaries.length} categories',
                    style: const TextStyle(
                      color: AppTheme.textTertiary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 190,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(178, 178),
                      painter: _DonutPainter(
                        summaries: widget.summaries,
                        progress: _sweepAnimation.value,
                        hoveredIndex: _hoveredIndex,
                      ),
                    ),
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
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(visibleSummaries.length, (index) {
                  final summary = visibleSummaries[index];
                  return _LegendItem(
                    summary: summary,
                    isActive: _hoveredIndex == index,
                    onTapDown: () => setState(() => _hoveredIndex = index),
                    onTapUp: () => setState(() => _hoveredIndex = null),
                  );
                }),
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

class _LegendItem extends StatelessWidget {
  final CategorySummary summary;
  final bool isActive;
  final VoidCallback onTapDown;
  final VoidCallback onTapUp;

  const _LegendItem({
    required this.summary,
    required this.isActive,
    required this.onTapDown,
    required this.onTapUp,
  });

  @override
  Widget build(BuildContext context) {
    final category = summary.category;

    return GestureDetector(
      onTapDown: (_) => onTapDown(),
      onTapCancel: onTapUp,
      onTapUp: (_) => onTapUp(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isActive
              ? category.color.withOpacity(0.16)
              : AppTheme.surfaceDark.withOpacity(0.7),
          borderRadius: AppTheme.radiusFull,
          border: Border.all(
            color: isActive
                ? category.color.withOpacity(0.6)
                : AppTheme.dividerColor.withOpacity(0.5),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [category.color, category.gradientEnd],
                ),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 7),
            Text(
              category.label,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '${summary.percentage.toStringAsFixed(0)}%',
              style: TextStyle(
                color: category.color,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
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
