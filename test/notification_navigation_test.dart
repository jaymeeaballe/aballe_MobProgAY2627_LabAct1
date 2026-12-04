import 'package:aballe_mobprog/main.dart';
import 'package:aballe_mobprog/screens/newsfeed_screen.dart';
import 'package:aballe_mobprog/screens/notification_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Tapping a notification opens its post in the newsfeed', (
    tester,
  ) async {
    await tester.pumpWidget(const HalluverseApp());

    await tester.tap(find.byIcon(Icons.notifications_none));
    await tester.pumpAndSettle();

    final notificationScreen = find.byType(NotificationScreen);
    final jennieNotification = find.descendant(
      of: notificationScreen,
      matching: find.text('Jennie Kim'),
    );
    final notificationList = find.descendant(
      of: notificationScreen,
      matching: find.byType(Scrollable),
    );

    await tester.scrollUntilVisible(
      jennieNotification,
      400,
      scrollable: notificationList,
    );
    await tester.tap(jennieNotification);
    await tester.pumpAndSettle();

    final bottomNavigationBar = tester.widget<BottomNavigationBar>(
      find.byType(BottomNavigationBar),
    );
    expect(bottomNavigationBar.currentIndex, 0);

    final jennieFeedPost = find.ancestor(
      of: find.descendant(
        of: find.byType(NewsFeedScreen),
        matching: find.text('Jennie Kim'),
      ),
      matching: find.byType(NewsFeedCard),
    );
    expect(
      tester
          .getRect(jennieFeedPost)
          .overlaps(tester.getRect(find.byType(PageView))),
      isTrue,
    );
  });
}
