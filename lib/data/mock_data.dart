import '../models/transaction_model.dart';

class MockData {
  static final List<TransactionItem> transactions = [
    // Food - 12 transactions
    TransactionItem(
      id: 'txn_001', title: 'Starbucks Coffee', subtitle: 'Grande Latte',
      amount: 349, category: TransactionCategory.food, date: DateTime(2026, 5, 5, 8, 30),
    ),
    TransactionItem(
      id: 'txn_002', title: 'Zomato Order', subtitle: 'Biryani Paradise',
      amount: 485, category: TransactionCategory.food, date: DateTime(2026, 5, 5, 13, 15),
    ),
    TransactionItem(
      id: 'txn_003', title: 'McDonald\'s', subtitle: 'McSpicy Meal',
      amount: 299, category: TransactionCategory.food, date: DateTime(2026, 5, 4, 19, 45),
    ),
    TransactionItem(
      id: 'txn_004', title: 'Swiggy Instamart', subtitle: 'Snacks & Drinks',
      amount: 187, category: TransactionCategory.food, date: DateTime(2026, 5, 4, 16, 20),
    ),
    TransactionItem(
      id: 'txn_005', title: 'Chai Point', subtitle: 'Masala Chai x2',
      amount: 120, category: TransactionCategory.food, date: DateTime(2026, 5, 3, 10, 0),
    ),
    TransactionItem(
      id: 'txn_006', title: 'Domino\'s Pizza', subtitle: 'Farmhouse Medium',
      amount: 599, category: TransactionCategory.food, date: DateTime(2026, 5, 3, 20, 30),
    ),
    TransactionItem(
      id: 'txn_007', title: 'Subway', subtitle: 'Veggie Delite Sub',
      amount: 269, category: TransactionCategory.food, date: DateTime(2026, 5, 2, 12, 45),
    ),
    TransactionItem(
      id: 'txn_008', title: 'Haldiram\'s', subtitle: 'Thali Dinner',
      amount: 320, category: TransactionCategory.food, date: DateTime(2026, 5, 1, 19, 0),
    ),
    TransactionItem(
      id: 'txn_009', title: 'Blinkit Delivery', subtitle: 'Ice Cream & Cookies',
      amount: 245, category: TransactionCategory.food, date: DateTime(2026, 4, 30, 22, 15),
    ),
    TransactionItem(
      id: 'txn_010', title: 'KFC', subtitle: 'Chicken Bucket',
      amount: 649, category: TransactionCategory.food, date: DateTime(2026, 4, 29, 18, 30),
    ),
    TransactionItem(
      id: 'txn_011', title: 'Street Food', subtitle: 'Pani Puri & Chaat',
      amount: 80, category: TransactionCategory.food, date: DateTime(2026, 4, 28, 17, 0),
    ),
    TransactionItem(
      id: 'txn_012', title: 'Cafe Coffee Day', subtitle: 'Cappuccino + Sandwich',
      amount: 410, category: TransactionCategory.food, date: DateTime(2026, 4, 27, 11, 30),
    ),

    // Travel - 8 transactions
    TransactionItem(
      id: 'txn_013', title: 'Uber Ride', subtitle: 'Home → Office',
      amount: 245, category: TransactionCategory.travel, date: DateTime(2026, 5, 5, 9, 0),
    ),
    TransactionItem(
      id: 'txn_014', title: 'Ola Auto', subtitle: 'Mall → Home',
      amount: 120, category: TransactionCategory.travel, date: DateTime(2026, 5, 4, 21, 0),
    ),
    TransactionItem(
      id: 'txn_015', title: 'Metro Card Recharge', subtitle: 'Monthly Pass',
      amount: 1500, category: TransactionCategory.travel, date: DateTime(2026, 5, 1, 7, 30),
    ),
    TransactionItem(
      id: 'txn_016', title: 'Rapido Bike', subtitle: 'Station → Office',
      amount: 65, category: TransactionCategory.travel, date: DateTime(2026, 4, 30, 8, 45),
    ),
    TransactionItem(
      id: 'txn_017', title: 'Uber Ride', subtitle: 'Airport Drop',
      amount: 890, category: TransactionCategory.travel, date: DateTime(2026, 4, 28, 5, 30),
    ),
    TransactionItem(
      id: 'txn_018', title: 'IRCTC Booking', subtitle: 'Mumbai → Delhi Rajdhani',
      amount: 2450, category: TransactionCategory.travel, date: DateTime(2026, 4, 25, 14, 0),
    ),
    TransactionItem(
      id: 'txn_019', title: 'Petrol Fill', subtitle: 'HP Petrol Pump',
      amount: 2000, category: TransactionCategory.travel, date: DateTime(2026, 4, 22, 18, 0),
    ),
    TransactionItem(
      id: 'txn_020', title: 'Toll Charges', subtitle: 'Mumbai-Pune Expressway',
      amount: 315, category: TransactionCategory.travel, date: DateTime(2026, 4, 20, 6, 0),
    ),

    // Shopping - 9 transactions
    TransactionItem(
      id: 'txn_021', title: 'Amazon Order', subtitle: 'Wireless Earbuds',
      amount: 1999, category: TransactionCategory.shopping, date: DateTime(2026, 5, 4, 11, 30),
    ),
    TransactionItem(
      id: 'txn_022', title: 'Myntra', subtitle: 'Summer Collection T-shirts',
      amount: 1249, category: TransactionCategory.shopping, date: DateTime(2026, 5, 3, 22, 0),
    ),
    TransactionItem(
      id: 'txn_023', title: 'Flipkart', subtitle: 'Phone Case & Screen Guard',
      amount: 549, category: TransactionCategory.shopping, date: DateTime(2026, 5, 2, 15, 0),
    ),
    TransactionItem(
      id: 'txn_024', title: 'Decathlon', subtitle: 'Running Shoes',
      amount: 2499, category: TransactionCategory.shopping, date: DateTime(2026, 4, 29, 16, 30),
    ),
    TransactionItem(
      id: 'txn_025', title: 'IKEA', subtitle: 'Desk Lamp & Organizer',
      amount: 1890, category: TransactionCategory.shopping, date: DateTime(2026, 4, 27, 14, 0),
    ),
    TransactionItem(
      id: 'txn_026', title: 'Nykaa', subtitle: 'Skincare Products',
      amount: 780, category: TransactionCategory.shopping, date: DateTime(2026, 4, 25, 20, 30),
    ),
    TransactionItem(
      id: 'txn_027', title: 'Croma', subtitle: 'USB-C Hub',
      amount: 1299, category: TransactionCategory.shopping, date: DateTime(2026, 4, 23, 12, 0),
    ),
    TransactionItem(
      id: 'txn_028', title: 'Ajio', subtitle: 'Formal Shirt',
      amount: 899, category: TransactionCategory.shopping, date: DateTime(2026, 4, 21, 19, 0),
    ),
    TransactionItem(
      id: 'txn_029', title: 'Amazon Fresh', subtitle: 'Household Essentials',
      amount: 650, category: TransactionCategory.shopping, date: DateTime(2026, 4, 19, 10, 0),
    ),

    // Entertainment - 6 transactions
    TransactionItem(
      id: 'txn_030', title: 'BookMyShow', subtitle: 'Avengers Tickets x2',
      amount: 680, category: TransactionCategory.entertainment, date: DateTime(2026, 5, 4, 18, 0),
    ),
    TransactionItem(
      id: 'txn_031', title: 'PlayStation Store', subtitle: 'Elden Ring DLC',
      amount: 1499, category: TransactionCategory.entertainment, date: DateTime(2026, 5, 1, 21, 0),
    ),
    TransactionItem(
      id: 'txn_032', title: 'Comic Con Tickets', subtitle: 'Day Pass x1',
      amount: 999, category: TransactionCategory.entertainment, date: DateTime(2026, 4, 28, 10, 0),
    ),
    TransactionItem(
      id: 'txn_033', title: 'Bowling Alley', subtitle: '2 Games + Shoes',
      amount: 450, category: TransactionCategory.entertainment, date: DateTime(2026, 4, 26, 16, 0),
    ),
    TransactionItem(
      id: 'txn_034', title: 'Escape Room', subtitle: 'Group of 4',
      amount: 800, category: TransactionCategory.entertainment, date: DateTime(2026, 4, 23, 15, 0),
    ),
    TransactionItem(
      id: 'txn_035', title: 'Spotify Subscription', subtitle: 'Premium Family',
      amount: 179, category: TransactionCategory.entertainment, date: DateTime(2026, 4, 20, 0, 0),
    ),

    // Bills - 6 transactions
    TransactionItem(
      id: 'txn_036', title: 'Electricity Bill', subtitle: 'Tata Power - April',
      amount: 1850, category: TransactionCategory.bills, date: DateTime(2026, 5, 3, 10, 0),
    ),
    TransactionItem(
      id: 'txn_037', title: 'WiFi Bill', subtitle: 'JioFiber Monthly',
      amount: 999, category: TransactionCategory.bills, date: DateTime(2026, 5, 1, 0, 0),
    ),
    TransactionItem(
      id: 'txn_038', title: 'Mobile Recharge', subtitle: 'Airtel ₹599 Plan',
      amount: 599, category: TransactionCategory.bills, date: DateTime(2026, 4, 28, 8, 0),
    ),
    TransactionItem(
      id: 'txn_039', title: 'Gas Bill', subtitle: 'Mahanagar Gas',
      amount: 420, category: TransactionCategory.bills, date: DateTime(2026, 4, 25, 9, 0),
    ),
    TransactionItem(
      id: 'txn_040', title: 'Water Bill', subtitle: 'Municipal Corp',
      amount: 350, category: TransactionCategory.bills, date: DateTime(2026, 4, 22, 11, 0),
    ),
    TransactionItem(
      id: 'txn_041', title: 'Society Maintenance', subtitle: 'May 2026',
      amount: 3500, category: TransactionCategory.bills, date: DateTime(2026, 5, 5, 0, 0),
    ),

    // Health - 5 transactions
    TransactionItem(
      id: 'txn_042', title: 'Apollo Pharmacy', subtitle: 'Monthly Vitamins',
      amount: 560, category: TransactionCategory.health, date: DateTime(2026, 5, 2, 10, 30),
    ),
    TransactionItem(
      id: 'txn_043', title: 'Cult.fit Membership', subtitle: 'Quarterly Plan',
      amount: 3000, category: TransactionCategory.health, date: DateTime(2026, 4, 30, 7, 0),
    ),
    TransactionItem(
      id: 'txn_044', title: 'Eye Checkup', subtitle: 'Lenskart Clinic',
      amount: 500, category: TransactionCategory.health, date: DateTime(2026, 4, 26, 11, 0),
    ),
    TransactionItem(
      id: 'txn_045', title: 'Dental Cleaning', subtitle: 'Clove Dental',
      amount: 1200, category: TransactionCategory.health, date: DateTime(2026, 4, 22, 14, 0),
    ),
    TransactionItem(
      id: 'txn_046', title: 'Practo Consultation', subtitle: 'Dermatologist',
      amount: 700, category: TransactionCategory.health, date: DateTime(2026, 4, 18, 16, 0),
    ),

    // Education - 4 transactions
    TransactionItem(
      id: 'txn_047', title: 'Udemy Course', subtitle: 'Flutter Advanced',
      amount: 449, category: TransactionCategory.education, date: DateTime(2026, 5, 1, 22, 0),
    ),
    TransactionItem(
      id: 'txn_048', title: 'Book Purchase', subtitle: 'Clean Code by R. Martin',
      amount: 650, category: TransactionCategory.education, date: DateTime(2026, 4, 27, 15, 0),
    ),
    TransactionItem(
      id: 'txn_049', title: 'Coursera Plus', subtitle: 'Monthly Subscription',
      amount: 2799, category: TransactionCategory.education, date: DateTime(2026, 4, 24, 0, 0),
    ),
    TransactionItem(
      id: 'txn_050', title: 'Stationery', subtitle: 'Notebook & Pens',
      amount: 180, category: TransactionCategory.education, date: DateTime(2026, 4, 20, 13, 0),
    ),

    // Groceries - 4 transactions
    TransactionItem(
      id: 'txn_051', title: 'BigBasket', subtitle: 'Weekly Groceries',
      amount: 2350, category: TransactionCategory.groceries, date: DateTime(2026, 5, 4, 9, 0),
    ),
    TransactionItem(
      id: 'txn_052', title: 'D-Mart', subtitle: 'Monthly Stock-up',
      amount: 4200, category: TransactionCategory.groceries, date: DateTime(2026, 4, 28, 11, 0),
    ),
    TransactionItem(
      id: 'txn_053', title: 'Local Vegetable Market', subtitle: 'Veggies & Fruits',
      amount: 380, category: TransactionCategory.groceries, date: DateTime(2026, 4, 24, 7, 30),
    ),
    TransactionItem(
      id: 'txn_054', title: 'Nature\'s Basket', subtitle: 'Organic Produce',
      amount: 890, category: TransactionCategory.groceries, date: DateTime(2026, 4, 19, 10, 0),
    ),

    // Subscriptions - 2 transactions
    TransactionItem(
      id: 'txn_055', title: 'Netflix', subtitle: 'Premium Plan',
      amount: 649, category: TransactionCategory.subscriptions, date: DateTime(2026, 5, 1, 0, 0),
    ),
    TransactionItem(
      id: 'txn_056', title: 'iCloud Storage', subtitle: '200GB Plan',
      amount: 219, category: TransactionCategory.subscriptions, date: DateTime(2026, 4, 29, 0, 0),
    ),

    // Transfer - 1 transaction (income)
    TransactionItem(
      id: 'txn_057', title: 'Salary Credit', subtitle: 'April 2026 Salary',
      amount: 65000, category: TransactionCategory.transfer, date: DateTime(2026, 5, 1, 12, 0),
      isIncome: true,
    ),
  ];

