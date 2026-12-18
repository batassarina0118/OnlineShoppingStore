import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:online_shopping/view/admin/payments_view.dart';

void main() {
  testWidgets('payment management shows summary and updates payment status', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: PaymentManagementView()));

    expect(find.text('Payment Management'), findsOneWidget);
    expect(find.text('NPR 7,400'), findsOneWidget);
    expect(find.text('ORD-25390'), findsOneWidget);

    await tester.ensureVisible(find.text('Mark as paid'));
    await tester.tap(find.text('Mark as paid'));
    await tester.pumpAndSettle();

    expect(find.text('Mark as paid'), findsNothing);
  });
}
