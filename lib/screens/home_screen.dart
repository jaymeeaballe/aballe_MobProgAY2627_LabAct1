import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.initialIndex = 0})
    : assert(initialIndex >= 0 && initialIndex < 3);

  final int initialIndex;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int selectedIndex;
  late final PageController pageController;

  static const _titles = ['Hallyuverse', 'Notifications', 'Profile'];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
    pageController = PageController(initialPage: selectedIndex);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: APP_BACKGROUND,
      appBar: AppBar(
        backgroundColor: APP_PRIMARY_LIGHT,
        foregroundColor: APP_PRIMARY_DARK,
        elevation: 0,
        title: Text(
          _titles[selectedIndex],
          style: const TextStyle(
            fontFamily: 'Klavika',
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: PageView(
        controller: pageController,
        children: [
          const NewsFeedScreen(),
          const NotificationScreen(),
          const ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            selectedIndex = page;
          });
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        currentIndex: selectedIndex,
        selectedItemColor: APP_PRIMARY_DARK,
        unselectedItemColor: APP_MUTED_TEXT,
        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });

          pageController.jumpToPage(value);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            activeIcon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
