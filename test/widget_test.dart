// Basic widget test for the Yemen Prayer Times placeholder screen.

import 'package:flutter_test/flutter_test.dart';

import 'package:yemen_prayer_times/main.dart';

void main() {
  testWidgets('Placeholder screen shows app title', (WidgetTester tester) async {
    // Build the app and trigger a frame.
    await tester.pumpWidget(const YemenPrayerTimesApp());

    // Verify that the title text is displayed (app bar + body => 2 occurrences).
    expect(find.text('Yemen Prayer Times'), findsWidgets);
  });
}
