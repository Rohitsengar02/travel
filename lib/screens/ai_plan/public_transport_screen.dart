import 'package:flutter/material.dart';
import '../../theme/travel_planner_theme.dart';

class PublicTransportScreen extends StatelessWidget {
  const PublicTransportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TravelPlannerStyles.bgDark,
      body: CustomScrollView(
        slivers: [
          _buildSliverHeader(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionLabel('NEAREST STATIONS'),
                  const SizedBox(height: 16),
                  _buildStationCard('Oak Street Station', 'Lines: 101, 102, Green', '350m'),
                  const SizedBox(height: 12),
                  _buildStationCard('Garden Ave Bus Stop', 'Buses: 202, 405, 501', '500m'),
                  const SizedBox(height: 40),
                  _buildSectionLabel('ROUTING INSTRUCTIONS'),
                  const SizedBox(height: 24),
                  _buildRouteStep('1', 'Walk to Oak Street Station.', 'Proceed towards Exit A. Use the escalators on your right after the cafe.', '10 min'),
                  _buildRouteStep('2', 'Take Bus 202.', 'Towards Central Business District. Weekly schedules shown.', '25 min'),
                  _buildRouteStep('3', 'Exit at Central Plaza.', 'Walk east for 100m. Your destination is 100m straight ahead.', '10 min'),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: TravelPlannerStyles.primaryCyan,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('Start Routing', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 40),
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
      expandedHeight: 180,
      pinned: true,
      backgroundColor: TravelPlannerStyles.bgDark,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(color: TravelPlannerStyles.cardDark),
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Route to Central', style: TravelPlannerStyles.title(22)),
                        const Text('Via personal & public transit', style: TextStyle(color: Colors.white30, fontSize: 12)),
                      ],
                    ),
                  ),
                  _buildHeaderStat('45 min', Icons.timer_outlined),
                  const SizedBox(width: 16),
                  _buildHeaderStat('₹5.50', Icons.payments_outlined),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderStat(String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: TravelPlannerStyles.primaryCyan, size: 18),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(text, style: TravelPlannerStyles.label(12));
  }

  Widget _buildStationCard(String name, String detail, String dist) {
    return TravelPlannerStyles.glassCard(
      child: ListTile(
        title: Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(detail, style: TravelPlannerStyles.body(11)),
        trailing: Text(dist, style: const TextStyle(color: TravelPlannerStyles.primaryCyan, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildRouteStep(String step, String title, String desc, String time) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            CircleAvatar(
              radius: 12,
              backgroundColor: TravelPlannerStyles.primaryCyan,
              child: Text(step, style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
            Container(width: 1, height: 60, color: Colors.white10),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  Text(time, style: const TextStyle(color: Colors.white30, fontSize: 11)),
                ],
              ),
              const SizedBox(height: 4),
              Text(desc, style: TravelPlannerStyles.body(12)),
            ],
          ),
        ),
      ],
    );
  }
}
