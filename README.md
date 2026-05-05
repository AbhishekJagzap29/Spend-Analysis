# SpendSense - Flutter Spend Analysis App

SpendSense is a polished Flutter spend summary screen built for the take-home assignment. It uses hardcoded mock data only, with no backend or authentication, and focuses on a clean mobile dashboard experience with smooth interactions.

## Assignment Coverage

- Header summary card with monthly spend, animated amount counter, and percentage change versus last month.
- Horizontal category scroll for Food, Travel, Shopping, Entertainment, Bills, Health, Education, Groceries, Subscriptions, and Transfer.
- Category cards include icons, spend totals, gradients, and tap-to-filter behavior.
- Recent transactions list with 57 mock transactions.
- Floating action button at the bottom right for adding a transaction.
- Mock/hardcoded data stored locally in the app.

## Extra UI Details

- Dark premium dashboard theme with glass-style cards, gradients, and soft glow effects.
- Animated donut chart showing category-wise spend distribution with percentage legend labels.
- Auto-rotating insights banner generated from the current transaction totals.
- Swipe-to-delete transactions with undo snackbar.
- Add transaction bottom sheet with income/expense toggle, amount, title, description, and category selector.
- Empty transaction state for filtered or cleared lists.
- Staggered list and section animations for a smoother first-load experience.
- Indian Rupee formatting and realistic Indian-context sample transactions.

## Tech Stack

| Area | Details |
| --- | --- |
| Framework | Flutter |
| Language | Dart |
| UI | Material 3, custom widgets, CustomPainter |
| State | Local StatefulWidget/setState |
| Data | Hardcoded mock data |

## Project Structure

```text
lib/
  main.dart
  data/
    mock_data.dart
  models/
    transaction_model.dart
  screens/
    home_screen.dart
  theme/
    app_theme.dart
  widgets/
    add_transaction_sheet.dart
    category_scroll.dart
    donut_chart.dart
    insights_banner.dart
    summary_card.dart
    transaction_list.dart
```

## Getting Started

```bash
flutter pub get
flutter run
```

To run on a specific device:

```bash
flutter devices
flutter run -d <device-id>
```

## AI Tools Used

I used AI tools as allowed in the assignment:

| Tool | How it helped |
| --- | --- |
| Google Antigravity / Gemini | Helped generate the initial Flutter screen structure, widgets, mock transaction data, theme ideas, and interaction patterns. |
| ChatGPT / Codex | Helped review the existing implementation, catch a small wiring issue in the summary card data, and polish this README for submission. |

All final code was reviewed and adjusted manually to match the assignment requirements.

## Notes

- This project intentionally does not use a backend.
- The transaction data is fully mocked in `lib/data/mock_data.dart`.
- The app is designed as a focused spend summary screen rather than a full production finance product.