  static List<CategorySummary> getCategorySummaries() {
    final Map<TransactionCategory, double> categoryTotals = {};
    final Map<TransactionCategory, int> categoryCounts = {};
    double totalSpend = 0;

    for (final txn in transactions) {
      if (!txn.isIncome) {
        categoryTotals[txn.category] =
            (categoryTotals[txn.category] ?? 0) + txn.amount;
        categoryCounts[txn.category] =
            (categoryCounts[txn.category] ?? 0) + 1;
        totalSpend += txn.amount;
      }
    }

    final summaries = <CategorySummary>[];
    for (final category in TransactionCategory.values) {
      final total = categoryTotals[category] ?? 0;
      if (total > 0) {
        summaries.add(CategorySummary(
          category: category,
          totalAmount: total,
          transactionCount: categoryCounts[category] ?? 0,
          percentage: (total / totalSpend) * 100,
        ));
      }
    }

    summaries.sort((a, b) => b.totalAmount.compareTo(a.totalAmount));
    return summaries;
  }

  static double get totalSpend {
    return transactions
        .where((t) => !t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  static double get totalIncome {
    return transactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  /// Mock last month's total spend for % change comparison
  static const double lastMonthSpend = 42500;

  static List<String> get insights => [
    '🔥 Food is your top expense at ₹${_formatAmount(getCategorySummaries().firstWhere((s) => s.category == TransactionCategory.food).totalAmount)}',
    '📈 You spent 18% more on Shopping vs last month',
    '💡 3 subscriptions active totaling ₹1,047/mo',
    '🎯 You\'re within budget for Bills this month',
    '🚗 Travel costs dropped 12% this week',
  ];

  static String _formatAmount(double amount) {
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}k';
    }
    return amount.toStringAsFixed(0);
  }
}
