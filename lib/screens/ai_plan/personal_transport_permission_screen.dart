import 'package:flutter/material.dart';
import '../../theme/travel_planner_theme.dart';
import 'navigation_map_screen.dart';

class PersonalTransportPermissionScreen extends StatelessWidget {
  const PersonalTransportPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TravelPlannerStyles.bgDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Location Access', style: TextStyle(fontSize: 16)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Center(
              child: TravelPlannerStyles.glassCard(
                borderRadius: BorderRadius.circular(100),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: TravelPlannerStyles.primaryCyan.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(Icons.location_on, size: 48, color: TravelPlannerStyles.primaryCyan),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 48),
            Text('Let\'s Find Your Way', style: TravelPlannerStyles.title(28), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Text(
              'To provide real-time navigation and personalized travel recommendations, we need to know where you are.',
              style: TravelPlannerStyles.body(14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            _buildFeatureItem(Icons.update, 'Live Updates', 'Recieve instant alerts on delays or route changes.'),
            const SizedBox(height: 20),
            _buildFeatureItem(Icons.psychology, 'AI Discovery', 'Find hidden gems tailored to your travel style.'),
            const SizedBox(height: 20),
            _buildFeatureItem(Icons.warning_amber, 'Fatigue Alerts', 'Stay safe on the road with AI-guided navigation.'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const NavigationMapScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: TravelPlannerStyles.primaryCyan,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Allow Location Access', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Continue Without Location', style: TextStyle(color: TravelPlannerStyles.textGrey, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String desc) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: TravelPlannerStyles.primaryCyan, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
              const SizedBox(height: 4),
              Text(desc, style: TravelPlannerStyles.body(12)),
            ],
          ),
        ),
      ],
    );
  }
}
