import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:online_shopping/view/cart_view.dart';
import 'package:online_shopping/view/payment_page.dart';
import 'package:online_shopping/features/orders/presentation/order_confirmation_page.dart';

void main() {
  testWidgets('checkout proceeds to payment and confirms payment', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: CartView()));

    final checkoutButton = find.text('Proceed to Checkout');
    await tester.ensureVisible(checkoutButton);
    await tester.pumpAndSettle();
    await tester.tap(checkoutButton);
    await tester.pumpAndSettle();

    final proceedToPaymentButton = find.text('Proceed to Payment');
    await tester.ensureVisible(proceedToPaymentButton);
    await tester.pumpAndSettle();
    await tester.tap(proceedToPaymentButton);
    await tester.pumpAndSettle();

    expect(find.byType(PaymentPage), findsOneWidget);

    final confirmPaymentButton = find.text('Confirm Payment');
    await tester.ensureVisible(confirmPaymentButton);
    await tester.pumpAndSettle();
    await tester.tap(confirmPaymentButton);
    await tester.pumpAndSettle();

    expect(find.byType(OrderConfirmationPage), findsOneWidget);
  });
}
