// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labexam2/injection_container.dart' as di;

import 'package:labexam2/main.dart';

void main() {
  setUpAll(() async {
    await di.init();
  });

  testWidgets('App loads and shows note list', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Verify appbar title is present
    expect(find.text('Smart Vision Journal'), findsOneWidget);

    // Verify FAB add button is present
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
