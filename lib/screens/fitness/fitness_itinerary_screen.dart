
import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';

class FitnessItineraryScreen extends StatelessWidget {
  const FitnessItineraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Row(
                children: [
                   IconButton(
                    icon: Icon(Icons.arrow_back, color: FitnessStyles.getTextColor(context)),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Text("Day 2: Breakdown", style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 24),
              
              // Difficulty Summary Card 
              Container(
                padding: const EdgeInsets.all(24),
                decoration: FitnessStyles.limeCardDecoration, // Use Lime Card
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text('Heavy', style: TextStyle(color: Colors.black, fontSize: 36, fontWeight: FontWeight.w900, fontFamily: 'Outfit')),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text('DIFFICULTY', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 10)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStat("STEPS", "15,200", Colors.black),
                        _buildStat("CAL", "540", Colors.black),
                        _buildStat("DIST", "12 km", Colors.black),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Warning Banner
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFDE68A).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFFDE68A).withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: Color(0xFFFDE68A), size: 28),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Day 2 is physically demanding.',
                            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFDE68A), fontSize: 15),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Schedule rest stops at cafes to recharge.',
                            style: TextStyle(color: const Color(0xFFFDE68A).withOpacity(0.8), fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Timeline
              const Text("Activity Timeline", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 16),
              _buildTimelineItem('09:00 AM', 'Start from Hotel', true),
              _buildTimelineItem('10:30 AM', 'Hike to Viewpoint', false, subText: '2.5 km steep climb'),
              _buildTimelineItem('01:00 PM', 'Lunch at Old Town', false),
              _buildTimelineItem('03:30 PM', 'Museum Walk', false, subText: '1.2 km walk'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: TextStyle(color: color.withOpacity(0.6), fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildTimelineItem(String time, String title, bool isCompleted, {String? subText}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 70,
            child: Text(time, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: FitnessStyles.textGrey)),
          ),
          Column(
            children: [
              Container(
                width: 12, height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted ? FitnessStyles.primaryLime : FitnessStyles.cardDark,
                  border: Border.all(color: isCompleted ? FitnessStyles.primaryLime : Colors.white24, width: 2),
                ),
              ),
              Expanded(
                child: Container(
                  width: 2,
                  color: Colors.white10,
                ),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                  if (subText != null) ...[
                    const SizedBox(height: 4),
                    Text(subText, style: const TextStyle(fontSize: 12, color: FitnessStyles.textGrey)),
                  ]
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
