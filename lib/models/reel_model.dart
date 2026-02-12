class ReelModel {
  final String id;
  final String videoUrl;
  final String thumbnailUrl;
  final String username;
  final String userProfileUrl;
  final String description;
  final String location;
  final String audioTitle;
  final int likes;
  final int comments;
  final bool isSponsored;

  const ReelModel({
    required this.id,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.username,
    required this.userProfileUrl,
    required this.description,
    required this.location,
    required this.audioTitle,
    required this.likes,
    required this.comments,
    this.isSponsored = false,
  });

  // Dummy Data
  static List<ReelModel> dummyReels = [
    const ReelModel(
      id: '1',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4', 
      thumbnailUrl: 'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?q=80&w=1000&auto=format&fit=crop', // Switzerland
      username: 'travel_with_sarah',
      userProfileUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=200&auto=format&fit=crop',
      description: 'Morning views in Switzerland are just different! 🏔️✨ #switzerland #travel #nature',
      location: 'Interlaken, Switzerland',
      audioTitle: 'Original Audio - travel_with_sarah',
      likes: 12400,
      comments: 342,
    ),
    const ReelModel(
      id: '2',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
      thumbnailUrl: 'https://images.unsplash.com/photo-1533929736458-ca588d08c8be?q=80&w=1000&auto=format&fit=crop', // London
      username: 'urban_explorer',
      userProfileUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=200&auto=format&fit=crop',
      description: 'Hidden gems in London nobody knows about 🇬🇧🕵️‍♂️ #london #uk #hiddenplaces',
      location: 'London, UK',
      audioTitle: 'City Sounds - LoFi Beats',
      likes: 8530,
      comments: 120,
    ),
    const ReelModel(
      id: '3',
      videoUrl: 'https://assets.mixkit.co/videos/preview/mixkit-waves-in-the-water-1164-large.mp4',
      thumbnailUrl: 'https://images.unsplash.com/photo-1540206395-688085723adb?q=80&w=1000&auto=format&fit=crop', // Japan
      username: 'japan_diaries',
      userProfileUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=200&auto=format&fit=crop',
      description: 'Cherry blossom season is officially here! 🌸🇯🇵 #japan #sakura #tokyo',
      location: 'Tokyo, Japan',
      audioTitle: 'Sakura Season - Traditional',
      likes: 45000,
      comments: 1200,
      isSponsored: true,
    ),
    const ReelModel(
      id: '4',
      videoUrl: 'https://assets.mixkit.co/videos/preview/mixkit-forest-stream-in-the-sunlight-529-large.mp4',
      thumbnailUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1000&auto=format&fit=crop', // Beach
      username: 'beach_vibes_only',
      userProfileUrl: 'https://images.unsplash.com/photo-1527980965255-d3b416303d12?q=80&w=200&auto=format&fit=crop',
      description: 'Waiting for the sunset usually pays off 🌅🌊 #beach #sunset #maldives',
      location: 'Maldives',
      audioTitle: 'Ocean Waves ASMR',
      likes: 2100,
      comments: 54,
    ),
  ];
}
