import 'dart:async';
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/foundation.dart';
import '../models/fitness_data.dart';

class FitnessService {
  static final FitnessService _instance = FitnessService._internal();
  factory FitnessService() => _instance;
  FitnessService._internal();

  // Stream controllers
  final _fitnessDataController = StreamController<FitnessData>.broadcast();
  final _locationController = StreamController<Position>.broadcast();
  final _sessionController = StreamController<FitnessSession>.broadcast();

  // Streams
  Stream<FitnessData> get fitnessDataStream => _fitnessDataController.stream;
  Stream<Position> get locationStream => _locationController.stream;
  Stream<FitnessSession> get sessionStream => _sessionController.stream;

  // Private variables
  StreamSubscription<StepCount>? _stepCountSubscription;
  StreamSubscription<Position>? _positionSubscription;
  FitnessSession? _currentSession;
  int _initialStepCount = 0;
  int _sessionSteps = 0;
  DateTime? _sessionStartTime;
  List<RoutePoint> _routePoints = [];

  // Getters
  FitnessSession? get currentSession => _currentSession;
  bool get isTracking => _currentSession?.isActive ?? false;

  // Permission handling
  Future<Map<String, bool>> checkPermissions() async {
    if (kIsWeb) {
      return {
        'location': true,
        'activity': true,
      };
    }
    
    try {
      final locationStatus = await Permission.location.status;
      final activityStatus = await Permission.activityRecognition.status;
      
      return {
        'location': locationStatus.isGranted,
        'activity': activityStatus.isGranted,
      };
    } catch (e) {
      print('Error checking permissions: $e');
      return {
        'location': false,
        'activity': false,
      };
    }
  }

  Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    return status.isGranted;
  }

  Future<bool> requestActivityPermission() async {
    final status = await Permission.activityRecognition.request();
    return status.isGranted;
  }

  Future<Map<String, bool>> requestAllPermissions() async {
    final locationStatus = await Permission.location.request();
    final activityStatus = await Permission.activityRecognition.request();
    
    return {
      'location': locationStatus.isGranted,
      'activity': activityStatus.isGranted,
    };
  }

  // Start tracking
  Future<void> startTracking({String? tripId, int dayNumber = 1}) async {
    if (isTracking) return;

    // Check permissions
    final permissions = await checkPermissions();
    if (!permissions['location']! || !permissions['activity']!) {
      throw Exception('Required permissions not granted');
    }

    _sessionStartTime = DateTime.now();
    _routePoints.clear();
    _sessionSteps = 0;

    // Create new session
    _currentSession = FitnessSession(
      id: const Uuid().v4(),
      startTime: _sessionStartTime!,
      fitnessData: FitnessData(
        steps: 0,
        distance: 0,
        calories: 0,
        activeTime: Duration.zero,
        timestamp: DateTime.now(),
        tripId: tripId,
      ),
      route: [],
      isActive: true,
      tripId: tripId,
      dayNumber: dayNumber,
    );

    // Start step counting
    _stepCountSubscription = Pedometer.stepCountStream.listen(
      _onStepCount,
      onError: _onStepCountError,
    );

    // Start location tracking
    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update every 10 meters
      ),
    ).listen(
      _onLocationUpdate,
      onError: _onLocationError,
    );

    _sessionController.add(_currentSession!);
  }

  // Pause tracking
  void pauseTracking() {
    if (!isTracking) return;
    
    _stepCountSubscription?.pause();
    _positionSubscription?.pause();
    
    _currentSession = _currentSession?.copyWith(isActive: false);
    if (_currentSession != null) {
      _sessionController.add(_currentSession!);
    }
  }

  // Resume tracking
  void resumeTracking() {
    if (_currentSession == null) return;
    
    _stepCountSubscription?.resume();
    _positionSubscription?.resume();
    
    _currentSession = _currentSession?.copyWith(isActive: true);
    if (_currentSession != null) {
      _sessionController.add(_currentSession!);
    }
  }

  // Stop tracking
  Future<FitnessSession?> stopTracking() async {
    if (_currentSession == null) return null;

    await _stepCountSubscription?.cancel();
    await _positionSubscription?.cancel();

    final endTime = DateTime.now();
    final activeTime = endTime.difference(_currentSession!.startTime);

    _currentSession = _currentSession?.copyWith(
      endTime: endTime,
      isActive: false,
      fitnessData: _currentSession!.fitnessData.copyWith(
        activeTime: activeTime,
      ),
      route: _routePoints,
    );

    // Save session
    if (_currentSession != null) {
      await _saveSession(_currentSession!);
      _sessionController.add(_currentSession!);
    }

    final completedSession = _currentSession;
    _currentSession = null;
    _routePoints.clear();
    _sessionSteps = 0;
    _initialStepCount = 0;

    return completedSession;
  }

  // Step count handler
  void _onStepCount(StepCount event) {
    if (_initialStepCount == 0) {
      _initialStepCount = event.steps;
    }

    _sessionSteps = event.steps - _initialStepCount;
    _updateFitnessData();
  }

  void _onStepCountError(error) {
    print('Step count error: $error');
  }

  // Location update handler
  void _onLocationUpdate(Position position) {
    final routePoint = RoutePoint(
      latitude: position.latitude,
      longitude: position.longitude,
      altitude: position.altitude,
      timestamp: DateTime.now(),
    );

    _routePoints.add(routePoint);
    _locationController.add(position);
    _updateFitnessData();
  }

  void _onLocationError(error) {
    print('Location error: $error');
  }

  // Update fitness data
  void _updateFitnessData() {
    if (_currentSession == null) return;

    final distance = _calculateTotalDistance();
    final calories = _calculateCalories(_sessionSteps, distance);
    final activeTime = DateTime.now().difference(_sessionStartTime!);

    final updatedFitnessData = FitnessData(
      steps: _sessionSteps,
      distance: distance,
      calories: calories,
      activeTime: activeTime,
      timestamp: DateTime.now(),
      tripId: _currentSession!.tripId,
    );

    _currentSession = _currentSession?.copyWith(
      fitnessData: updatedFitnessData,
      route: List.from(_routePoints),
    );

    _fitnessDataController.add(updatedFitnessData);
    if (_currentSession != null) {
      _sessionController.add(_currentSession!);
    }
  }

  // Calculate total distance from route points
  double _calculateTotalDistance() {
    if (_routePoints.length < 2) return 0;

    double totalDistance = 0;
    for (int i = 1; i < _routePoints.length; i++) {
      totalDistance += Geolocator.distanceBetween(
        _routePoints[i - 1].latitude,
        _routePoints[i - 1].longitude,
        _routePoints[i].latitude,
        _routePoints[i].longitude,
      );
    }

    return totalDistance / 1000; // Convert to kilometers
  }

  // Calculate calories (simple formula)
  int _calculateCalories(int steps, double distanceKm) {
    // Average: 0.04 calories per step + distance-based calculation
    final stepCalories = steps * 0.04;
    final distanceCalories = distanceKm * 60; // ~60 calories per km
    return (stepCalories + distanceCalories).round();
  }

  // Get current location
  Future<Position?> getCurrentLocation() async {
    try {
      final hasPermission = await requestLocationPermission();
      if (!hasPermission) return null;

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      print('Error getting location: $e');
      return null;
    }
  }

  // Save session to local storage
  Future<void> _saveSession(FitnessSession session) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final sessions = await getSavedSessions();
      sessions.add(session);
      
      final sessionsJson = sessions.map((s) => s.toJson()).toList();
      await prefs.setString('fitness_sessions', jsonEncode(sessionsJson));
    } catch (e) {
      print('Error saving session: $e');
    }
  }

  // Get saved sessions
  Future<List<FitnessSession>> getSavedSessions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final sessionsString = prefs.getString('fitness_sessions');
      
      if (sessionsString == null) return [];
      
      final sessionsList = jsonDecode(sessionsString) as List;
      return sessionsList
          .map((json) => FitnessSession.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error loading sessions: $e');
      return [];
    }
  }

  // Get sessions for a specific trip
  Future<List<FitnessSession>> getSessionsForTrip(String tripId) async {
    final sessions = await getSavedSessions();
    return sessions.where((s) => s.tripId == tripId).toList();
  }

  // Get trip summary
  Future<Map<String, dynamic>> getTripSummary(String tripId) async {
    final sessions = await getSessionsForTrip(tripId);
    
    if (sessions.isEmpty) {
      return {
        'totalSteps': 0,
        'totalDistance': 0.0,
        'totalCalories': 0,
        'totalActiveTime': Duration.zero,
        'averageDailySteps': 0,
        'mostActiveDay': null,
      };
    }

    final totalSteps = sessions.fold<int>(0, (sum, s) => sum + s.fitnessData.steps);
    final totalDistance = sessions.fold<double>(0, (sum, s) => sum + s.fitnessData.distance);
    final totalCalories = sessions.fold<int>(0, (sum, s) => sum + s.fitnessData.calories);
    final totalActiveTime = sessions.fold<Duration>(
      Duration.zero,
      (sum, s) => sum + s.fitnessData.activeTime,
    );

    final averageDailySteps = (totalSteps / sessions.length).round();
    
    final mostActiveSession = sessions.reduce(
      (a, b) => a.fitnessData.steps > b.fitnessData.steps ? a : b,
    );

    return {
      'totalSteps': totalSteps,
      'totalDistance': totalDistance,
      'totalCalories': totalCalories,
      'totalActiveTime': totalActiveTime,
      'averageDailySteps': averageDailySteps,
      'mostActiveDay': mostActiveSession.dayNumber,
      'sessions': sessions,
    };
  }

  // Clear all data
  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('fitness_sessions');
  }

  // Dispose
  void dispose() {
    _stepCountSubscription?.cancel();
    _positionSubscription?.cancel();
    _fitnessDataController.close();
    _locationController.close();
    _sessionController.close();
  }
}
