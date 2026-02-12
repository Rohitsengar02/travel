
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:ui';
import 'package:shimmer/shimmer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:glass_kit/glass_kit.dart';
import '../details/destination_details_page.dart';
import '../community/community_screen.dart';
import '../ai_plan_screen.dart';
import '../manual_plan_screen.dart';
import '../planner/ai_planner_input_page.dart';
import '../../theme/travel_planner_theme.dart';
import '../../theme/app_theme.dart'; // For AppTheme
import '../../main.dart'; // For themeModeNotifier
import '../bookings/booking_search_screen.dart';
import '../fitness/fitness_dashboard_screen.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  bool _isLoading = true;
  int _currentCarouselPage = 0;
  late PageController _pageController;
  Timer? _carouselTimer;

  final List<Map<String, String>> _carouselItems = [
    {
      "image": "https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?auto=format&fit=crop&w=800&q=80",
      "title": "Explore the World",
      "subtitle": "Discover new places with AI"
    },
    {
      "image": "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800&q=80",
      "title": "Paris Awaits",
      "subtitle": "Plan your dream vacation"
    },
    {
      "image": "https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=800&q=80",
      "title": "Bali Bliss",
      "subtitle": "Tropical paradise found"
    },
  ];

  final TextEditingController _searchController = TextEditingController();
  
  final List<Map<String, String>> _allDestinations = [
    {"name": "Kyoto, Japan", "desc": "Ancient temples & nature", "img": "https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=800&q=80"},
    {"name": "Santorini, Greece", "desc": "White domes & blue sea", "img": "https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?auto=format&fit=crop&w=800&q=80"},
    {"name": "Bali, Indonesia", "desc": "Tropical paradise", "img": "https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=800&q=80"},
  ];

  final List<Map<String, String>> _allTrending = [
    {"name": "Paris, France", "desc": "City of Love", "img": "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800&q=80"},
    {"name": "Rome, Italy", "desc": "Eternal City", "img": "https://images.unsplash.com/photo-1504198458649-3128b932f49e?auto=format&fit=crop&w=800&q=80"},
    {"name": "Swiss Alps", "desc": "Mountain Skiing", "img": "https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?auto=format&fit=crop&w=800&q=80"},
    {"name": "New York, USA", "desc": "The Big Apple", "img": "https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?auto=format&fit=crop&w=800&q=80"},
  ];

  late List<Map<String, String>> _filteredDestinations;
  late List<Map<String, String>> _filteredTrending;

  @override
  void initState() {
    super.initState();
    super.initState();
    _filteredDestinations = _allDestinations;
    _filteredTrending = _allTrending;
    _pageController = PageController();
    
    // Auto-scroll carousel
    _carouselTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentCarouselPage < _carouselItems.length - 1) {
        _currentCarouselPage++;
      } else {
        _currentCarouselPage = 0;
      }
      
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentCarouselPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutCubic,
        );
      }
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    _carouselTimer?.cancel();
    _pageController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredDestinations = _allDestinations;
        _filteredTrending = _allTrending;
      } else {
        _filteredDestinations = _allDestinations
            .where((item) => item['name']!.toLowerCase().contains(query.toLowerCase()))
            .toList();
        _filteredTrending = _allTrending
            .where((item) => item['name']!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
        SliverPadding(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 20,
            bottom: 100, // Space for navbar
            left: 20,
            right: 20,
          ),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _buildHeader(),
              const SizedBox(height: 24),
              _buildSearchBar(),
              const SizedBox(height: 24),
              _buildHeroCarousel(),
              const SizedBox(height: 24),
              _buildCategoryGrid(),
              const SizedBox(height: 24),
              _buildQuickAIPlanCard(),
              const SizedBox(height: 32),
              _buildSectionTitle("✨ AI Recommendations", "Based on your style"),
              const SizedBox(height: 16),
              _buildHorizontalList(
                height: 280, 
                itemCount: _filteredDestinations.length, 
                itemBuilder: (context, index) {
                  return _buildRecommendationCard(index);
                }
              ),
              const SizedBox(height: 32),
              _buildSectionTitle("🔥 Trending Trips", "Popular this week"),
              const SizedBox(height: 16),
              _buildHorizontalList(
                height: 200, 
                itemCount: _filteredTrending.length, 
                itemBuilder: (context, index) {
                  return _buildTrendCard(index);
                }
              ),
              const SizedBox(height: 32),
              _buildFitnessSnapshot(),
              const SizedBox(height: 32),
              _buildSectionTitle("👥 From the Community", "Real stories"),
              const SizedBox(height: 16),
              _buildHorizontalList(height: 160, itemCount: 5, itemBuilder: (context, index) {
                return _buildCommunityCard(index);
              }),
              const SizedBox(height: 32),
              _buildAITipCard(),
               const SizedBox(height: 32),
              _buildSectionTitle("🔖 Your Trips", "Saved & Upcoming"),
               const SizedBox(height: 16),
               _buildTripCard(),
            ]),
          ),
        ),
      ],
    ),);
  }

  // --- WIDGET BUILDERS (Copied from original) ---

  Widget _buildHeader() {
    if (_isLoading) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildSkeleton(width: 150, height: 24),
          _buildSkeleton(width: 40, height: 40, borderRadius: 20),
        ],
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Planora",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Outfit',
                    letterSpacing: -0.5,
                  ),
            ),
          ],
        ),
        Row(
          children: [
            // Theme Toggle Button
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    // Import the theme notifier from main.dart
                    final currentMode = themeModeNotifier.value;
                    themeModeNotifier.value = currentMode == ThemeMode.dark 
                        ? ThemeMode.light 
                        : ThemeMode.dark;
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Icon(
                      themeModeNotifier.value == ThemeMode.dark 
                          ? Icons.light_mode_rounded 
                          : Icons.dark_mode_rounded,
                      color: TravelPlannerStyles.primaryCyan,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Stack(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: const NetworkImage("https://i.pravatar.cc/150?img=12"), 
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: TravelPlannerStyles.bgDark, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 56,
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Theme.of(context).iconTheme.color?.withOpacity(0.4)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
              decoration: InputDecoration(
                hintText: "Try: 3 days Mussoorie < ₹10k",
                border: InputBorder.none,
                filled: false,
                hintStyle: TextStyle(
                  color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.4),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: TravelPlannerStyles.primaryCyan.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.auto_awesome, color: TravelPlannerStyles.primaryCyan, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCarousel() {
    if (_isLoading) return _buildSkeleton(width: double.infinity, height: 200);

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentCarouselPage = index;
              });
            },
            itemCount: _carouselItems.length,
            itemBuilder: (context, index) {
              final item = _carouselItems[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: NetworkImage(item["image"]!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["title"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        item["subtitle"]!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_carouselItems.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentCarouselPage == index ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentCarouselPage == index 
                    ? TravelPlannerStyles.primaryCyan 
                    : Theme.of(context).dividerColor.withOpacity(0.3),
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildCategoryGrid() {
    if (_isLoading) return _buildSkeleton(width: double.infinity, height: 160);

    final List<Map<String, dynamic>> categories = [
      {"icon": Icons.flight_takeoff, "label": "Flights", "color": const Color(0xFF4F46E5)},
      {"icon": Icons.hotel_rounded, "label": "Hotels", "color": const Color(0xFFE11D48)},
      {"icon": Icons.train_rounded, "label": "Trains", "color": const Color(0xFF0D9488)},
      {"icon": Icons.directions_bus_rounded, "label": "Buses", "color": const Color(0xFFD97706)},
      {"icon": Icons.local_taxi_rounded, "label": "Cabs", "color": const Color(0xFFF59E0B)},
      {"icon": Icons.description_rounded, "label": "Visa", "color": const Color(0xFF7C3AED)},
      {"icon": Icons.health_and_safety_rounded, "label": "Insurance", "color": const Color(0xFF059669)},
      {"icon": Icons.widgets_rounded, "label": "More", "color": const Color(0xFF6366F1)},
    ];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: categories.sublist(0, 4).map((item) => _buildCategoryButton(item)).toList(),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: categories.sublist(4, 8).map((item) => _buildCategoryButton(item)).toList(),
        ),
      ],
    );
  }

  Widget _buildCategoryButton(Map<String, dynamic> item) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.08) : Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                BookingType type;
                String label = item['label'];
                
                switch (label) {
                  case 'Flights': type = BookingType.flight; break;
                  case 'Hotels': type = BookingType.hotel; break;
                  case 'Trains': type = BookingType.train; break;
                  case 'Buses': type = BookingType.bus; break;
                  case 'Cabs': type = BookingType.cab; break;
                  case 'Visa': type = BookingType.visa; break;
                  case 'Insurance': type = BookingType.insurance; break;
                  default: type = BookingType.flight; 
                }

                if (label == 'More') {
                   // Show modal or future implementation
                   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("More services coming soon!")));
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingSearchScreen(bookingType: type, title: label),
                    ),
                  );
                }
              },
              child: Center(
                child: Icon(
                  item['icon'],
                  color: item['color'],
                  size: 28,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          item['label'],
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAIPlanCard() {
    if (_isLoading) return _buildSkeleton(width: double.infinity, height: 350);

    return Stack(
      children: [
        Container(
          height: 380, // Increased height to prevent overflow
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            image: const DecorationImage(
              image: NetworkImage("https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?auto=format&fit=crop&w=1000&q=80"),
              fit: BoxFit.cover,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6366F1).withOpacity(0.4),
                blurRadius: 25,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: Stack(
            children: [
              // 1. Gradient Overlay
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.1),
                      Colors.black.withOpacity(0.5),
                      Colors.black.withOpacity(0.95),
                    ],
                    stops: const [0.0, 0.4, 1.0],
                  ),
                ),
              ),
              
              // 2. Deco Icon
              Positioned(
                top: -20,
                right: -20,
                child: Transform.rotate(
                  angle: -0.2,
                  child: Icon(
                    Icons.flight_takeoff_rounded,
                    size: 180,
                    color: Colors.white.withOpacity(0.05),
                  ),
                ),
              ),

              // 3. Content
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // AI Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.2)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.auto_awesome, color: Color(0xFF60A5FA), size: 16),
                            SizedBox(width: 8),
                            Text(
                              "Powered by Gemini AI", 
                              style: TextStyle(
                                color: Colors.white, 
                                fontSize: 13, 
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              )
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Title
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: "Design Your\n",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 34,
                              fontWeight: FontWeight.w300,
                              height: 1.1,
                              fontFamily: 'Outfit',
                            ),
                          ),
                          TextSpan(
                            text: "Perfect Journey",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              height: 1.1,
                              fontFamily: 'Outfit',
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 10),
                    
                    Text(
                      "Personalized daily itineraries, hidden gems, and local secrets in seconds.",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Enhanced Button
                    Container(
                      width: double.infinity,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF6366F1), // Indigo
                            Color(0xFF8B5CF6), // Violet
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6366F1).withOpacity(0.5),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context, 
                            MaterialPageRoute(builder: (_) => const AIPlannerInputPage()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          shadowColor: Colors.transparent, // Disable default shadow
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Start Planning Free", 
                              style: TextStyle(
                                fontWeight: FontWeight.bold, 
                                fontSize: 18,
                                letterSpacing: 0.5,
                              )
                            ),
                            SizedBox(width: 12),
                            Icon(Icons.arrow_forward_rounded, size: 22, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }


  Widget _buildRecommendationCard(int index) {
    if (_isLoading) return Padding(padding: const EdgeInsets.only(right: 16), child: _buildSkeleton(width: 220, height: 280));

    // Ensure we don't go out of bounds if filtering reduces list size
    if (index >= _filteredDestinations.length) return const SizedBox.shrink();

    final item = _filteredDestinations[index];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DestinationDetailsPage(destination: item),
          ),
        );
      },
      child: Container(
        width: 220,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: NetworkImage(item["img"]!),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
            Positioned(
              top: 12, left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: const Row(
                  children: [
                     Icon(Icons.star, color: Colors.amber, size: 14),
                     SizedBox(width: 4),
                     Text("98% Match", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 16, left: 16, right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["name"]!,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    item["desc"]!,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendCard(int index) {
    if (_isLoading) return Padding(padding: const EdgeInsets.only(right: 16), child: _buildSkeleton(width: 160, height: 200));

    if (index >= _filteredTrending.length) return const SizedBox.shrink();
    final item = _filteredTrending[index];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DestinationDetailsPage(destination: item),
          ),
        );
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: NetworkImage(item["img"]!),
            fit: BoxFit.cover,
          ),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              item["name"]!,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, shadows: [Shadow(color: Colors.black, blurRadius: 4)]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFitnessSnapshot() {
    if (_isLoading) return _buildSkeleton(width: double.infinity, height: 100);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FitnessDashboardScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 50, height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFCCFF00).withOpacity(0.2), // Lime green
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.fitness_center, color: Color(0xFFCCFF00)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Fitness Snapshot", 
                    style: TextStyle(
                      fontWeight: FontWeight.bold, 
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                  const Text("8,432 steps today", style: TextStyle(color: Color(0xFFCCFF00), fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const Text("View", style: TextStyle(color: Color(0xFFCCFF00), fontWeight: FontWeight.bold))
          ],
        ),
      ),
    );
  }

  Widget _buildCommunityCard(int index) {
     if (_isLoading) return Padding(padding: const EdgeInsets.only(right: 16), child: _buildSkeleton(width: 120, height: 160));
     final isDark = Theme.of(context).brightness == Brightness.dark;

     return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Row(
             children: [
               const CircleAvatar(radius: 10, backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=32")),
               const SizedBox(width: 8),
               Expanded(
                 child: Text(
                   "Alex", 
                   style: TextStyle(
                     color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7), 
                     fontSize: 10,
                   ), 
                   overflow: TextOverflow.ellipsis,
                 ),
               ),
             ],
           ),
           const Spacer(),
           Text(
             "Hidden gems in Bali", 
             style: TextStyle(
               color: Theme.of(context).textTheme.bodyLarge?.color, 
               fontWeight: FontWeight.bold, 
               fontSize: 11,
             ), 
             maxLines: 2,
           ),
           const SizedBox(height: 8),
           Row(
             children: [
               const Icon(Icons.favorite, size: 12, color: Colors.pink),
               const SizedBox(width: 4),
               Text(
                 "1.2k", 
                 style: TextStyle(
                   fontSize: 10, 
                   color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.6),
                 ),
               ),
             ],
           )
        ],
      ),
     );
  }

  Widget _buildHorizontalList({required double height, required int itemCount, required IndexedWidgetBuilder itemBuilder}) {
    return SizedBox(
      height: height,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        padding: const EdgeInsets.only(bottom: 20),
        physics: const BouncingScrollPhysics(),
        itemBuilder: itemBuilder,
      ),
    );
  }

  Widget _buildSectionTitle(String title, String subtitle) {
     if (_isLoading) return _buildSkeleton(width: 200, height: 24);
     return Row(
       mainAxisAlignment: MainAxisAlignment.spaceBetween,
       children: [
         Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Text(
               title, 
               style: TextStyle(
                 color: Theme.of(context).textTheme.titleMedium?.color, 
                 fontWeight: FontWeight.bold, 
                 fontSize: 16,
               ),
             ),
             Text(
               subtitle, 
               style: TextStyle(
                 color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.4), 
                 fontSize: 12,
               ),
             ),
           ],
         ),
         TextButton(onPressed: (){}, child: const Text("See All", style: TextStyle(color: TravelPlannerStyles.primaryCyan)))
       ],
     );
  }

  Widget _buildAITipCard() {
    if (_isLoading) return _buildSkeleton(width: double.infinity, height: 60);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb, color: Colors.amber),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "Tip: Enable fitness tracking to see calories burned.", 
              style: TextStyle(
                fontSize: 12, 
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ),
        ],
      ),
    ); 
  }

  Widget _buildTripCard() {
    if (_isLoading) return _buildSkeleton(width: double.infinity, height: 100);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network("https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=150&q=80", width: 80, height: 80, fit: BoxFit.cover),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Trip to Maldives", 
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 16, 
                    color: Theme.of(context).textTheme.titleMedium?.color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Aug 24 - Aug 29", 
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.6), 
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: 0.3, 
                  backgroundColor: isDark ? Colors.white10 : Colors.black12, 
                  valueColor: const AlwaysStoppedAnimation(TravelPlannerStyles.primaryCyan),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSkeleton({required double width, required double height, double borderRadius = 12}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
      highlightColor: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: isDark ? Colors.white : Colors.black12,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
