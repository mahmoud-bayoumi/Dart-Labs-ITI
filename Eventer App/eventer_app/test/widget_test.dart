import 'package:flutter_test/flutter_test.dart';
import 'package:eventer_app/main.dart';

void main() {
  testWidgets('App starts smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const EventHubApp());

    // Verify that EventHubApp is rendered.
    expect(find.byType(EventHubApp), findsOneWidget);
  });
}
