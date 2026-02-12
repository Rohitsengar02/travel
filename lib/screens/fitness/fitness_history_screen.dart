
import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';
import 'fitness_itinerary_screen.dart';

class FitnessHistoryScreen extends StatelessWidget {
  const FitnessHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: FitnessStyles.getTextColor(context)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Fitness History', style: TextStyle(color: FitnessStyles.getTextColor(context))),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: 3,
        itemBuilder: (context, index) {
          return _buildHistoryCard(context, index);
        },
      ),
    );
  }

  Widget _buildHistoryCard(BuildContext context, int index) {
    final List<Map<String, dynamic>> mockHistory = [
      {
        'title': 'Mussoorie Adventure',
        'date': 'Apr 20 - 28',
        'steps': '10,300',
        'dist': '12.5 km',
        'cal': '408 m',
        'img': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400',
      },
      {
        'title': 'Goa Food Trip',
        'date': 'Mar 15 - 18',
        'steps': '8,850',
        'dist': '6.2 km',
        'cal': '106 m',
        'img': 'https://images.unsplash.com/photo-1512100356956-c1b47ef247e9?w=400',
      },
      {
        'title': 'Paris City Walk',
        'date': 'Apr 20 - 22',
        'steps': '17,250',
        'dist': '16.2 km',
        'cal': '568 m',
        'img': 'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=400',
      },
    ];

    final trip = mockHistory[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: FitnessStyles.cardDecoration(context),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
             Navigator.push(context, MaterialPageRoute(builder: (_) => const FitnessItineraryScreen()));
          },
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    trip['img'], 
                    width: 80, height: 80, fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(trip['title'], style: TextStyle(color: FitnessStyles.getTextColor(context), fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(trip['date'], style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildStatBadge(Icons.directions_walk, trip['steps']),
                          const SizedBox(width: 12),
                          _buildStatBadge(Icons.local_fire_department, trip['cal']),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: FitnessStyles.getTextSecondaryColor(context)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatBadge(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, color: FitnessStyles.primaryLime, size: 14),
        const SizedBox(width: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
