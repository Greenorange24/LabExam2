import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labexam2/injection_container.dart' as di;
import 'package:labexam2/presentation/blocs/note_bloc.dart';
import 'package:labexam2/presentation/pages/add_edit_note_page.dart';

void main() {
  setUpAll(() async {
    await di.init();
  });

  testWidgets('AddEditNotePage form validation', (WidgetTester tester) async {
    // Build the widget with BlocProvider
    await tester.pumpWidget(
      BlocProvider<NoteBloc>(
        create: (context) => di.sl<NoteBloc>(),
        child: const MaterialApp(home: AddEditNotePage()),
      ),
    );

    // Find the form fields
    final titleField = find.byType(TextFormField).first;
    final contentField = find.byType(TextFormField).last;
    final saveButton = find.byIcon(Icons.save);

    // Test empty form submission
    await tester.tap(saveButton);
    await tester.pump();

    // Check for validation errors
    expect(find.text('Please enter a title'), findsOneWidget);
    expect(find.text('Please enter content'), findsOneWidget);

    // Enter valid data
    await tester.enterText(titleField, 'Test Title');
    await tester.enterText(contentField, 'Test Content');
    await tester.tap(saveButton);
    await tester.pump();

    // Validation should pass (no error messages)
    expect(find.text('Please enter a title'), findsNothing);
    expect(find.text('Please enter content'), findsNothing);
  });
}
