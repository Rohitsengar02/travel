import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../theme/travel_planner_theme.dart';
import 'place_detail_screen.dart';
import 'how_to_reach_screen.dart';

class DayWisePlanScreen extends StatelessWidget {
  final Map<String, dynamic> dayData;

  const DayWisePlanScreen({
    super.key,
    required this.dayData,
  });

  @override
  Widget build(BuildContext context) {
    final activities = List<Map<String, dynamic>>.from(dayData['activities'] ?? []);
    final dayNum = dayData['day'] ?? 1;

    return Scaffold(
      backgroundColor: TravelPlannerStyles.bgDark,
      body: CustomScrollView(
        slivers: [
          _buildSliverHeader(context, dayNum),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStatsCard(),
                  const SizedBox(height: 32),
                  _buildTimeline(context, activities),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverHeader(BuildContext context, int dayNum) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: TravelPlannerStyles.bgDark,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        title: Text('Day $dayNum: Shinjuku', style: TravelPlannerStyles.title(18)),
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: 'https://images.unsplash.com/photo-1540959733332-e94e270b4d48?w=800',
              fit: BoxFit.cover,
            ),
            Container(color: Colors.black.withOpacity(0.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCard() {
    return TravelPlannerStyles.glassCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Moderately heavy', style: TravelPlannerStyles.label(12).copyWith(color: TravelPlannerStyles.primaryCyan)),
                    const SizedBox(height: 4),
                    Text('10.4 km (6.5 mi)', style: TravelPlannerStyles.title(20)),
                  ],
                ),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: TravelPlannerStyles.primaryCyan,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('Full Map', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: const LinearProgressIndicator(
                value: 0.7,
                backgroundColor: Colors.white10,
                valueColor: AlwaysStoppedAnimation(TravelPlannerStyles.primaryCyan),
                minHeight: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline(BuildContext context, List<Map<String, dynamic>> activities) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: activities.length,
      itemBuilder: (context, index) {
        final act = activities[index];
        return _buildTimelineItem(context, act, index == activities.length - 1);
      },
    );
  }

  Widget _buildTimelineItem(BuildContext context, Map<String, dynamic> act, bool isLast) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTimeIndicator(act['time'] ?? '09:00 AM', isLast),
          const SizedBox(width: 20),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 32),
              child: TravelPlannerStyles.glassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (act['image'] != null)
                      CachedNetworkImage(imageUrl: act['image'], height: 120, width: double.infinity, fit: BoxFit.cover),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(act['title'] ?? 'Place', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                          const SizedBox(height: 4),
                          Text(act['description'] ?? 'Short description of the place.', style: TravelPlannerStyles.body(12)),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              _buildCardButton('View Details', Colors.white10, () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => PlaceDetailScreen(placeData: act)));
                              }),
                              const SizedBox(width: 12),
                              _buildCardButton('How to Reach', TravelPlannerStyles.primaryCyan, () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => HowToReachScreen(
                                  destinationName: act['title'] ?? 'Place',
                                  distance: '1.2 km',
                                  estimatedTime: '15 mins',
                                )));
                              }),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeIndicator(String time, bool isLast) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: TravelPlannerStyles.primaryCyan.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(time, style: const TextStyle(color: TravelPlannerStyles.primaryCyan, fontSize: 10, fontWeight: FontWeight.bold)),
        ),
        if (!isLast)
          Expanded(
            child: Container(
              width: 1,
              color: Colors.white10,
              margin: const EdgeInsets.symmetric(vertical: 4),
            ),
          ),
      ],
    );
  }

  Widget _buildCardButton(String text, Color color, VoidCallback onTap) {
    bool isPrimary = color == TravelPlannerStyles.primaryCyan;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            border: isPrimary ? null : Border.all(color: Colors.white10),
          ),
          child: Center(
            child: Text(text, style: TextStyle(
              fontSize: 12, 
              fontWeight: FontWeight.bold, 
              color: isPrimary ? Colors.black : Colors.white)
            ),
          ),
        ),
      ),
    );
  }
}
