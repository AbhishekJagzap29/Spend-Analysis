import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../theme/app_theme.dart';

class CategoryScroll extends StatefulWidget {
  final List<CategorySummary> summaries;
  final TransactionCategory? selectedCategory;
  final ValueChanged<TransactionCategory?> onCategorySelected;

  const CategoryScroll({
    super.key,
    required this.summaries,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  State<CategoryScroll> createState() => _CategoryScrollState();
}

class _CategoryScrollState extends State<CategoryScroll>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeSlide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeSlide = CurvedAnimation(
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: AppTheme.sectionPadding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Spending by Category',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (widget.selectedCategory != null)
                GestureDetector(
                  onTap: () => widget.onCategorySelected(null),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.accentPrimary.withOpacity(0.15),
                      borderRadius: AppTheme.radiusFull,
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.close_rounded,
                            color: AppTheme.accentPrimary, size: 14),
                        SizedBox(width: 4),
                        Text(
                          'Clear',
                          style: TextStyle(
                            color: AppTheme.accentPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.sectionGapSmall),
        SizedBox(
          height: 108,
          child: AnimatedBuilder(
            animation: _fadeSlide,
            builder: (context, child) {
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: widget.summaries.length,
                itemBuilder: (context, index) {
                  final summary = widget.summaries[index];
                  final isSelected =
                      widget.selectedCategory == summary.category;
                  final delay = (index / widget.summaries.length);
                  final itemProgress =
                      (_fadeSlide.value - delay * 0.3).clamp(0.0, 1.0) /
                          (1.0 - delay * 0.3);

                  return Transform.translate(
                    offset: Offset(0, 20 * (1 - itemProgress)),
                    child: Opacity(
                      opacity: itemProgress.clamp(0.0, 1.0),
                      child: _CategoryCard(
                        summary: summary,
                        isSelected: isSelected,
                        onTap: () {
                          widget.onCategorySelected(
                            isSelected ? null : summary.category,
                          );
                        },
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final CategorySummary summary;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.summary,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cat = summary.category;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        width: 100,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [cat.color, cat.gradientEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : AppTheme.cardDark,
          borderRadius: AppTheme.radiusLg,
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : cat.color.withOpacity(0.15),
            width: 1.5,
          ),
          boxShadow: isSelected
              ? AppTheme.glowShadow(cat.color)
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.25)
                    : cat.color.withOpacity(0.15),
                borderRadius: AppTheme.radiusMd,
              ),
              child: Icon(
                cat.icon,
                color: isSelected ? Colors.white : cat.color,
                size: 20,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              cat.label,
              style: TextStyle(
                color: isSelected ? Colors.white : AppTheme.textSecondary,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              '₹${_formatAmount(summary.totalAmount)}',
              style: TextStyle(
                color: isSelected
                    ? Colors.white.withOpacity(0.9)
                    : AppTheme.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatAmount(double amount) {
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}k';
    }
    return amount.toStringAsFixed(0);
  }
}
