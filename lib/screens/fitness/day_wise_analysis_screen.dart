import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';
import 'route_trace_screen.dart';

class DayWiseAnalysisScreen extends StatelessWidget {
  const DayWiseAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back, color: FitnessStyles.getTextColor(context)),
                  ),
                  const SizedBox(width: 8),
                  Text("Trip Analysis", style: FitnessStyles.headline(context)),
                  const Spacer(),
                  const Icon(Icons.calendar_today, color: FitnessStyles.primaryLime),
                ],
              ),
            ),
            
            // Trip Summary Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: FitnessStyles.purpleGradient,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Paris Getaway", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text("May 16 - May 22 • 7 Days", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text("45.2 km Total", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Day List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: 5, // Mock 5 days
                separatorBuilder: (c, i) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return _buildDayCard(context, index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayCard(BuildContext context, int index) {
    final dayNum = index + 1;
    final isRestDay = index == 3; // Mock Rest Day
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FitnessStyles.getCardColor(context),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: FitnessStyles.getBorderColor(context)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: isRestDay ? Colors.blueGrey.withOpacity(0.2) : FitnessStyles.primaryLime.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "$dayNum", 
                      style: TextStyle(
                        color: isRestDay ? Colors.blueGrey : FitnessStyles.primaryLime, 
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Day $dayNum", style: TextStyle(color: FitnessStyles.getTextColor(context), fontWeight: FontWeight.bold)),
                      Text(isRestDay ? "Rest & Recovery" : "City Exploration", style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
                    ],
                  ),
                ],
              ),
               _buildDifficultyTag(isRestDay ? "Light" : (index % 2 == 0 ? "Heavy" : "Moderate")),
            ],
          ),
          
          if (!isRestDay) ...[
            const SizedBox(height: 16),
            Container(height: 1, color: FitnessStyles.getBorderColor(context)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildMiniMetric(context, "12.5", "km"),
                _buildMiniMetric(context, "850", "kcal"),
                _buildMiniMetric(context, "3h 20m", "time"),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const RouteTraceScreen()));
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white24),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text("View Route Trace", style: TextStyle(color: FitnessStyles.getTextColor(context))),
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildDifficultyTag(String level) {
    Color color;
    switch (level) {
      case "Heavy": color: Colors.orange; break;
      case "Moderate": color: Colors.blue; break;
      case "Light": color: Colors.green; break;
      default: color: Colors.grey;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: (level == "Heavy" ? Colors.orange : (level == "Moderate" ? Colors.blue : Colors.green)).withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(level, style: TextStyle(color: (level == "Heavy" ? Colors.orange : (level == "Moderate" ? Colors.blue : Colors.green)), fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildMiniMetric(BuildContext context, String val, String label) {
    return Column(
      children: [
        Text(val, style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 16, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 11)),
      ],
    );
  }
}
