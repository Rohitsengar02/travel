
import 'package:uuid/uuid.dart';

enum GroupPrivacy { public, requestOnly }

class CommunityGroup {
  final String id;
  final String name;
  final String destination;
  final String description;
  final String bannerImage;
  final List<String> dates;
  final int currentMembers;
  final int maxMembers;
  final List<String> interests;
  final String fitnessLevel;
  final GroupPrivacy privacy;
  final String creatorId;
  final List<String> memberAvatars;

  CommunityGroup({
    String? id,
    required this.name,
    required this.destination,
    required this.description,
    required this.bannerImage,
    required this.dates,
    required this.currentMembers,
    required this.maxMembers,
    required this.interests,
    required this.fitnessLevel,
    this.privacy = GroupPrivacy.public,
    required this.creatorId,
    this.memberAvatars = const [],
  }) : id = id ?? const Uuid().v4();
}

final List<CommunityGroup> mockGroups = [
  CommunityGroup(
    name: "Mussoorie Adventure Crew",
    destination: "Mussoorie, UK",
    description: "Looking for adventure seekers to join our weekend trek to Lal Tibba and local exploration.",
    bannerImage: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=800",
    dates: ["April 20", "April 22"],
    currentMembers: 8,
    maxMembers: 15,
    interests: ["Hiking", "Nature", "Fitness"],
    fitnessLevel: "Moderate",
    creatorId: "u1",
    memberAvatars: ["https://i.pravatar.cc/150?u=1", "https://i.pravatar.cc/150?u=2", "https://i.pravatar.cc/150?u=3"],
  ),
  CommunityGroup(
    name: "Himachal Budget Backpackers",
    destination: "Kasol, HP",
    description: "Exploring the serenity of Parvati Valley on a pocket-friendly budget. Join us for cafe hopping and forest walks.",
    bannerImage: "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800",
    dates: ["May 10", "May 17"],
    currentMembers: 5,
    maxMembers: 10,
    interests: ["Trekking", "Nature", "Budget"],
    fitnessLevel: "Easy",
    creatorId: "u2",
    memberAvatars: ["https://i.pravatar.cc/150?u=4", "https://i.pravatar.cc/150?u=5"],
  ),
  CommunityGroup(
    name: "Goa Beach Volley Squad",
    destination: "North Goa",
    description: "Professional and amateur volleyball players unite! Daily games at Anjuna beach followed by sundowners.",
    bannerImage: "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800",
    dates: ["June 01", "June 30"],
    currentMembers: 12,
    maxMembers: 20,
    interests: ["Sports", "Social", "Beach"],
    fitnessLevel: "High",
    privacy: GroupPrivacy.requestOnly,
    creatorId: "u3",
    memberAvatars: ["https://i.pravatar.cc/150?u=6", "https://i.pravatar.cc/150?u=7", "https://i.pravatar.cc/150?u=8", "https://i.pravatar.cc/150?u=9"],
  ),
];
