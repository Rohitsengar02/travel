class FitnessData {
  final int steps;
  final double distance; // in kilometers
  final int calories;
  final Duration activeTime;
  final DateTime timestamp;
  final String? tripId;

  FitnessData({
    required this.steps,
    required this.distance,
    required this.calories,
    required this.activeTime,
    required this.timestamp,
    this.tripId,
  });

  Map<String, dynamic> toJson() => {
        'steps': steps,
        'distance': distance,
        'calories': calories,
        'activeTime': activeTime.inSeconds,
        'timestamp': timestamp.toIso8601String(),
        'tripId': tripId,
      };

  factory FitnessData.fromJson(Map<String, dynamic> json) => FitnessData(
        steps: json['steps'] as int,
        distance: (json['distance'] as num).toDouble(),
        calories: json['calories'] as int,
        activeTime: Duration(seconds: json['activeTime'] as int),
        timestamp: DateTime.parse(json['timestamp'] as String),
        tripId: json['tripId'] as String?,
      );

  FitnessData copyWith({
    int? steps,
    double? distance,
    int? calories,
    Duration? activeTime,
    DateTime? timestamp,
    String? tripId,
  }) {
    return FitnessData(
      steps: steps ?? this.steps,
      distance: distance ?? this.distance,
      calories: calories ?? this.calories,
      activeTime: activeTime ?? this.activeTime,
      timestamp: timestamp ?? this.timestamp,
      tripId: tripId ?? this.tripId,
    );
  }
}

class RoutePoint {
  final double latitude;
  final double longitude;
  final double? altitude;
  final DateTime timestamp;

  RoutePoint({
    required this.latitude,
    required this.longitude,
    this.altitude,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
        'altitude': altitude,
        'timestamp': timestamp.toIso8601String(),
      };

  factory RoutePoint.fromJson(Map<String, dynamic> json) => RoutePoint(
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        altitude: json['altitude'] != null ? (json['altitude'] as num).toDouble() : null,
        timestamp: DateTime.parse(json['timestamp'] as String),
      );
}

class FitnessSession {
  final String id;
  final DateTime startTime;
  final DateTime? endTime;
  final FitnessData fitnessData;
  final List<RoutePoint> route;
  final bool isActive;
  final String? tripId;
  final int dayNumber;

  FitnessSession({
    required this.id,
    required this.startTime,
    this.endTime,
    required this.fitnessData,
    required this.route,
    required this.isActive,
    this.tripId,
    this.dayNumber = 1,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'startTime': startTime.toIso8601String(),
        'endTime': endTime?.toIso8601String(),
        'fitnessData': fitnessData.toJson(),
        'route': route.map((p) => p.toJson()).toList(),
        'isActive': isActive,
        'tripId': tripId,
        'dayNumber': dayNumber,
      };

  factory FitnessSession.fromJson(Map<String, dynamic> json) => FitnessSession(
        id: json['id'] as String,
        startTime: DateTime.parse(json['startTime'] as String),
        endTime: json['endTime'] != null ? DateTime.parse(json['endTime'] as String) : null,
        fitnessData: FitnessData.fromJson(json['fitnessData'] as Map<String, dynamic>),
        route: (json['route'] as List).map((p) => RoutePoint.fromJson(p as Map<String, dynamic>)).toList(),
        isActive: json['isActive'] as bool,
        tripId: json['tripId'] as String?,
        dayNumber: json['dayNumber'] as int? ?? 1,
      );

  FitnessSession copyWith({
    String? id,
    DateTime? startTime,
    DateTime? endTime,
    FitnessData? fitnessData,
    List<RoutePoint>? route,
    bool? isActive,
    String? tripId,
    int? dayNumber,
  }) {
    return FitnessSession(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      fitnessData: fitnessData ?? this.fitnessData,
      route: route ?? this.route,
      isActive: isActive ?? this.isActive,
      tripId: tripId ?? this.tripId,
      dayNumber: dayNumber ?? this.dayNumber,
    );
  }

  DifficultyLevel get difficultyLevel {
    if (fitnessData.distance < 3) return DifficultyLevel.light;
    if (fitnessData.distance < 8) return DifficultyLevel.moderate;
    return DifficultyLevel.heavy;
  }
}

enum DifficultyLevel {
  light,
  moderate,
  heavy;

  String get label {
    switch (this) {
      case DifficultyLevel.light:
        return 'Light';
      case DifficultyLevel.moderate:
        return 'Moderate';
      case DifficultyLevel.heavy:
        return 'Heavy';
    }
  }

  String get emoji {
    switch (this) {
      case DifficultyLevel.light:
        return '🟢';
      case DifficultyLevel.moderate:
        return '🟡';
      case DifficultyLevel.heavy:
        return '🔴';
    }
  }
}

class FitnessBadge {
  final String id;
  final String name;
  final String description;
  final String icon;
  final DateTime earnedDate;

  FitnessBadge({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.earnedDate,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'icon': icon,
        'earnedDate': earnedDate.toIso8601String(),
      };

  factory FitnessBadge.fromJson(Map<String, dynamic> json) => FitnessBadge(
        id: json['id'] as String,
        name: json['name'] as String,
        description: json['description'] as String,
        icon: json['icon'] as String,
        earnedDate: DateTime.parse(json['earnedDate'] as String),
      );
}
