import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/presentation/home/view/home_screen.dart';
import 'package:eventer_app/presentation/map/view/map_view_screen.dart';
import 'package:eventer_app/presentation/profile/view/profile_screen.dart';
import 'package:eventer_app/presentation/search/view/search_screen.dart';
import 'package:eventer_app/widgets/app_bottom_nav_bar.dart';

/// Main shell — houses the bottom navigation and the four primary tabs.
/// Tabs: Explore (Home), Events (Search), Map, Profile
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const _screens = [
    HomeScreen(),
    SearchScreen(),
    MapViewScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}