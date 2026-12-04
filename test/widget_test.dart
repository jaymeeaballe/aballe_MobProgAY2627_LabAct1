import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aballe_mobprog/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const HalluverseApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.text('halluverse'), findsOneWidget);
    expect(find.byIcon(Icons.people_outline), findsOneWidget);
    expect(find.byIcon(Icons.person_outline), findsOneWidget);

    await tester.tap(find.byIcon(Icons.notifications_none));
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsNWidgets(2));
    expect(find.text('JK'), findsOneWidget);
    expect(find.text('October 11 • 1000000 likes'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Hanni Bar'),
      500,
      scrollable: find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.text('Hanni Bar'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.people_outline));
    await tester.pumpAndSettle();
    expect(find.text('Friends coming soon'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.text('Profile coming soon'), findsOneWidget);
  });

  testWidgets('Newsfeed can scroll to later cards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const HalluverseApp());

    await tester.scrollUntilVisible(
      find.text('Hanni Bar'),
      500,
      scrollable: find.descendant(
        of: find.byType(SingleChildScrollView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hanni Bar'), findsOneWidget);
  });
}
