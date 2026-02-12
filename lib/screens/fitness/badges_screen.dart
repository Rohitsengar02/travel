
import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';

class FitnessBadgesScreen extends StatelessWidget {
  const FitnessBadgesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Achievements", style: TextStyle(color: FitnessStyles.getTextColor(context))),
        leading: BackButton(color: FitnessStyles.getTextColor(context)),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: 4,
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: FitnessStyles.cardDecoration(context),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.military_tech_rounded, size: 60, color: index == 0 ? FitnessStyles.primaryLime : Colors.white24),
                const SizedBox(height: 16),
                Text(
                  index == 0 ? "Hill Walker" : "Locked",
                  style: TextStyle(color: FitnessStyles.getTextColor(context), fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  index == 0 ? "Climbed 500m elevation" : "???",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
