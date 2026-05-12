import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:our_solor_system/main.dart'; // <- your app package name

void main() {
  testWidgets('Check if Planet List loads', (WidgetTester tester) async {
    await tester.pumpWidget(SolarSystemApp());

    // Verify if the app bar shows the correct title
    expect(find.text('Our Solar System'), findsOneWidget);

    // Verify if the first planet is visible
    expect(find.text('Mercury'), findsOneWidget);

    // Tap on Mercury to go to detail screen
    await tester.tap(find.text('Mercury'));
    await tester.pumpAndSettle(); // Wait for navigation animation

    // Verify if Mercury detail screen is displayed
    expect(find.text('Mercury'), findsWidgets); // title + content
    expect(find.textContaining('Shrinking'), findsOneWidget);
  });
}