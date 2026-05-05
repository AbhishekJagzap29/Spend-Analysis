import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/mock_data.dart';
import '../models/transaction_model.dart';
import '../theme/app_theme.dart';
import '../widgets/add_transaction_sheet.dart';
import '../widgets/category_scroll.dart';
import '../widgets/donut_chart.dart';
import '../widgets/insights_banner.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late List<TransactionItem> _transactions;
  TransactionCategory? _selectedCategory;
  late AnimationController _fabController;
  late Animation<double> _fabScale;

  @override
  void initState() {
    super.initState();
    _transactions = List.from(MockData.transactions);

    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fabScale = CurvedAnimation(
      parent: _fabController,
      curve: Curves.elasticOut,
    );

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) _fabController.forward();
    });
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  List<TransactionItem> get _filteredTransactions {
    if (_selectedCategory == null) return _transactions;
    return _transactions
        .where((t) => t.category == _selectedCategory)
        .toList();
  }

  double get _totalSpend =>
      _transactions.where((t) => !t.isIncome).fold(0.0, (s, t) => s + t.amount);

  double get _totalIncome =>
      _transactions.where((t) => t.isIncome).fold(0.0, (s, t) => s + t.amount);

  List<CategorySummary> get _categorySummaries {
    final Map<TransactionCategory, double> totals = {};
    final Map<TransactionCategory, int> counts = {};
    double total = 0;

    for (final t in _transactions) {
      if (!t.isIncome) {
        totals[t.category] = (totals[t.category] ?? 0) + t.amount;
        counts[t.category] = (counts[t.category] ?? 0) + 1;
        total += t.amount;
      }
    }

    final summaries = totals.entries.map((e) {
      return CategorySummary(
        category: e.key,
        totalAmount: e.value,
        transactionCount: counts[e.key] ?? 0,
        percentage: total > 0 ? (e.value / total) * 100 : 0,
      );
    }).toList();

    summaries.sort((a, b) => b.totalAmount.compareTo(a.totalAmount));
    return summaries;
  }

  List<String> get _dynamicInsights {
    final summaries = _categorySummaries;
    if (summaries.isEmpty) {
      return [
        'Add your first expense to unlock spend insights.',
        'Your dashboard will update instantly as transactions are added.',
      ];
    }

    final topCategory = summaries.first;
    final lastMonthSpend = MockData.lastMonthSpend;
    final monthlyChange = lastMonthSpend == 0
        ? 0.0
        : ((_totalSpend - lastMonthSpend) / lastMonthSpend) * 100;
    final subscriptionSpend = summaries
        .where((s) => s.category == TransactionCategory.subscriptions)
        .fold(0.0, (sum, s) => sum + s.totalAmount);
    final largeExpenses = _transactions
        .where((t) => !t.isIncome && t.amount >= 2000)
        .length;

    final insights = <String>[
      '${topCategory.category.label} leads this month at ${topCategory.percentage.toStringAsFixed(0)}% of total spend.',
      monthlyChange >= 0
          ? 'Monthly spend is ${monthlyChange.abs().toStringAsFixed(1)}% higher than last month.'
          : 'Monthly spend is ${monthlyChange.abs().toStringAsFixed(1)}% lower than last month.',
    ];

    if (topCategory.percentage >= 35) {
      insights.add(
        '${topCategory.category.label} is above 35% of spend, worth reviewing before month end.',
      );
    }

    if (subscriptionSpend > 0) {
      insights.add(
        'Subscriptions total ₹${_formatCompactAmount(subscriptionSpend)} across recurring services.',
      );
    }

    if (largeExpenses > 0) {
      insights.add('$largeExpenses high-value transactions crossed ₹2,000.');
    }

    return insights;
  }

  void _addTransaction(TransactionItem txn) {
    setState(() {
      _transactions.insert(0, txn);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded,
                color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(
              '${txn.isIncome ? 'Income' : 'Expense'} added: ₹${txn.amount.toStringAsFixed(0)}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        backgroundColor: AppTheme.accentGreen.withOpacity(0.9),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMd),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      ),
    );
  }

  void _removeTransaction(TransactionItem txn) {
    setState(() {
      _transactions.remove(txn);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.delete_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(
              '"${txn.title}" removed',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        backgroundColor: AppTheme.accentRed.withOpacity(0.9),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMd),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        action: SnackBarAction(
          label: 'Undo',
          textColor: Colors.white,
          onPressed: () {
            setState(() {
              _transactions.add(txn);
              _transactions.sort((a, b) => b.date.compareTo(a.date));
            });
          },
        ),
      ),
    );
  }

  void _showAddSheet() {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddTransactionSheet(onAdd: _addTransaction),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredTransactions;
    final summaries = _categorySummaries;

    return Scaffold(
      backgroundColor: AppTheme.scaffoldDark,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── App Bar ──────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 100,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.scaffoldDark,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: AppTheme.radiusSm,
                    ),
                    child: const Icon(
                      Icons.analytics_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'SpendSense',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16, top: 8),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppTheme.cardDark,
                  borderRadius: AppTheme.radiusMd,
                  border: Border.all(
                    color: AppTheme.dividerColor.withOpacity(0.5),
                  ),
                ),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  color: AppTheme.textSecondary,
                  size: 22,
                ),
              ),
            ],
          ),

          // ── Summary Card ─────────────────────────────────────
          SliverToBoxAdapter(
            child: SummaryCard(
              totalSpend: _totalSpend,
              totalIncome: _totalIncome,
              lastMonthSpend: MockData.lastMonthSpend,
              transactionCount: _transactions.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // ── AI Insights ──────────────────────────────────────
          SliverToBoxAdapter(
            child: InsightsBanner(insights: _dynamicInsights),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppTheme.sectionGap)),

          // ── Donut Chart ──────────────────────────────────────
          SliverToBoxAdapter(
            child: SpendDonutChart(
              summaries: summaries,
              totalSpend: _totalSpend,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppTheme.sectionGap)),

          // ── Category Scroll ──────────────────────────────────
          SliverToBoxAdapter(
            child: CategoryScroll(
              summaries: summaries,
              selectedCategory: _selectedCategory,
              onCategorySelected: (cat) {
                HapticFeedback.selectionClick();
                setState(() => _selectedCategory = cat);
              },
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppTheme.sectionGap)),

          // ── Transactions header ──────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: AppTheme.sectionPadding,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Recent Transactions',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${filtered.length} transactions',
                        style: const TextStyle(
                          color: AppTheme.textTertiary,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppTheme.cardDark,
                      borderRadius: AppTheme.radiusFull,
                      border: Border.all(
                        color: AppTheme.dividerColor.withOpacity(0.5),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.swap_vert_rounded,
                            color: AppTheme.textTertiary, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Latest',
                          style: TextStyle(
                            color: AppTheme.textTertiary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // ── Transaction List ─────────────────────────────────
          TransactionList(
            transactions: filtered,
            onDismissed: _removeTransaction,
          ),

          // Bottom padding for FAB
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),

      // ── FAB ──────────────────────────────────────────────────
      floatingActionButton: ScaleTransition(
        scale: _fabScale,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: AppTheme.radiusLg,
            boxShadow: AppTheme.glowShadow(AppTheme.accentPrimary),
          ),
          child: FloatingActionButton(
            onPressed: _showAddSheet,
            elevation: 0,
            backgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: AppTheme.radiusLg,
            ),
            child: Ink(
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: AppTheme.radiusLg,
              ),
              child: const SizedBox(
                width: 56,
                height: 56,
                child: Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatCompactAmount(double amount) {
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}k';
    }
    return amount.toStringAsFixed(0);
  }
}
