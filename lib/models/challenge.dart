
import 'package:uuid/uuid.dart';

enum ChallengeType { fitness, travel, social }

class Challenge {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final int participants;
  final String duration;
  final String difficulty;
  final List<String> tags;
  final bool isActive;
  final double progress; // 0.0 to 1.0
  final String rewardBadge;
  final ChallengeType type;
  final List<String> rules;

  Challenge({
    String? id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.participants,
    required this.duration,
    required this.difficulty,
    required this.tags,
    this.isActive = true,
    this.progress = 0.0,
    required this.rewardBadge,
    required this.type,
    this.rules = const [],
  }) : id = id ?? const Uuid().v4();
}

final List<Challenge> mockChallenges = [
  Challenge(
    title: "Walk 15 Km in Mussoorie",
    description: "Walk 15 km in and around Mussoorie and earn the 'Hill Explorer' badge.",
    imageUrl: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=800",
    participants: 1245,
    duration: "3 days left",
    difficulty: "Medium",
    tags: ["Fitness", "Mussoorie"],
    progress: 0.65,
    rewardBadge: "Hill Explorer",
    type: ChallengeType.fitness,
    rules: ["Distance must be tracked via GPS", "Must be completed within Mussoorie limits"],
  ),
  Challenge(
    title: "Share 5 Travel Photos",
    description: "Upload 5 beautiful photos from your recent trips to the community feed.",
    imageUrl: "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800",
    participants: 856,
    duration: "5 days left",
    difficulty: "Easy",
    tags: ["Social", "Photography"],
    progress: 0.40,
    rewardBadge: "Visual Storyteller",
    type: ChallengeType.social,
    rules: ["Photos must be original", "Caption must include #VisitChallenge"],
  ),
  Challenge(
    title: "Visit 3 Bangkok Temples",
    description: "Check in at Wat Phra Kaew, Wat Arun, and Wat Pho.",
    imageUrl: "https://images.unsplash.com/photo-1504214208698-ea1919a2f9e0?w=800",
    participants: 231,
    duration: "3 days left",
    difficulty: "Hard",
    tags: ["Travel", "Bangkok"],
    progress: 0.10,
    rewardBadge: "Temple Runner",
    type: ChallengeType.travel,
    rules: ["Must check in at each location", "Proof of visit via photos required"],
  ),
];
