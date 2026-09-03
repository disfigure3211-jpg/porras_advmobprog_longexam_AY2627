import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/newsfeed_screen.dart';
import 'screens/register_screen.dart';
import 'models/user_model.dart';
import 'services/user_service.dart';
import 'widgets/constants.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final savedUser = await UserService().loadSavedUser();
  runApp(PorrasFacebook(savedUser: savedUser));
}

class PorrasFacebook extends StatelessWidget {
  final User? savedUser;

  const PorrasFacebook({super.key, this.savedUser});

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
          initialRoute: savedUser == null ? '/login' : '/home',
          routes: {
            '/login': (context) => const LoginPage(),
            '/register': (context) => const RegisterScreen(),
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/home': (context) => HomeScreen(
                  savedUser: savedUser,
                ),
          },
        );
      },
    );
  }
}
