import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../theme/travel_planner_theme.dart';
import 'how_to_reach_screen.dart';

class PlaceDetailScreen extends StatelessWidget {
  final Map<String, dynamic> placeData;

  const PlaceDetailScreen({
    super.key,
    required this.placeData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TravelPlannerStyles.bgDark,
      body: CustomScrollView(
        slivers: [
          _buildSliverHeader(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStatsRow(),
                  const SizedBox(height: 32),
                  _buildSectionTitle('About & Importance'),
                  const SizedBox(height: 12),
                  Text(
                    placeData['description'] ?? 'An ivory-white marble mausoleum on the right bank of the river Yamuna. It was commissioned in 1632 by the Mughal emperor Shah Jahan to house the tomb of his favorite wife.',
                    style: TravelPlannerStyles.body(14),
                  ),
                  const SizedBox(height: 24),
                  _buildHowToReachButton(context),
                  const SizedBox(height: 48),
                  _buildSectionTitle('AI Insights'),
                  const SizedBox(height: 16),
                  _buildCrowdIndicator(),
                  const SizedBox(height: 20),
                  _buildTimingsRow(),
                  const SizedBox(height: 40),
                  _buildSectionTitle('Safety Tips'),
                  const SizedBox(height: 16),
                  _buildSafetyTips(),
                  const SizedBox(height: 40),
                  _buildLocationSection(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverHeader(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 400,
      pinned: true,
      backgroundColor: TravelPlannerStyles.bgDark,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: placeData['image'] ?? 'https://images.unsplash.com/photo-1548013146-72479768bbaa?w=800',
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, TravelPlannerStyles.bgDark],
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(placeData['title'] ?? 'Taj Mahal', style: TravelPlannerStyles.title(32)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: TravelPlannerStyles.primaryCyan, size: 14),
                      const SizedBox(width: 4),
                      Text('Agra, Uttar Pradesh • Historical', style: TravelPlannerStyles.body(12).copyWith(color: TravelPlannerStyles.primaryCyan)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStatItem(Icons.timer_outlined, '2-3 hours'),
        _buildStatItem(Icons.payments_outlined, 'FREE/₹250'),
        _buildStatItem(Icons.check_circle_outline, 'Open Now', isNeon: true),
      ],
    );
  }

  Widget _buildStatItem(IconData icon, String text, {bool isNeon = false}) {
    return Column(
      children: [
        Icon(icon, color: isNeon ? TravelPlannerStyles.neonGreen : Colors.white30, size: 24),
        const SizedBox(height: 8),
        Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isNeon ? TravelPlannerStyles.neonGreen : Colors.white)),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white));
  }

  Widget _buildHowToReachButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => HowToReachScreen(
          destinationName: placeData['title'] ?? 'Taj Mahal',
          distance: '2.5 km',
          estimatedTime: '12 mins',
        )));
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: TravelPlannerStyles.neonButtonDecoration,
        child: const Center(child: Text('How to Reach', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white))),
      ),
    );
  }

  Widget _buildCrowdIndicator() {
    return TravelPlannerStyles.glassCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.people_outline, color: TravelPlannerStyles.primaryCyan),
            const SizedBox(width: 16),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Current Crowd Level', style: TextStyle(color: Colors.white70, fontSize: 12)),
                Text('Very Low', style: TextStyle(color: TravelPlannerStyles.neonGreen, fontWeight: FontWeight.bold)),
              ],
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
              child: const Text('View Chart', style: TextStyle(color: Colors.white, fontSize: 10)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimingsRow() {
    return Row(
      children: [
        Expanded(child: _buildTimingBox('Morning Hours', '6:00 AM - 11:30 AM')),
        const SizedBox(width: 12),
        Expanded(child: _buildTimingBox('Evening Hours', '15:00 AM - 2:00 PM')),
      ],
    );
  }

  Widget _buildTimingBox(String label, String time) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(border: Border.all(color: Colors.white10), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
          const SizedBox(height: 4),
          Text(time, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildSafetyTips() {
    return Column(
      children: [
        _buildSafetyItem('Knives, bottles and cameras are prohibited; you must park them outside.'),
        _buildSafetyItem('Beware of unofficial guides offering you cheap tickets on the gates.'),
      ],
    );
  }

  Widget _buildSafetyItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline, color: TravelPlannerStyles.neonOrange, size: 16),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: TravelPlannerStyles.body(13))),
        ],
      ),
    );
  }

  Widget _buildLocationSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSectionTitle('Location'),
            const Text('View Plan', style: TextStyle(color: TravelPlannerStyles.primaryCyan, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: CachedNetworkImage(imageUrl: 'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=800', height: 150, width: double.infinity, fit: BoxFit.cover),
        ),
      ],
    );
  }
}
