
import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';

class FitnessChallengesScreen extends StatelessWidget {
  const FitnessChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Challenges", style: TextStyle(color: FitnessStyles.getTextColor(context))),
        leading: BackButton(color: FitnessStyles.getTextColor(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildChallengeCard(
            context,
            "Weekly Warrior",
            "Walk 50km this week",
            0.6,
            FitnessStyles.primaryLime,
          ),
          const SizedBox(height: 16),
          _buildChallengeCard(
            context,
            "Mountain Goat",
            "Gain 1000m elevation",
            0.3,
            FitnessStyles.secondaryPurple,
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeCard(BuildContext context, String title, String subtitle, double progress, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: FitnessStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 18, fontWeight: FontWeight.bold)),
              Icon(Icons.flag, color: color),
            ],
          ),
          const SizedBox(height: 8),
          Text(subtitle, style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 14)),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.white10,
            valueColor: AlwaysStoppedAnimation(color),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text("${(progress * 100).toInt()}%", style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
