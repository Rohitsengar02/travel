import 'package:flutter/material.dart';
import 'package:visit/screens/onboarding/onboarding_intro_screen.dart';
import 'package:visit/screens/home_screen.dart'; // Added for direct testing
import 'package:visit/theme/app_theme.dart';

// Global theme notifier
final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(ThemeMode.system);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, themeMode, child) {
        return MaterialApp(
          title: 'Planora',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          home: const OnboardingIntroScreen(),
          // home: const HomeScreen(),
        );
      },
    );
  }
}
