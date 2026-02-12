import 'package:flutter/material.dart';
import '../../theme/travel_planner_theme.dart';
import 'public_transport_screen.dart';
import 'personal_transport_permission_screen.dart';

class HowToReachScreen extends StatefulWidget {
  final String destinationName;
  final String distance;
  final String estimatedTime;

  const HowToReachScreen({
    super.key,
    required this.destinationName,
    required this.distance,
    required this.estimatedTime,
  });

  @override
  State<HowToReachScreen> createState() => _HowToReachScreenState();
}

class _HowToReachScreenState extends State<HowToReachScreen> {
  String _selectedMode = 'public';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TravelPlannerStyles.bgDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text('To ${widget.destinationName}', style: TravelPlannerStyles.title(24)),
            const SizedBox(height: 8),
            Text(widget.distance, style: TravelPlannerStyles.body(14).copyWith(color: TravelPlannerStyles.primaryCyan, fontWeight: FontWeight.bold)),
            const SizedBox(height: 60),
            _buildModeOption(
              'public',
              'Public Transport',
              'Next departure in 5 min',
              '₹120',
              Icons.directions_bus_outlined,
            ),
            const SizedBox(height: 16),
            _buildModeOption(
              'personal',
              'Personal Transport',
              '18 min (Light traffic)',
              '',
              Icons.directions_car_outlined,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_selectedMode == 'public') {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const PublicTransportScreen()));
                  } else {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const PersonalTransportPermissionScreen()));
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: TravelPlannerStyles.primaryCyan,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Start Navigation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildModeOption(String id, String title, String subtitle, String cost, IconData icon) {
    bool isSelected = _selectedMode == id;
    return GestureDetector(
      onTap: () => setState(() => _selectedMode = id),
      child: TravelPlannerStyles.glassCard(
        borderColor: isSelected ? TravelPlannerStyles.primaryCyan : Colors.white10,
        opacity: isSelected ? 0.2 : 0.05,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected ? TravelPlannerStyles.primaryCyan : Colors.white10,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: isSelected ? Colors.black : Colors.white),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
                    Text(subtitle, style: TravelPlannerStyles.body(12)),
                  ],
                ),
              ),
              if (cost.isNotEmpty)
                Text(cost, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}
