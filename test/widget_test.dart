import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

// Make sure these imports match your actual file structure
import 'package:focus_guard/main.dart';
import 'package:focus_guard/providers/focus_provider.dart';

void main() {
  testWidgets('Focus Guard basic UI test', (WidgetTester tester) async {
    // 1. Build our app and trigger a frame.
    // We MUST wrap it in the Provider so the test environment has access to the state!
    await tester.pumpWidget(
      MultiProvider(
        providers: [ChangeNotifierProvider(create: (_) => FocusProvider())],
        child: const FocusGuardApp(),
      ),
    );

    // 2. Verify that our timer starts at 25:00.
    expect(find.text('25:00'), findsOneWidget);

    // 3. Verify that the START and RESET buttons are present.
    expect(find.text('START'), findsOneWidget);
    expect(find.text('RESET'), findsOneWidget);

    // 4. Test adding a task.
    // First, find the text field and enter some text.
    await tester.enterText(find.byType(TextField), 'Complete widget test');

    // Tap the '+' icon to add the task and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump(); // Pump rebuilds the UI after the state changes

    // 5. Verify that the task is now visible in the list.
    expect(find.text('Complete widget test'), findsOneWidget);
  });
}
