
import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';

class FitnessSummaryScreen extends StatelessWidget {
  const FitnessSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: Icon(Icons.close, color: FitnessStyles.getTextColor(context), size: 30),
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 20),
              
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: FitnessStyles.limeGradient,
                        boxShadow: FitnessStyles.glow(FitnessStyles.primaryLime),
                      ),
                      child: const Icon(Icons.emoji_events_rounded, color: Colors.black, size: 60),
                    ),
                    const SizedBox(height: 24),
                    Text("Trip Completed!", style: FitnessStyles.headline(context).copyWith(fontSize: 32)),
                    const SizedBox(height: 8),
                    const Text(
                      "Mussoorie Adventure",
                      style: TextStyle(color: FitnessStyles.textGrey, fontSize: 18),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
              
              Container(
                padding: const EdgeInsets.all(24),
                decoration: FitnessStyles.cardDecoration(context),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSummaryStat("Total Steps", "125k", Icons.directions_walk, FitnessStyles.primaryLime),
                        _buildSummaryStat("Distance", "68 km", Icons.map_outlined, Colors.white),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Divider(color: Colors.white10),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSummaryStat("Calories", "4,200", Icons.local_fire_department, FitnessStyles.secondaryPurple),
                        _buildSummaryStat("Active Hrs", "18.5", Icons.timer, Colors.white),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              const SizedBox(height: 32),
              
              // Difficulty Slider
              Text("How did it feel?", style: TextStyle(color: FitnessStyles.getTextColor(context), fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: FitnessStyles.primaryLime,
                  inactiveTrackColor: Colors.white10,
                  thumbColor: Colors.white,
                  overlayColor: FitnessStyles.primaryLime.withOpacity(0.2),
                  trackHeight: 4,
                ),
                child: Slider(
                  value: 1,
                  min: 0,
                  max: 2,
                  divisions: 2,
                  label: "Moderate",
                  onChanged: (val) {},
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Light", style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
                    Text("Moderate", style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 12, fontWeight: FontWeight.bold)),
                    Text("Heavy", style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
                  ],
                ),
              ),

              const SizedBox(height: 32),
              
              Row(
                children: [
                   Expanded(
                    child: OutlinedButton(
                      onPressed: () {}, // Share logic
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: Colors.white24),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.share, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text("Share", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Save logic
                         Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: FitnessStyles.primaryLime,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text("Save Session", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryStat(String label, String value, IconData icon, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 8),
        Text(value, style: TextStyle(color: color, fontSize: 28, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: FitnessStyles.textGrey, fontSize: 14)),
      ],
    );
  }
}
