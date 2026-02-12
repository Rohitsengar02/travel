import 'package:flutter/material.dart';
import '../../theme/travel_planner_theme.dart';
import 'visit_completion_screen.dart';

class NavigationMapScreen extends StatefulWidget {
  const NavigationMapScreen({super.key});

  @override
  State<NavigationMapScreen> createState() => _NavigationMapScreenState();
}

class _NavigationMapScreenState extends State<NavigationMapScreen> {
  bool _showFatigueAlert = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Map Layer
          _buildMapPlaceholder(),

          // 2. Turn-by-Turn Header
          _buildTbtHeader(),

          // 3. Right Controls
          _buildSideControls(),

          // 4. Fatigue Alert (Overlay)
          if (_showFatigueAlert) _buildFatigueAlertOverlay(),

          // 5. Bottom Navigation Bar
          _buildBottomNavOverlay(),

          // 6. Back Button
          Positioned(
            top: 40,
            left: 20,
            child: IconButton(
              icon: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.arrow_back, color: Colors.black),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFF1F5F9),
        image: DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1524661135-423995f22d0b?w=1200'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildTbtHeader() {
    return Positioned(
      top: 40,
      left: 70,
      right: 20,
      child: TravelPlannerStyles.glassCard(
        opacity: 0.9,
        borderColor: TravelPlannerStyles.primaryCyan,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: TravelPlannerStyles.primaryCyan, borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.turn_right, color: Colors.black),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Turn right on 5th Ave', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black)),
                    Text('Then take your first left.', style: TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                ),
              ),
              const Text('250m', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.black)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSideControls() {
    return Positioned(
      right: 20,
      bottom: 140,
      child: Column(
        children: [
          _buildRoundButton(Icons.add),
          const SizedBox(height: 12),
          _buildRoundButton(Icons.remove),
          const SizedBox(height: 12),
          _buildRoundButton(Icons.my_location, color: TravelPlannerStyles.primaryCyan),
        ],
      ),
    );
  }

  Widget _buildRoundButton(IconData icon, {Color? color}) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
      ),
      child: Icon(icon, color: color != null ? Colors.black : Colors.black45),
    );
  }

  Widget _buildFatigueAlertOverlay() {
    return Container(
      color: Colors.black54,
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: TravelPlannerStyles.glassCard(
            opacity: 0.1,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top Indicator
                Container(
                  padding: const EdgeInsets.all(16),
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: TravelPlannerStyles.orangeGradient,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: const Center(
                    child: Text('AI SAFETY DETECTION', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 12)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 64),
                      const SizedBox(height: 20),
                      const Text('Fatigue Alert!', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 24)),
                      const SizedBox(height: 12),
                      const Text(
                        'It\'s 32°C with 1.2 miles left to walk. We suggest taking a break or switching to public transit.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: () => setState(() => _showFatigueAlert = false),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.directions_bus_outlined),
                            SizedBox(width: 12),
                            Text('Switch to Pub', style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () => setState(() => _showFatigueAlert = false),
                        child: const Text('Dismiss Alert', style: TextStyle(color: Colors.white60, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavOverlay() {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!_showFatigueAlert)
            GestureDetector(
              onTap: () => setState(() => _showFatigueAlert = true),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(color: TravelPlannerStyles.neonOrange.withOpacity(0.9), borderRadius: BorderRadius.circular(20)),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome, color: Colors.white, size: 14),
                    SizedBox(width: 8),
                    Text('AI Detection Active', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          TravelPlannerStyles.glassCard(
            opacity: 1.0,
            child: Container(
              color: TravelPlannerStyles.cardDark,
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  _buildBottomStat('750', 'Steps'),
                  const SizedBox(width: 24),
                  _buildBottomStat('45', 'Kcal'),
                  const SizedBox(width: 24),
                  _buildBottomStat('1.2', 'Dist (mi)'),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          const Text('AI Museum', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 8),
                          Icon(Icons.location_on, color: TravelPlannerStyles.primaryCyan, size: 16),
                        ],
                      ),
                      const Text('Arriving in 12 min', style: TextStyle(color: Colors.white30, fontSize: 10)),
                    ],
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const VisitCompletionScreen()));
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(color: TravelPlannerStyles.primaryCyan, shape: BoxShape.circle),
                      child: const Icon(Icons.check, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomStat(String val, String label) {
    return Column(
      children: [
        Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.white30, fontSize: 10)),
      ],
    );
  }
}
