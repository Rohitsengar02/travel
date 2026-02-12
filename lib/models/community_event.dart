
import 'package:uuid/uuid.dart';

enum EventType { walk, trek, meetup, foodCrawl }

class CommunityEvent {
  final String id;
  final String name;
  final String location;
  final DateTime dateTime;
  final String organizerName;
  final String organizerAvatar;
  final int participantCount;
  final int maxParticipants;
  final EventType type;
  final String description;
  final String bannerImage;
  final double latitude;
  final double longitude;

  CommunityEvent({
    String? id,
    required this.name,
    required this.location,
    required this.dateTime,
    required this.organizerName,
    required this.organizerAvatar,
    required this.participantCount,
    required this.maxParticipants,
    required this.type,
    required this.description,
    required this.bannerImage,
    required this.latitude,
    required this.longitude,
  }) : id = id ?? const Uuid().v4();
}

final List<CommunityEvent> mockEvents = [
  CommunityEvent(
    name: "Explore Shimla's Food Scene",
    location: "Mall Road, Shimla",
    dateTime: DateTime.now().add(const Duration(days: 2, hours: 5)),
    organizerName: "Aaron",
    organizerAvatar: "https://i.pravatar.cc/150?u=aaron",
    participantCount: 12,
    maxParticipants: 20,
    type: EventType.foodCrawl,
    description: "A walk through the historic Mall Road tasting the best SIDDU and local pastries.",
    bannerImage: "https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800",
    latitude: 31.1048,
    longitude: 77.1734,
  ),
  CommunityEvent(
    name: "Sunset Trek to Triund",
    location: "Dharamshala, HP",
    dateTime: DateTime.now().add(const Duration(days: 5, hours: 3)),
    organizerName: "Preeti",
    organizerAvatar: "https://i.pravatar.cc/150?u=preeti",
    participantCount: 8,
    maxParticipants: 15,
    type: EventType.trek,
    description: "An overnight trek to Triund top for the most beautiful sunrise in the Dhauladhars.",
    bannerImage: "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800",
    latitude: 32.2276,
    longitude: 76.3239,
  ),
  CommunityEvent(
    name: "Solo Travelers Meetup",
    location: "Cafe Mocha, Manali",
    dateTime: DateTime.now().add(const Duration(days: 1)),
    organizerName: "Aisha",
    organizerAvatar: "https://i.pravatar.cc/150?u=aisha",
    participantCount: 25,
    maxParticipants: 40,
    type: EventType.meetup,
    description: "Connect with other solo travelers in Manali over coffee and travel stories.",
    bannerImage: "https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800",
    latitude: 32.2432,
    longitude: 77.1892,
  ),
];
