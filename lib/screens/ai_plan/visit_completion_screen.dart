import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../theme/travel_planner_theme.dart';

class VisitCompletionScreen extends StatelessWidget {
  const VisitCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TravelPlannerStyles.bgDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Visit Completed', style: TextStyle(fontSize: 16)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildAchievementCard(),
            const SizedBox(height: 32),
            _buildTripPerformance(),
            const SizedBox(height: 48),
            _buildNextSuggestion(),
            const SizedBox(height: 60),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                style: ElevatedButton.styleFrom(
                  backgroundColor: TravelPlannerStyles.primaryCyan,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Back to Trip Plan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementCard() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: CachedNetworkImage(
            imageUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=800',
            height: 240,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          height: 240,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.black26, TravelPlannerStyles.bgDark.withOpacity(0.9)],
            ),
          ),
        ),
        Positioned(
          bottom: 30,
          left: 30,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: TravelPlannerStyles.primaryCyan, borderRadius: BorderRadius.circular(12)),
                child: const Text('VICTORY!', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 10)),
              ),
              const SizedBox(height: 12),
              Text('Destination\nReached!', style: TravelPlannerStyles.title(28)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTripPerformance() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Trip Performance', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text('View Details', style: TextStyle(color: TravelPlannerStyles.primaryCyan, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildPerformanceStat('1,250', 'Steps', Icons.directions_walk, TravelPlannerStyles.primaryCyan)),
              const SizedBox(width: 20),
              Expanded(child: _buildPerformanceStat('102', 'Calories', Icons.local_fire_department, TravelPlannerStyles.neonOrange)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceStat(String val, String label, IconData icon, Color color) {
    return TravelPlannerStyles.glassCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 20),
            Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24)),
            Text(label, style: const TextStyle(color: Colors.white30, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildNextSuggestion() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Next Suggested Stop', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        TravelPlannerStyles.glassCard(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(imageUrl: 'https://images.unsplash.com/photo-1542051841857-5f90071e7989?w=200', width: 80, height: 80, fit: BoxFit.cover),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Jardin des Tuileries', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      SizedBox(height: 4),
                      Text('Historical garden with world-class sculptures.', style: TextStyle(color: Colors.white30, fontSize: 12)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.white30),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
