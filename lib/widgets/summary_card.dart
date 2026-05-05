import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SummaryCard extends StatefulWidget {
  final double totalSpend;
  final double totalIncome;
  final double lastMonthSpend;
  final int transactionCount;

  const SummaryCard({
    super.key,
    required this.totalSpend,
    required this.totalIncome,
    required this.lastMonthSpend,
    required this.transactionCount,
  });

  @override
  State<SummaryCard> createState() => _SummaryCardState();
}

class _SummaryCardState extends State<SummaryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _animation = CurvedAnimation(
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

  double get _percentChange {
    if (widget.lastMonthSpend == 0) return 0;
    return ((widget.totalSpend - widget.lastMonthSpend) / widget.lastMonthSpend) * 100;
  }

  bool get _isSpendUp => _percentChange >= 0;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: 0.9 + (0.1 * _animation.value),
          child: Opacity(
            opacity: _animation.value.clamp(0.0, 1.0),
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2D1B69), Color(0xFF1A1145)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: AppTheme.radiusXl,
          boxShadow: [
            BoxShadow(
              color: AppTheme.accentPrimary.withOpacity(0.15),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
          border: Border.all(
            color: AppTheme.accentPrimary.withOpacity(0.15),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            // ── Monthly Spend Header ──────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Monthly Spend',
                        style: TextStyle(
                          color: AppTheme.textTertiary,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      AnimatedBuilder(
                        animation: _animation,
                        builder: (context, _) {
                          return Text(
                            '₹${_formatAmount(widget.totalSpend * _animation.value)}',
                            style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -1,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                // % Change badge
                AnimatedBuilder(
                  animation: _animation,
                  builder: (context, _) {
                    final displayPercent = (_percentChange * _animation.value).abs();
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: (_isSpendUp ? AppTheme.accentRed : AppTheme.accentGreen)
                            .withOpacity(0.15),
                        borderRadius: AppTheme.radiusFull,
                        border: Border.all(
                          color: (_isSpendUp ? AppTheme.accentRed : AppTheme.accentGreen)
                              .withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _isSpendUp
                                ? Icons.trending_up_rounded
                                : Icons.trending_down_rounded,
                            color: _isSpendUp
                                ? AppTheme.accentRed
                                : AppTheme.accentGreen,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${displayPercent.toStringAsFixed(1)}%',
                            style: TextStyle(
                              color: _isSpendUp
                                  ? AppTheme.accentRed
                                  : AppTheme.accentGreen,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 4),
            // vs last month text
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'vs ₹${_formatAmount(widget.lastMonthSpend)} last month',
                style: TextStyle(
                  color: AppTheme.textTertiary.withOpacity(0.7),
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Divider
            Container(
              height: 1,
              color: AppTheme.dividerColor.withOpacity(0.2),
            ),

            const SizedBox(height: 16),

            // ── Income / Balance / Expense Row ────────────────
            Row(
              children: [
                _StatItem(
                  label: 'Income',
                  amount: widget.totalIncome,
                  color: AppTheme.accentGreen,
                  icon: Icons.arrow_downward_rounded,
                  animation: _animation,
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppTheme.dividerColor.withOpacity(0.3),
                ),
                _StatItem(
                  label: 'Balance',
                  amount: widget.totalIncome - widget.totalSpend,
                  color: AppTheme.accentSecondary,
                  icon: Icons.account_balance_wallet_rounded,
                  animation: _animation,
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppTheme.dividerColor.withOpacity(0.3),
                ),
                _StatItem(
                  label: 'Expenses',
                  amount: widget.totalSpend,
                  color: AppTheme.accentRed,
                  icon: Icons.arrow_upward_rounded,
                  animation: _animation,
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Budget progress
            _BudgetProgress(
              spent: widget.totalSpend,
              budget: 60000,
              animation: _animation,
            ),
          ],
        ),
      ),
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;
  final IconData icon;
  final Animation<double> animation;

  const _StatItem({
    required this.label,
    required this.amount,
    required this.color,
    required this.icon,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 14),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  color: color.withOpacity(0.8),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          AnimatedBuilder(
            animation: animation,
            builder: (context, _) {
              return Text(
                '₹${_formatAmount(amount * animation.value)}',
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
  }
}

class _BudgetProgress extends StatelessWidget {
  final double spent;
  final double budget;
  final Animation<double> animation;

  const _BudgetProgress({
    required this.spent,
    required this.budget,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (spent / budget).clamp(0.0, 1.0);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Monthly Budget',
              style: TextStyle(
                color: AppTheme.textTertiary,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${(progress * 100).toStringAsFixed(0)}% used',
              style: TextStyle(
                color: progress > 0.8 ? AppTheme.accentRed : AppTheme.accentGreen,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        AnimatedBuilder(
          animation: animation,
          builder: (context, _) {
            return Container(
              height: 6,
              decoration: BoxDecoration(
                color: AppTheme.cardDark.withOpacity(0.5),
                borderRadius: AppTheme.radiusFull,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: progress * animation.value,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: progress > 0.8
                            ? [const Color(0xFFFF5252), const Color(0xFFFF1744)]
                            : [const Color(0xFF6C63FF), const Color(0xFF00D2FF)],
                      ),
                      borderRadius: AppTheme.radiusFull,
                      boxShadow: [
                        BoxShadow(
                          color: (progress > 0.8
                                  ? AppTheme.accentRed
                                  : AppTheme.accentPrimary)
                              .withOpacity(0.4),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
