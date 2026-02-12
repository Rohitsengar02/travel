

import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';
import 'package:fl_chart/fl_chart.dart'; // Assuming we have fl_chart, or I'll use simple widgets
import 'package:carousel_slider/carousel_slider.dart';
import 'live_tracking_screen.dart';
import 'fitness_permission_screen.dart';
import 'fitness_history_screen.dart';
import 'fitness_summary_screen.dart';
import 'fitness_settings_screen.dart';
import 'day_wise_analysis_screen.dart';


class FitnessDashboardScreen extends StatelessWidget {
  const FitnessDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 0. Hero Carousel with Fitness Images
              const SizedBox(height: 10),
              _buildHeroCarousel(context),
              
              // Content with padding
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

              // 1. Header
              _buildHeader(context),
              const SizedBox(height: 24),

              // 2. Date Strip
              _buildDateStrip(context),
              const SizedBox(height: 24),

              // 3. Trip Context Banner
              _buildTripStatusBanner(context),
              const SizedBox(height: 24),

              // 4. Bento Grid Stats
              _buildBentoStats(context),
              const SizedBox(height: 24),

              // 5. Today's Challenge
              _buildChallengeCard(context),
              const SizedBox(height: 24),

              // Start Tracking Button (Scrollable)
              _buildStartTrackingButton(context),
              const SizedBox(height: 24),

