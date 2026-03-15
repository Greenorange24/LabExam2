import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:labexam2/injection_container.dart' as di;
import 'package:labexam2/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await di.init();
  });

  testWidgets('Add note integration test', (WidgetTester tester) async {
    // Start the app
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Find the add button
    final addButton = find.byIcon(Icons.add);
    expect(addButton, findsOneWidget);

    // Tap the add button
    await tester.tap(addButton);
    await tester.pumpAndSettle();

    // Should navigate to add note page
    expect(find.text('Add Note'), findsOneWidget);

    // Fill the form
    final titleField = find.byType(TextFormField).first;
    final contentField = find.byType(TextFormField).last;
    final saveButton = find.byIcon(Icons.save);

    await tester.enterText(titleField, 'Integration Test Note');
    await tester.enterText(
      contentField,
      'This is a test note for integration testing.',
    );
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    // Should navigate back to list and show the note
    expect(find.text('Integration Test Note'), findsOneWidget);
  });
}
