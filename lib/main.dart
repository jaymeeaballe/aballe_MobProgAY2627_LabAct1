import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'constants.dart';
import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';

void main() {
  runApp(const HalluverseApp());
}

class HalluverseApp extends StatelessWidget {
  const HalluverseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Hallyuverse',
          theme: ThemeData(
            fontFamily: 'Frutiger',
            colorScheme:
                ColorScheme.fromSeed(
                  seedColor: APP_PRIMARY,
                  brightness: Brightness.light,
                ).copyWith(
                  primary: APP_PRIMARY,
                  secondary: APP_ACCENT,
                  surface: APP_SURFACE,
                ),
            scaffoldBackgroundColor: APP_BACKGROUND,
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: APP_SURFACE,
              selectedItemColor: APP_PRIMARY_DARK,
              unselectedItemColor: APP_MUTED_TEXT,
            ),
            dividerTheme: const DividerThemeData(color: APP_ACCENT),
          ),
          initialRoute: '/home',
          routes: {
            '/home': (context) => const HomeScreen(),
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/notifications': (context) => const HomeScreen(initialIndex: 1),
            '/profile': (context) => const HomeScreen(initialIndex: 2),
          },
        );
      },
    );
  }
}
