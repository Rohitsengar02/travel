
import 'package:uuid/uuid.dart';

class UserProfile {
  final String id;
  final String name;
  final String bio;
  final String location;
  final String avatarUrl;
  final int tripsCompleted;
  final int plansCreated;
  final int communityPosts;
  final double totalDistanceKm;
  final int totalSteps;
  final int caloriesBurned;
  final List<String> fitnessBadges;

  UserProfile({
    String? id,
    required this.name,
    required this.bio,
    required this.location,
    required this.avatarUrl,
    this.tripsCompleted = 0,
    this.plansCreated = 0,
    this.communityPosts = 0,
    this.totalDistanceKm = 0.0,
    this.totalSteps = 0,
    this.caloriesBurned = 0,
    this.fitnessBadges = const [],
  }) : id = id ?? const Uuid().v4();
}

class Trip {
  final String id;
  final String destination;
  final String imageUrl;
  final DateTime startDate;
  final DateTime? endDate;
  final TripStatus status;
  final int durationDays;

  Trip({
    String? id,
    required this.destination,
    required this.imageUrl,
    required this.startDate,
    this.endDate,
    required this.status,
    required this.durationDays,
  }) : id = id ?? const Uuid().v4();
}

enum TripStatus { active, upcoming, completed }

class AIPlan {
  final String id;
  final String destination;
  final DateTime createdAt;
  final PlanStatus status;

  AIPlan({
    String? id,
    required this.destination,
    required this.createdAt,
    required this.status,
  }) : id = id ?? const Uuid().v4();
}

enum PlanStatus { used, saved, shared }

// Mock Data
final UserProfile mockUserProfile = UserProfile(
  name: "Rahul Sharma",
  bio: "Adventure Seeker | Food Lover",
  location: "Mumbai, India",
  avatarUrl: "https://i.pravatar.cc/300?u=rahul",
  tripsCompleted: 12,
  plansCreated: 18,
  communityPosts: 45,
  totalDistanceKm: 980.0,
  totalSteps: 1250000,
  caloriesBurned: 45000,
  fitnessBadges: ["Mountain Climber", "Beach Explorer", "City Walker"],
);

final List<Trip> mockTrips = [
  Trip(
    destination: "Manali Adventure",
    imageUrl: "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400",
    startDate: DateTime.now().subtract(const Duration(days: 2)),
    status: TripStatus.active,
    durationDays: 7,
  ),
  Trip(
    destination: "Goa Beach Retreat",
    imageUrl: "https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400",
    startDate: DateTime.now().add(const Duration(days: 5)),
    status: TripStatus.upcoming,
    durationDays: 5,
  ),
  Trip(
    destination: "Jaipur Heritage Tour",
    imageUrl: "https://images.unsplash.com/photo-1524492412937-b28074a5d7da?w=400",
    startDate: DateTime.now().subtract(const Duration(days: 60)),
    endDate: DateTime.now().subtract(const Duration(days: 55)),
    status: TripStatus.completed,
    durationDays: 5,
  ),
];

final List<AIPlan> mockAIPlans = [
  AIPlan(
    destination: "Paris Adventure",
    createdAt: DateTime.now().subtract(const Duration(days: 10)),
    status: PlanStatus.used,
  ),
  AIPlan(
    destination: "Bali Getaway",
    createdAt: DateTime.now().subtract(const Duration(days: 20)),
    status: PlanStatus.saved,
  ),
  AIPlan(
    destination: "Tokyo Exploration",
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
    status: PlanStatus.shared,
  ),
];
