import 'package:flutter_test/flutter_test.dart';
import 'package:vedic/main.dart';

void main() {
  testWidgets('App compilation and boot smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const VedicApp());
    expect(find.byType(VedicApp), findsOneWidget);
  });
}
