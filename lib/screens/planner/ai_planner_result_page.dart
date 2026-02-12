
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'hotel_detail_page.dart';
import 'place_detail_page.dart';
import 'food_detail_page.dart';
import 'day_detail_page.dart';

class AIPlannerResultPage extends StatefulWidget {
  final Map<String, dynamic> planData;

  const AIPlannerResultPage({
    super.key,
    required this.planData,
  });

  @override
  State<AIPlannerResultPage> createState() => _AIPlannerResultPageState();
}

class _AIPlannerResultPageState extends State<AIPlannerResultPage> {
  int _expandedDay = -1;
  late Map<String, dynamic> _data;

  @override
  void initState() {
    super.initState();
    _data = widget.planData;
  }

  // Mock data - In production, this comes from Gemini API + Web Crawling
  final List<String> _heroImages = [
    'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?w=800',
    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
    'https://images.unsplash.com/photo-1544735716-392fe2489ffa?w=800',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 🟢 1. DESTINATION HERO SECTION
          SliverToBoxAdapter(
            child: _buildHeroSection(theme),
          ),

          // 🟢 2. DAY-WISE VISITING PLAN
          SliverToBoxAdapter(
            child: _buildSectionHeader('📅 Day-wise Itinerary', 'Tap to see details'),
          ),
          SliverToBoxAdapter(
            child: _buildDayWisePlan(),
          ),

          // 🟢 3. HOTELS & STAY
          SliverToBoxAdapter(
            child: _buildSectionHeader('🏨 Recommended Hotels', 'AI-picked for your budget'),
          ),
          SliverToBoxAdapter(
            child: _buildHotelsSection(),
          ),

          // 🟢 4. FAMOUS PLACES
          SliverToBoxAdapter(
            child: _buildSectionHeader('📍 Places to Visit', 'Web-scraped & AI-ranked'),
          ),
          SliverToBoxAdapter(
            child: _buildPlacesSection(),
          ),

          // 🟢 5. FOOD & RESTAURANTS
          SliverToBoxAdapter(
            child: _buildSectionHeader('🍜 Famous Food & Restaurants', 'Local favorites'),
          ),
          SliverToBoxAdapter(
            child: _buildFoodSection(),
          ),

          // 🟢 6. OTHER ACTIVITIES
          SliverToBoxAdapter(
            child: _buildSectionHeader('🎯 Activities & Experiences', 'Things to do'),
          ),
          SliverToBoxAdapter(
            child: _buildActivitiesSection(),
          ),

          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.purple,
        icon: const Icon(Icons.save, color: Colors.white),
        label: const Text('Save Trip', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  // 🟢 1. HERO SECTION
  Widget _buildHeroSection(ThemeData theme) {
    return Stack(
      children: [
        // Image Carousel
        SizedBox(
          height: 350,
          child: PageView.builder(
            itemCount: _heroImages.length,
            itemBuilder: (context, index) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: _heroImages[index],
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black.withOpacity(0.7), Colors.transparent, Colors.black.withOpacity(0.5)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),

        // Back Button & Actions
        Positioned(
          top: MediaQuery.of(context).padding.top + 10,
          left: 16,
          right: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: Colors.black38,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.black38,
                    child: IconButton(
                      icon: const Icon(Icons.share, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: Colors.black38,
                    child: IconButton(
                      icon: const Icon(Icons.bookmark_border, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Destination Info
        Positioned(
          bottom: 20,
          left: 20,
          right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // AI Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome, color: Colors.white, size: 14),
                    SizedBox(width: 4),
                    Text('AI Generated • Gemini 2.5', style: TextStyle(color: Colors.white, fontSize: 11)),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              
              // Destination Name
              Text(
                _data['summary']['destination'] ?? 'Unknown',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              
              // AI Overview
              Text(
                _data['insights']['overview'] ?? 'A beautiful destination curated by AI.',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 16),
              
              // Info Chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildInfoChip('🌤️ ${_data['insights']['bestTime'] ?? 'Oct-Mar'}', Colors.blue),
                  _buildInfoChip('💰 ₹${_data['summary']['totalBudget'] ?? 0}', Colors.green),
                  _buildInfoChip('🏃 ${_data['fitness']['difficulty'] ?? 'Moderate'}', Colors.orange),
                  _buildInfoChip('📅 ${_data['summary']['duration'] ?? 0} Days', Colors.purple),
                ],
              ),
            ],
          ),
        ),

        // Image Indicators
        Positioned(
          bottom: 150,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_heroImages.length, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: index == 0 ? Colors.white : Colors.white38,
                  shape: BoxShape.circle,
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }

  // 🟢 2. DAY-WISE PLAN
  Widget _buildDayWisePlan() {
    final days = _data['days'] as List? ?? [];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: List.generate(days.length, (index) {
          final dayData = days[index];
          return _buildDayCard(index + 1, dayData);
        }),
      ),
    );
  }

  Widget _buildDayCard(int day, Map<String, dynamic> dayData) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DayDetailPage(
              day: day, 
              destination: _data['summary']['destination'],
              dayData: dayData, // Pass actual day data
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.purple.withOpacity(0.3)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'D$day',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dayData['title'] ?? 'Day $day', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(
                      '${dayData['activities']?.length ?? 0} places • ${dayData['walkingDistance'] ?? '0km'} • ${dayData['difficulty'] ?? 'Moderate'}', 
                      style: TextStyle(fontSize: 12, color: Colors.grey[600])
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHotelsSection() {
    final hotels = _data['hotels'] as List? ?? [];
    if (hotels.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: hotels.length,
        itemBuilder: (context, index) {
          final hotel = hotels[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HotelDetailPage(
                    hotelData: hotel,
                  ),
                ),
              );
            },
            child: Container(
              width: 200,
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(Theme.of(context).brightness == Brightness.dark ? 0.3 : 0.05), 
                    blurRadius: 10, 
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        child: CachedNetworkImage(
                          imageUrl: hotel['image'] ?? 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
                          height: 120,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.purple,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            hotel['tag'] ?? (hotel['whyRecommended'] ?? 'AI Pick'),
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(hotel['name'] ?? 'Unknown Hotel', style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(hotel['price'] ?? 'N/A', style: TextStyle(color: Colors.green[700], fontWeight: FontWeight.w600)),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 14),
                                Text(hotel['rating']?.toString() ?? 'N/A', style: const TextStyle(fontSize: 12)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlacesSection() {
    final places = _data['places'] as List? ?? [];
    if (places.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PlaceDetailPage(
                    placeData: place,
                  ),
                ),
              );
            },
            child: Container(
              width: 160,
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: CachedNetworkImageProvider(place['image'] ?? 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          place['name'] ?? 'Unknown',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          place['type'] ?? 'Place',
                          style: const TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFoodSection() {
    final foods = _data['restaurants'] as List? ?? [];
    if (foods.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FoodDetailPage(
                    foodData: food,
                  ),
                ),
              );
            },
            child: Container(
              width: 160,
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: CachedNetworkImageProvider(food['image'] ?? 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=400'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.restaurant, color: Colors.white, size: 14),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          food['name'] ?? 'Unknown',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          food['cuisine'] ?? 'Restaurant',
                          style: const TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // 🟢 6. ACTIVITIES SECTION
  Widget _buildActivitiesSection() {
    final activities = [
      {'name': 'Paragliding', 'icon': Icons.paragliding, 'color': Colors.blue},
      {'name': 'Trekking', 'icon': Icons.hiking, 'color': Colors.green},
      {'name': 'Camping', 'icon': Icons.nightlight_round, 'color': Colors.orange},
      {'name': 'Shopping', 'icon': Icons.shopping_bag, 'color': Colors.pink},
      {'name': 'Photography', 'icon': Icons.camera_alt, 'color': Colors.purple},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: activities.map((activity) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: (activity['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: (activity['color'] as Color).withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(activity['icon'] as IconData, color: activity['color'] as Color, size: 20),
                const SizedBox(width: 8),
                Text(
                  activity['name'] as String,
                  style: TextStyle(fontWeight: FontWeight.w500, color: activity['color'] as Color),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
