
import 'package:flutter/material.dart';
import 'package:visit/screens/home_screen.dart';

/// Temporary Direct Profile Page Access for Testing
/// Remove this file and use OnboardingIntroScreen in main.dart after testing
class ProfileTestScreen extends StatefulWidget {
  const ProfileTestScreen({super.key});

  @override
  State<ProfileTestScreen> createState() => _ProfileTestScreenState();
}

class _ProfileTestScreenState extends State<ProfileTestScreen> {
  @override
  Widget build(BuildContext context) {
    // Navigate directly to home screen with profile tab selected (index 4)
    Future.delayed(Duration.zero, () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );
    });

    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
