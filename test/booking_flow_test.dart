import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:homeease/main.dart';

void main() {
  // Use bundled fonts so the test never reaches the network.
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  // A tall surface so the whole booking page (all seven slots) is laid out
  // rather than lazily built out of view.
  Future<void> useTallSurface(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(600, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
  }

  testWidgets('books a service end to end', (tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const HomeEaseApp());
    await tester.pumpAndSettle();

    // Dashboard shows the header and all four services with prices.
    expect(find.text('Welcome to HomeEase! 👋'), findsOneWidget);
    expect(find.text('Cleaning'), findsOneWidget);
    expect(find.text('Babysitting'), findsOneWidget);
    expect(find.text('INR 100 / service'), findsOneWidget); // Cleaning
    expect(find.text('INR 300 / service'), findsOneWidget); // Electrical
    expect(find.text('INR 100 / hour'), findsOneWidget); // Babysitting

    // Tap Cleaning → booking page shows the passed service and price.
    await tester.tap(find.text('Cleaning'));
    await tester.pumpAndSettle();

    expect(find.text('Cleaning'), findsOneWidget);
    expect(find.text('INR 100 / service'), findsOneWidget);
    expect(find.text('Select a Time Slot (Today)'), findsOneWidget);
    expect(find.text('10:00 AM - 11:00 AM'), findsOneWidget);
    expect(find.text('4:00 PM - 5:00 PM'), findsOneWidget);

    // Tap a slot → confirmation sheet shows the exact success message.
    await tester.tap(find.text('2:00 PM - 3:00 PM'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Your booking for Cleaning at 2:00 PM - 3:00 PM is successful! '
        'Total amount to pay: INR 100.',
      ),
      findsOneWidget,
    );

    // Back to Home returns to the dashboard.
    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();
    expect(find.text('What help do you need today?'), findsOneWidget);
  });

  testWidgets('carries the per-hour price for Babysitting', (tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const HomeEaseApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Babysitting'));
    await tester.pumpAndSettle();

    expect(find.text('INR 100 / hour'), findsOneWidget);

    await tester.tap(find.text('10:00 AM - 11:00 AM'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Your booking for Babysitting at 10:00 AM - 11:00 AM is successful! '
        'Total amount to pay: INR 100.',
      ),
      findsOneWidget,
    );
  });
}
