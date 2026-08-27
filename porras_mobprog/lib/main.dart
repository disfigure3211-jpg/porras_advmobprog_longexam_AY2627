import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/newsfeed_screen.dart';
import 'screens/register_screen.dart';
import 'widgets/constants.dart';

void main() => runApp(const PorrasFacebook());

class PorrasFacebook extends StatelessWidget {
  const PorrasFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Facebook Replication',
          themeMode: ThemeMode.dark,
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: FB_PRIMARY,
            appBarTheme: const AppBarTheme(
              backgroundColor: FB_SECONDARY,
              elevation: 0,
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: FB_SECONDARY,
              selectedItemColor: FB_OPIUM_RED,
              unselectedItemColor: FB_TEXT_COLOR_GREY,
            ),
          ),
          initialRoute: '/login',
          routes: {
            '/login': (context) => const LoginPage(),
            '/register': (context) => const RegisterScreen(),
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
