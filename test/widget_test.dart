// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mini_form/main.dart';

void main() {
  testWidgets('Mini Form validation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app bar title is correct
    expect(find.text('Mini Form'), findsOneWidget);

    // Verify that both input fields are present (2 TextFormFields)
    expect(find.byType(TextFormField), findsNWidgets(2));

    // Verify that the Submit button is present
    expect(find.widgetWithText(ElevatedButton, 'Submit'), findsOneWidget);

    // Tap the Submit button without filling the form
    await tester.tap(find.widgetWithText(ElevatedButton, 'Submit'));
    await tester.pump();

    // Verify that validation error messages appear
    expect(find.text('Required'), findsWidgets);
  });

  testWidgets('Mini Form submission test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Find the text fields by type (first is name, second is message)
    final textFields = find.byType(TextFormField);
    final nameField = textFields.first;
    final messageField = textFields.last;

    // Enter text into the fields
    await tester.enterText(nameField, 'John Doe');
    await tester.enterText(messageField, 'This is a test message');

    // Tap the Submit button
    await tester.tap(find.widgetWithText(ElevatedButton, 'Submit'));

    // Wait for the preview section to appear
    await tester.pumpAndSettle();

    // Verify that the Preview section is displayed
    expect(find.text('Preview'), findsOneWidget);
    expect(find.text('John Doe'), findsOneWidget);
    expect(find.text('This is a test message'), findsOneWidget);
  });

  testWidgets('Mini Form has correct initial state',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that Preview section is not visible initially
    expect(find.text('Preview'), findsNothing);

    // Verify that the form has 2 text fields
    expect(find.byType(TextFormField), findsNWidgets(2));

    // Verify Submit button exists
    expect(find.text('Submit'), findsOneWidget);
  });

  testWidgets('Mini Form shows success message on submit',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Find and fill the text fields
    final textFields = find.byType(TextFormField);
    await tester.enterText(textFields.first, 'Jane Smith');
    await tester.enterText(textFields.last, 'Hello Flutter!');

    // Tap the Submit button
    await tester.tap(find.text('Submit'));
    await tester.pump();

    // Verify success message appears
    expect(find.text('Form submitted successfully!'), findsOneWidget);

    // Wait for animations to complete
    await tester.pumpAndSettle();

    // Verify preview shows correct data
    expect(find.text('Jane Smith'), findsOneWidget);
    expect(find.text('Hello Flutter!'), findsOneWidget);
  });
}
