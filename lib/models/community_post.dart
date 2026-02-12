
import 'package:uuid/uuid.dart';

class CommunityPost {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final String destination;
  final String description;
  final List<String> imageUrls;
  final double budget;
  final String duration;
  final List<String> tags;
  final int likes;
  final int comments;
  final bool isLiked;
  final bool isSaved;
  final double rating; // Added for trip review
  final String? bestTime; // Added for trip tip
  final DateTime timestamp;

  CommunityPost({
    String? id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.destination,
    required this.description,
    required this.imageUrls,
    required this.budget,
    required this.duration,
    required this.tags,
    this.likes = 0,
    this.comments = 0,
    this.isLiked = false,
    this.isSaved = false,
    this.rating = 5.0,
    this.bestTime,
    DateTime? timestamp,
  }) : id = id ?? const Uuid().v4(),
       timestamp = timestamp ?? DateTime.now();

  CommunityPost copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userAvatar,
    String? destination,
    String? description,
    List<String>? imageUrls,
    double? budget,
    String? duration,
    List<String>? tags,
    int? likes,
    int? comments,
    bool? isLiked,
    bool? isSaved,
    double? rating,
    String? bestTime,
    DateTime? timestamp,
  }) {
    return CommunityPost(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      destination: destination ?? this.destination,
      description: description ?? this.description,
      imageUrls: imageUrls ?? this.imageUrls,
      budget: budget ?? this.budget,
      duration: duration ?? this.duration,
      tags: tags ?? this.tags,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
      rating: rating ?? this.rating,
      bestTime: bestTime ?? this.bestTime,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

class Comment {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final String text;
  final DateTime timestamp;
  final int likes;

  Comment({
    String? id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.text,
    this.likes = 0,
    DateTime? timestamp,
  }) : id = id ?? const Uuid().v4(),
       timestamp = timestamp ?? DateTime.now();
}
