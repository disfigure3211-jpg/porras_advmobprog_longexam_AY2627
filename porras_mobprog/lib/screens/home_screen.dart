import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/constants.dart';
import '../widgets/custom_font.dart';
import '../models/user_model.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final User? savedUser;

  const HomeScreen({super.key, this.savedUser});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late final PageController _pageController = PageController();
  String _currentUserName = "John Roy Porras";
  int _currentUserId = 1;
  String _currentUserImage = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (widget.savedUser != null) {
      _currentUserName = '${widget.savedUser!.firstName} ${widget.savedUser!.lastName}'.trim();
      _currentUserId = widget.savedUser!.id;
      _currentUserImage = widget.savedUser!.image;
    } else if (args is Map<String, dynamic>) {
      _currentUserName = args['name'] as String? ?? _currentUserName;
      _currentUserId = args['userId'] as int? ?? _currentUserId;
      _currentUserImage = args['userImage'] as String? ?? _currentUserImage;
    } else if (args is String) {
      _currentUserName = args;
    }
  }

  String get _appBarTitle {
    switch (_selectedIndex) {
      case 0:
        return 'Hellbook';
      case 1:
        return 'Notification';
      case 2:
        return _currentUserName;
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FB_PRIMARY,
      appBar: AppBar(
        backgroundColor: FB_SECONDARY,
        elevation: 0,
        title: CustomFont(
          text: _appBarTitle,
          fontSize: ScreenUtil().setSp(20),
          color: FB_TEXT_COLOR_WHITE,
          fontFamily: 'Klavika',
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const SettingsScreen(),
              ),
            ),
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
        children: [
          const NewsFeedScreen(),
          const NotificationScreen(),
          ProfileScreen(
            userName: _currentUserName,
            userId: _currentUserId,
            userImage: _currentUserImage,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: FB_SECONDARY,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: FB_OPIUM_RED,
        unselectedItemColor: FB_TEXT_COLOR_GREY,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}
