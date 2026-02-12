import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../theme/travel_planner_theme.dart';
import 'day_wise_plan_screen.dart';
import 'how_to_reach_screen.dart';
import 'settings_screen.dart';

class AIPlanMainScreen extends StatefulWidget {
  final String destination;
  final Map<String, dynamic> planData;

  const AIPlanMainScreen({
    super.key,
    required this.destination,
    required this.planData,
  });

  @override
  State<AIPlanMainScreen> createState() => _AIPlanMainScreenState();
}

class _AIPlanMainScreenState extends State<AIPlanMainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TravelPlannerStyles.bgDark,
      body: CustomScrollView(
        slivers: [
          _buildSliverHeader(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  _buildSectionLabel('A DESTINATION OVERVIEW'),
                  const SizedBox(height: 12),
                  Text(
                    widget.planData['insights']?['overview'] ?? 
                    'Experience the vibrant blend of traditional culture and futuristic neon lights. This AI-curated plan takes you through the heart of the city.',
                    style: TravelPlannerStyles.body(14),
                  ),
                  const SizedBox(height: 24),
                  _buildQuickActions(),
                  const SizedBox(height: 32),
                  _buildPlanSummaryCard(),
                  const SizedBox(height: 32),
                  _buildCategoryList(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverHeader() {
    return SliverAppBar(
      expandedHeight: 450,
      pinned: true,
      backgroundColor: TravelPlannerStyles.bgDark,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings_outlined, color: Colors.white),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const PlannerSettingsScreen()));
          },
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: 'https://images.unsplash.com/photo-1540959733332-e94e270b4d48?w=800',
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.2),
                    TravelPlannerStyles.bgDark.withOpacity(0.8),
                    TravelPlannerStyles.bgDark,
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 40,
              left: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('7 Days in Tokyo', style: TravelPlannerStyles.label(14)),
                  const SizedBox(height: 8),
                  Text('Shinjuku District', style: TravelPlannerStyles.title(32)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(text, style: TravelPlannerStyles.label(12));
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        _buildActionIcon(Icons.share_outlined),
        const SizedBox(width: 16),
        _buildActionIcon(Icons.file_download_outlined),
        const SizedBox(width: 16),
        _buildActionIcon(Icons.chat_bubble_outline),
        const Spacer(),
        GestureDetector(
          onTap: () {
            final firstDay = widget.planData['days']?[0];
            if (firstDay != null) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => DayWisePlanScreen(dayData: Map<String, dynamic>.from(firstDay))));
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: TravelPlannerStyles.neonButtonDecoration,
            child: const Text('Full Plan', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ),
      ],
    );
  }

  Widget _buildActionIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }

  Widget _buildPlanSummaryCard() {
    return TravelPlannerStyles.glassCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildSummaryItem('Day 1: Modern icons', 'Discovery of world class art', 'https://images.unsplash.com/photo-1542051841857-5f90071e7989?w=200'),
            const Divider(color: Colors.white10, height: 32),
            _buildSummaryItem('Day 2: Heritage Trail', 'Ancient temples and shrines', 'https://images.unsplash.com/photo-1528360983277-13d401cdc186?w=200'),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String title, String subtitle, String img) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CachedNetworkImage(imageUrl: img, width: 60, height: 60, fit: BoxFit.cover),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
              Text(subtitle, style: TravelPlannerStyles.body(12)),
            ],
          ),
        ),
        const Icon(Icons.chevron_right, color: Colors.white30),
      ],
    );
  }

  Widget _buildCategoryList() {
    return Column(
      children: [
        _buildCategoryItem('Hotels & Stays', Icons.hotel_outlined),
        _buildCategoryItem('Famous Places', Icons.castle_outlined),
        _buildCategoryItem('Food & Restaurants', Icons.restaurant_outlined),
        _buildCategoryItem('Activities', Icons.surfing_outlined),
      ],
    );
  }

  Widget _buildCategoryItem(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: TravelPlannerStyles.glassCard(
        child: ListTile(
          leading: Icon(icon, color: TravelPlannerStyles.primaryCyan),
          title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.white30),
        ),
      ),
    );
  }
}
