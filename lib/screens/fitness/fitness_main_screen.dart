import 'package:flutter/material.dart';
import '../../services/fitness_service.dart';
import 'fitness_dashboard_screen.dart';
import 'fitness_permission_screen.dart';

class FitnessMainScreen extends StatefulWidget {
  const FitnessMainScreen({super.key});

  @override
  State<FitnessMainScreen> createState() => _FitnessMainScreenState();
}

class _FitnessMainScreenState extends State<FitnessMainScreen> {
  final _fitnessService = FitnessService();
  bool _isLoading = true;
  bool _hasPermissions = false;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    setState(() => _isLoading = true);
    
    try {
      final permissions = await _fitnessService.checkPermissions().timeout(
        const Duration(seconds: 5),
        onTimeout: () => {
          'location': false,
          'activity': false,
        },
      );
      final hasAll = permissions['location']! && permissions['activity']!;
      
      setState(() {
        _hasPermissions = hasAll;
        _isLoading = false;
      });
    } catch (e) {
      print("Error checking permissions in FitnessMainScreen: $e");
      setState(() {
        _hasPermissions = false;
        _isLoading = false;
      });
    }
  }

  void _onPermissionsGranted() {
    setState(() {
      _hasPermissions = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_hasPermissions) {
      return const FitnessDashboardScreen();
    }

    return FitnessPermissionScreen();
  }
}

