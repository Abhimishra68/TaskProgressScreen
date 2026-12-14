import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('renders Schedule Time with calendar, smart slots, and today agenda', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Schedule Time'), findsOneWidget);
    expect(find.text('Smart Time Slot Finder'), findsOneWidget);
    expect(find.text('Algorithm Practice & Mock Review'), findsOneWidget);
  });

  testWidgets('switches to Progress tab, verifies RepaintBoundary charts and period filters', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();

    expect(find.text('Task Progress'), findsOneWidget);
    expect(find.text('Completion Velocity'), findsOneWidget);
    expect(find.text('Tasks by Category'), findsOneWidget);
    expect(find.byType(RepaintBoundary), findsWidgets);

    // Switch period filter from 1M to 1W and verify count updates
    await tester.tap(find.text('1W'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Tasks in 1W'), findsOneWidget);

    // Switch donut chart mode from Category to Timing
    await tester.ensureVisible(find.text('Timing'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Timing'));
    await tester.pumpAndSettle();
    expect(find.text('Completion Timing'), findsOneWidget);
  });

  testWidgets('switches to Family Hub tab and sends a live chat message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Family'));
    await tester.pumpAndSettle();

    expect(find.text('Family Hub'), findsOneWidget);
    expect(find.text('Assign Task'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField),
      'Ready for our family dinner sync!',
    );
    await tester.tap(find.byTooltip('Send message'));
    await tester.pumpAndSettle();

    expect(find.text('Ready for our family dinner sync!'), findsOneWidget);
  });
}
