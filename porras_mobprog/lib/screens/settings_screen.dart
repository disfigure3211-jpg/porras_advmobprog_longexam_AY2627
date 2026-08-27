import 'package:flutter/material.dart';

import '../widgets/constants.dart';
import '../widgets/custom_font.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = true;
  bool _privateProfile = false;

  void _signOut() {
    Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FB_PRIMARY,
      appBar: AppBar(
        backgroundColor: FB_SECONDARY,
        title: const CustomFont(
          text: 'Settings',
          fontSize: 20,
          color: FB_TEXT_COLOR_WHITE,
          fontFamily: 'Klavika',
        ),
      ),
      body: ListView(
        children: [
          const _SectionTitle(text: 'Preferences'),
          SwitchListTile(
            title: const Text('Notifications'),
            subtitle: const Text('Receive updates about activity'),
            value: _notificationsEnabled,
            activeThumbColor: FB_OPIUM_RED,
            onChanged: (value) => setState(() => _notificationsEnabled = value),
          ),
          SwitchListTile(
            title: const Text('Dark mode'),
            subtitle: const Text('Use the dark appearance'),
            value: _darkModeEnabled,
            activeThumbColor: FB_OPIUM_RED,
            onChanged: (value) => setState(() => _darkModeEnabled = value),
          ),
          SwitchListTile(
            title: const Text('Private profile'),
            subtitle: const Text('Only followers can see your posts'),
            value: _privateProfile,
            activeThumbColor: FB_OPIUM_RED,
            onChanged: (value) => setState(() => _privateProfile = value),
          ),
          const _SectionTitle(text: 'Account'),
          ListTile(
            leading: const Icon(Icons.logout, color: FB_OPIUM_RED),
            title: const Text('Sign out'),
            onTap: _signOut,
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: CustomFont(
        text: text,
        fontSize: 13,
        fontWeight: FontWeight.bold,
        color: FB_TEXT_COLOR_GREY,
      ),
    );
  }
}
