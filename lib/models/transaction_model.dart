import 'package:flutter/material.dart';

enum TransactionCategory {
  food,
  travel,
  shopping,
  entertainment,
  bills,
  health,
  education,
  groceries,
  subscriptions,
  transfer,
}

extension TransactionCategoryExtension on TransactionCategory {
  String get label {
    switch (this) {
      case TransactionCategory.food:
        return 'Food';
      case TransactionCategory.travel:
        return 'Travel';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      case TransactionCategory.bills:
        return 'Bills';
      case TransactionCategory.health:
        return 'Health';
      case TransactionCategory.education:
        return 'Education';
      case TransactionCategory.groceries:
        return 'Groceries';
      case TransactionCategory.subscriptions:
        return 'Subscriptions';
      case TransactionCategory.transfer:
        return 'Transfer';
    }
  }

  IconData get icon {
    switch (this) {
      case TransactionCategory.food:
        return Icons.restaurant_rounded;
      case TransactionCategory.travel:
        return Icons.flight_rounded;
      case TransactionCategory.shopping:
        return Icons.shopping_bag_rounded;
      case TransactionCategory.entertainment:
        return Icons.movie_rounded;
      case TransactionCategory.bills:
        return Icons.receipt_long_rounded;
      case TransactionCategory.health:
        return Icons.favorite_rounded;
      case TransactionCategory.education:
        return Icons.school_rounded;
      case TransactionCategory.groceries:
        return Icons.local_grocery_store_rounded;
      case TransactionCategory.subscriptions:
        return Icons.subscriptions_rounded;
      case TransactionCategory.transfer:
        return Icons.swap_horiz_rounded;
    }
  }

  Color get color {
    switch (this) {
      case TransactionCategory.food:
        return const Color(0xFFFF6B6B);
      case TransactionCategory.travel:
        return const Color(0xFF4ECDC4);
      case TransactionCategory.shopping:
        return const Color(0xFFFFD93D);
      case TransactionCategory.entertainment:
        return const Color(0xFF6C5CE7);
      case TransactionCategory.bills:
        return const Color(0xFFFF8A5C);
      case TransactionCategory.health:
        return const Color(0xFFFF6B9D);
      case TransactionCategory.education:
        return const Color(0xFF48DBFB);
      case TransactionCategory.groceries:
        return const Color(0xFF0ABF53);
      case TransactionCategory.subscriptions:
        return const Color(0xFFA29BFE);
      case TransactionCategory.transfer:
        return const Color(0xFF74B9FF);
    }
  }

  Color get gradientEnd {
    switch (this) {
      case TransactionCategory.food:
        return const Color(0xFFEE5A24);
      case TransactionCategory.travel:
        return const Color(0xFF0ABDE3);
      case TransactionCategory.shopping:
        return const Color(0xFFF9CA24);
      case TransactionCategory.entertainment:
        return const Color(0xFFA55EEA);
      case TransactionCategory.bills:
        return const Color(0xFFFC5C65);
      case TransactionCategory.health:
        return const Color(0xFFEB3B5A);
      case TransactionCategory.education:
        return const Color(0xFF0984E3);
      case TransactionCategory.groceries:
        return const Color(0xFF20BF6B);
      case TransactionCategory.subscriptions:
        return const Color(0xFF6C5CE7);
      case TransactionCategory.transfer:
        return const Color(0xFF0984E3);
    }
  }
}

class TransactionItem {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final TransactionCategory category;
  final DateTime date;
  final bool isIncome;

  const TransactionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.category,
    required this.date,
    this.isIncome = false,
  });
}

class CategorySummary {
  final TransactionCategory category;
  final double totalAmount;
  final int transactionCount;
  final double percentage;

  const CategorySummary({
    required this.category,
    required this.totalAmount,
    required this.transactionCount,
    required this.percentage,
  });
}
