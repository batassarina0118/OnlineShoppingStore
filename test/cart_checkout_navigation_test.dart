import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:online_shopping/view/cart_view.dart';
import 'package:online_shopping/view/checkout_view.dart';

void main() {
  testWidgets('coupon code can be entered and applied', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: CartView()));

    await tester.enterText(find.byType(TextField), 'SAVE10');
    await tester.tap(find.text('Apply'));
    await tester.pump();

    expect(find.text('Coupon "SAVE10" applied'), findsOneWidget);
    expect(find.text('Coupon Discount'), findsOneWidget);
    expect(find.text('- Rs. 40'), findsOneWidget);
    expect(find.text('Rs. 3,960'), findsOneWidget);
  });

  testWidgets('proceed to checkout opens the checkout view', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: CartView()));

    final checkoutButton = find.text('Proceed to Checkout');
    await tester.ensureVisible(checkoutButton);
    await tester.pumpAndSettle();
    await tester.tap(checkoutButton);
    await tester.pumpAndSettle();

    expect(find.byType(CheckoutView), findsOneWidget);
  });

  testWidgets('checkout has Nepal province, district and municipality dropdowns', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: CheckoutView()),
    );

    expect(find.byType(DropdownButtonFormField<String>), findsNWidgets(3));
    expect(find.text('Bagmati'), findsOneWidget);
    expect(find.text('Kathmandu'), findsOneWidget);
    expect(find.text('Kathmandu Metropolitan'), findsOneWidget);
  });
}
