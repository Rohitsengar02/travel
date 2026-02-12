
import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';

class FitnessInsightsScreen extends StatelessWidget {
  const FitnessInsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      appBar: AppBar(
        title: Text("AI Health Insights", style: TextStyle(color: FitnessStyles.getTextColor(context))),
        backgroundColor: Colors.transparent,
        leading: BackButton(color: FitnessStyles.getTextColor(context)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _buildInsightCard(
              context,
              "Hydration Alert",
              "You walked 7.2 km today. Based on the 28°C weather in Paris, drink at least 2.5L of water.",
              Icons.water_drop_rounded,
              Colors.blue,
            ),
            const SizedBox(height: 16),
            _buildInsightCard(
              context,
              "High Exertion Detected",
              "Your heart rate zone was higher than usual during the Montmartre climb. Consider a lighter start tomorrow.",
              Icons.monitor_heart_rounded,
              FitnessStyles.alertRed,
            ),
            const SizedBox(height: 16),
            _buildInsightCard(
              context,
              "Recovery Suggestion",
              "Great job! A 15-minute stretch session will help prevent soreness.",
              Icons.self_improvement_rounded,
              FitnessStyles.healthGreen,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInsightCard(BuildContext context, String title, String description, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: FitnessStyles.cardDecoration(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: FitnessStyles.getTextColor(context), fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 6),
                Text(description, style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 13, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