              // 6. Navigation Shortcuts
              Text("Quick Actions", style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildQuickActions(context),
              const SizedBox(height: 120), // Space for bottom nav
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your Activity",
              style: FitnessStyles.headline(context),
            ),
            const SizedBox(height: 4),
            Text(
              "May 2026", // Mock date
              style: FitnessStyles.body(context),
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {}, // TODO: Notifications
              icon: Icon(Icons.notifications_none_rounded, color: FitnessStyles.getTextColor(context)),
            ),
            const SizedBox(width: 8),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: FitnessStyles.primaryLime, width: 2),
              ),
              child: const CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=11"),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStartTrackingButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FitnessStyles.primaryLime,
            FitnessStyles.primaryLime.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: FitnessStyles.primaryLime.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LiveTrackingScreen()),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.black,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                "Start Tracking",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateStrip(BuildContext context) {
    final days = ["M", "T", "W", "T", "F", "S", "S"];
    final dates = ["16", "17", "18", "19", "20", "21", "22"];
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (index) {
        final isSelected = index == 2; // Mock selected day (Wed 18)
        return Column(
          children: [
            Text(days[index], style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
            const SizedBox(height: 8),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: isSelected ? FitnessStyles.primaryLime : (Theme.of(context).brightness == Brightness.dark ? Colors.transparent : Colors.white),
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? FitnessStyles.primaryLime : FitnessStyles.getBorderColor(context),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                dates[index], 
                style: TextStyle(
                  color: isSelected ? Colors.black : FitnessStyles.getTextColor(context),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildTripStatusBanner(BuildContext context) {
    return GestureDetector(
      onTap: () {
         Navigator.push(context, MaterialPageRoute(builder: (_) => const DayWiseAnalysisScreen()));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: FitnessStyles.getCardColor(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: FitnessStyles.primaryLime.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: FitnessStyles.primaryLime),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Active Trip: Paris Adventure", style: TextStyle(color: FitnessStyles.getTextColor(context), fontWeight: FontWeight.bold)),
                Text("Day 3 of 5 • Walking Heavy Day", style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
              ],
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: FitnessStyles.primaryLime.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text("ON TRACK", style: TextStyle(color: FitnessStyles.primaryLime, fontSize: 10, fontWeight: FontWeight.bold)),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildBentoStats(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            // Steps Card (Large)
            Expanded(
              flex: 5,
              child: Container(
                height: 160,
                padding: const EdgeInsets.all(20),
                decoration: FitnessStyles.limeCardDecoration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Steps", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
                        Icon(Icons.directions_walk, color: Colors.black),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("8,432", style: TextStyle(color: Colors.black, fontSize: 32, fontWeight: FontWeight.w900, fontFamily: 'Outfit')),
                        Text("Goal: 10,000", style: TextStyle(color: Colors.black.withOpacity(0.6), fontSize: 12)),
                        const SizedBox(height: 8),
                         LinearProgressIndicator(
                          value: 0.84,
                          backgroundColor: Colors.black12,
                          valueColor: const AlwaysStoppedAnimation(Colors.black),
                          minHeight: 6,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Right Column (Calories & Distance)
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  _buildMiniStatCard(
                    context,
                    title: "Calories",
                    value: "538",
                    unit: "kcal",
                    color: FitnessStyles.secondaryPurple,
                    icon: Icons.local_fire_department_rounded,
                  ),
                  const SizedBox(height: 16),
                  _buildMiniStatCard(
                    context,
                    title: "Distance",
                    value: "6.2",
                    unit: "km",
                    color: Colors.white,
                    icon: Icons.map_rounded,
                    isDark: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMiniStatCard(
    BuildContext context, {
    required String title, required String value, required String unit, 
    required Color color, required IconData icon, bool isDark = false,
  }) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? FitnessStyles.getCardColor(context) : color,
        borderRadius: BorderRadius.circular(16),
        border: isDark ? Border.all(color: FitnessStyles.getBorderColor(context)) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: TextStyle(color: isDark ? FitnessStyles.getTextSecondaryColor(context) : Colors.black54, fontSize: 11, fontWeight: FontWeight.bold)),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(value, style: TextStyle(color: isDark ? FitnessStyles.getTextColor(context) : Colors.black, fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 4),
                  Text(unit, style: TextStyle(color: isDark ? FitnessStyles.getTextSecondaryColor(context) : Colors.black54, fontSize: 11)),
                ],
              ),
            ],
          ),
          Icon(icon, color: isDark ? FitnessStyles.getTextColor(context) : Colors.black, size: 20),
        ],
      ),
    );
  }

  Widget _buildChallengeCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: FitnessStyles.purpleGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text("Today's Challenge", style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 10)),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Walk to Montmartre",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Reach the highest point in the city!",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.emoji_events, color: FitnessStyles.secondaryPurple),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton(context, "History", Icons.history, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const FitnessHistoryScreen()));
        }),
        _buildActionButton(context, "Settings", Icons.settings_suggest, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const FitnessSettingsScreen()));
        }),
        _buildActionButton(context, "Permissions", Icons.settings, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const FitnessPermissionScreen()));
        }),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: FitnessStyles.getCardColor(context),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: FitnessStyles.getBorderColor(context)),
            ),
            child: Icon(icon, color: FitnessStyles.getTextColor(context)),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildHeroCarousel(BuildContext context) {
    final List<Map<String, String>> carouselItems = [
      {
        'image': 'https://images.unsplash.com/photo-1551632811-561732d1e306?w=800',
        'title': 'Mountain Tracking',
        'subtitle': 'Track your adventures'
      },
      {
        'image': 'https://images.unsplash.com/photo-1486218119243-13883505764c?w=800',
        'title': 'Peak Performance',
        'subtitle': 'Reach new heights'
      },
      {
        'image': 'https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=800',
        'title': 'Trail Running',
        'subtitle': 'Explore nature'
      },
      {
        'image': 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
        'title': 'Alpine Hiking',
        'subtitle': 'Discover new paths'
      },
    ];

    return CarouselSlider(
      options: CarouselOptions(
        height: 200,
        viewportFraction: 0.92,
        enlargeCenterPage: true,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 4),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enableInfiniteScroll: true,
      ),
      items: carouselItems.map((item) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Background Image
                    Image.network(
                      item['image']!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: FitnessStyles.primaryLime.withOpacity(0.2),
                          child: const Icon(Icons.landscape, size: 80, color: Colors.white54),
                        );
                      },
                    ),
                    
                    // Gradient Overlay
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),

                    // Text Content
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  blurRadius: 10,
                                  color: Colors.black,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['subtitle']!,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                              shadows: const [
                                Shadow(
                                  blurRadius: 8,
                                  color: Colors.black,
                                  offset: Offset(0, 1),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Lime accent corner
                    Positioned(
                      top: 15,
                      right: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: FitnessStyles.primaryLime,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'PRO',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}
