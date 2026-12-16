import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/main.dart';

void main() {
  testWidgets('WelcomeScreen renders Get Started button', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that welcome title and Get Started button exist.
    expect(find.text('Developer Growth Hub'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
