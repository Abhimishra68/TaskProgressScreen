import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  void setPortraitViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('renders HomeScreen with Schedule tab active by default', (
    WidgetTester tester,
  ) async {
    setPortraitViewport(tester);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Schedule Time'), findsOneWidget);
    expect(find.text('Select Duration of meeting'), findsOneWidget);
    expect(find.text('Schedule'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Family'), findsOneWidget);
  });

  testWidgets('switches to Progress tab and updates period filter selection', (
    WidgetTester tester,
  ) async {
    setPortraitViewport(tester);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();

    expect(find.text('Task Progress'), findsOneWidget);
    expect(find.text('Incomplete'), findsOneWidget);

    for (final label in ['1W', '2W', '1M', '6M', '1Y', 'All']) {
      expect(find.text(label), findsOneWidget);
    }

    await tester.tap(find.text('1M'));
    await tester.pumpAndSettle();

    expect(find.text('Task Progress'), findsOneWidget);
  });

  testWidgets('switches to Family tab and renders Scott Family chat tasks', (
    WidgetTester tester,
  ) async {
    setPortraitViewport(tester);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Family'));
    await tester.pumpAndSettle();

    expect(find.text('Scott Family'), findsOneWidget);
    expect(find.text('Tasks'), findsOneWidget);
    expect(find.text('Wash Dishes'), findsOneWidget);
    expect(find.text('Type here...'), findsOneWidget);
  });
}
