import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:online_shopping/view/cart_view.dart';
import 'package:online_shopping/view/checkout_view.dart';

void main() {
  testWidgets('proceed to checkout opens the checkout view', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: CartView()),
    );

    final checkoutButton = find.text('Proceed to Checkout');
    await tester.ensureVisible(checkoutButton);
    await tester.pumpAndSettle();
    await tester.tap(checkoutButton);
    await tester.pumpAndSettle();

    expect(find.byType(CheckoutView), findsOneWidget);
  });
}
