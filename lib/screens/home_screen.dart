
import 'package:flutter/material.dart';
import 'package:visit/widgets/custom_bottom_nav.dart';
import 'package:visit/screens/tabs/home_tab.dart';
import 'package:visit/screens/community/community_screen.dart';
import 'package:visit/screens/profile/profile_screen.dart';
import 'package:visit/screens/fitness/fitness_main_screen.dart';

import 'package:visit/screens/reels/reels_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeTab(),
    const CommunityScreen(),
    const ReelsScreen(), // Updated to real screen
    const FitnessMainScreen(),
    const ProfileScreen(), // ✅ FULL Premium Profile Screen with all settings
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0;
          });
          return false;
        }
        return true;
      },
      child: Scaffold(
        extendBody: true, // Important for floating navbar
        body: Stack(
          children: [
            // Main Content
            IndexedStack(
              index: _selectedIndex,
              children: [
                const HomeTab(),
                const CommunityScreen(),
                ReelsScreen(isActive: _selectedIndex == 2), 
                const FitnessMainScreen(),
                const ProfileScreen(), 
              ],
            ),
  
            // Floating Bottom Nav
            CustomBottomNavBar(
              selectedIndex: _selectedIndex,
              onItemSelected: (index) {
                setState(() => _selectedIndex = index);
              },
            ),
          ],
        ),
      ),
    );
  }
}
