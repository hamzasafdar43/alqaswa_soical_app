import 'package:flutter/material.dart';

import 'screens/create_post_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/reels_screen.dart';
import 'theme.dart';

void main() {
  runApp(const AlQaswaSocialApp());
}

class AlQaswaSocialApp extends StatelessWidget {
  const AlQaswaSocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Al-Qaswa Social',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const MainShell(),
    );
  }
}

/// Bottom navigation: Home, Explore, Create, Reels, Profile.
/// Create opens as a full-screen page instead of a tab.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  static const _createIndex = 2;
  static const _reelsIndex = 3;
  int _index = 0;

  void _select(int i) {
    if (i == _createIndex) {
      Navigator.of(context).push(MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const CreatePostScreen(),
      ));
      return;
    }
    setState(() => _index = i);
  }

  @override
  Widget build(BuildContext context) {
    final dark = _index == _reelsIndex;
    final pages = <Widget>[
      HomeScreen(onOpenReels: () => _select(_reelsIndex)),
      const ExploreScreen(),
      const SizedBox.shrink(), // Create is a pushed page.
      const ReelsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: dark ? AppColors.night : AppColors.paper,
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: dark ? AppColors.night : AppColors.paperRaised,
          indicatorColor: dark ? const Color(0xFF2C3835) : AppColors.brandTint,
          labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: states.contains(WidgetState.selected)
                    ? (dark ? AppColors.paperRaised : AppColors.brandDeep)
                    : (dark ? const Color(0xFFC9BFA9) : AppColors.inkMute),
              )),
          iconTheme: WidgetStateProperty.resolveWith((states) => IconThemeData(
                color: states.contains(WidgetState.selected)
                    ? (dark ? AppColors.paperRaised : AppColors.brandDeep)
                    : (dark ? const Color(0xFFC9BFA9) : AppColors.inkMute),
              )),
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                  color: dark ? Colors.transparent : AppColors.line),
            ),
          ),
          child: NavigationBar(
            height: 68,
            selectedIndex: _index,
            onDestinationSelected: _select,
            destinations: [
              const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home'),
              const NavigationDestination(
                  icon: Icon(Icons.search), label: 'Explore'),
              NavigationDestination(
                icon: Container(
                  width: 48,
                  height: 36,
                  decoration: BoxDecoration(
                    color: dark ? AppColors.paperRaised : AppColors.brandDeep,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.add,
                      color: dark ? AppColors.ink : AppColors.paperRaised),
                ),
                label: 'Create',
              ),
              const NavigationDestination(
                  icon: Icon(Icons.smart_display_outlined),
                  selectedIcon: Icon(Icons.smart_display),
                  label: 'Reels'),
              const NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }
}
