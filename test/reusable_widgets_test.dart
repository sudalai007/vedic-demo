import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vedic/core/widgets/primary_button.dart';
import 'package:vedic/core/widgets/status_badge.dart';

void main() {
  testWidgets('StatusBadge Rendering Verification', (WidgetTester tester) async {
    // Render Pending status badge
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StatusBadge(status: 'pending'),
        ),
      ),
    );
    expect(find.text('Pending'), findsOneWidget);

    // Render Confirmed status badge
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StatusBadge(status: 'confirmed'),
        ),
      ),
    );
    expect(find.text('Confirmed'), findsOneWidget);

    // Render Completed status badge
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StatusBadge(status: 'completed'),
        ),
      ),
    );
    expect(find.text('Completed'), findsOneWidget);
  });

  testWidgets('PrimaryButton Tap Interaction Verification', (WidgetTester tester) async {
    bool isTapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryButton(
            text: 'Save Details',
            onPressed: () {
              isTapped = true;
            },
          ),
        ),
      ),
    );

    expect(find.text('Save Details'), findsOneWidget);
    
    // Tap the button
    await tester.tap(find.text('Save Details'));
    await tester.pump();
    
    expect(isTapped, isTrue);
  });
}
