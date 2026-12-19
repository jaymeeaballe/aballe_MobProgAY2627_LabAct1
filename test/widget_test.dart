import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aballe_mobprog/main.dart';

void main() {
  testWidgets('App launches on the newsfeed', (WidgetTester tester) async {
    await tester.pumpWidget(const HalluverseApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.text('Hallyuverse'), findsOneWidget);
    expect(find.byIcon(Icons.notifications_none), findsOneWidget);
    expect(find.byIcon(Icons.person_outline), findsOneWidget);
  });

  testWidgets('Tapping a post opens the detail screen and likes increment', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const HalluverseApp());

    await tester.tap(find.text('Jungkook Jeon').first);
    await tester.pumpAndSettle();

    // Detail screen shows the like count of the post (1000000).
    expect(find.text('1000000'), findsWidgets);
    await tester.tap(find.byIcon(Icons.thumb_up).last);
    await tester.pumpAndSettle();
    expect(find.text('1000001'), findsOneWidget);
  });
}
