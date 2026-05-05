import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class InsightsBanner extends StatefulWidget {
  final List<String> insights;

  const InsightsBanner({super.key, required this.insights});

  @override
  State<InsightsBanner> createState() => _InsightsBannerState();
}

class _InsightsBannerState extends State<InsightsBanner>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late Timer _timer;
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));
    _controller.forward();

    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      _nextInsight();
    });
  }

  @override
  void didUpdateWidget(covariant InsightsBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.insights.isNotEmpty && _currentIndex >= widget.insights.length) {
      _currentIndex = 0;
    }
  }

  void _nextInsight() {
    if (widget.insights.isEmpty) return;

    _controller.reverse().then((_) {
      if (!mounted || widget.insights.isEmpty) return;
      setState(() {
        _currentIndex = (_currentIndex + 1) % widget.insights.length;
      });
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.insights.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: AppTheme.sectionPadding,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.accentPrimary.withOpacity(0.12),
            AppTheme.accentSecondary.withOpacity(0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppTheme.radiusLg,
        border: Border.all(
          color: AppTheme.accentPrimary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: AppTheme.radiusMd,
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AI Insight',
                  style: TextStyle(
                    color: AppTheme.accentSecondary,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Text(
                      widget.insights[_currentIndex],
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        height: 1.3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Progress dots
          Column(
            children: List.generate(widget.insights.length, (i) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 4,
                height: i == _currentIndex ? 14 : 4,
                margin: const EdgeInsets.symmetric(vertical: 1.5),
                decoration: BoxDecoration(
                  color: i == _currentIndex
                      ? AppTheme.accentPrimary
                      : AppTheme.textTertiary.withOpacity(0.3),
                  borderRadius: AppTheme.radiusFull,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
