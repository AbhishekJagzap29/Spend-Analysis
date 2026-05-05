import 'package:flutter_test/flutter_test.dart';

import 'package:spend_analysis/main.dart';

void main() {
  testWidgets('SpendSense app renders', (WidgetTester tester) async {
    await tester.pumpWidget(const SpendSenseApp());
    expect(find.text('SpendSense'), findsOneWidget);
  });
}
