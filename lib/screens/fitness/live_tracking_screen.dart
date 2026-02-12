import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../theme/fitness_custom_theme.dart';
import 'fitness_summary_screen.dart'; 

class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  bool _isPaused = false;
  int _seconds = 0;
  Timer? _timer;
  
  // Map Controller
  Completer<GoogleMapController> _controller = Completer();
  static const LatLng _initialPosition = LatLng(37.7749, -122.4194);
  
  // Overlays State
  bool _showHydrationAlert = false;
  bool _showFatigueAlert = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
    
    // Simulate alerts for demonstration
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) setState(() => _showHydrationAlert = true);
    });
    
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) setState(() => _showFatigueAlert = true);
    });
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_isPaused) {
        setState(() {
          _seconds++;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int seconds) {
    int h = seconds ~/ 3600;
    int m = (seconds % 3600) ~/ 60;
    int s = seconds % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  // Dark Map Style
  final String _mapStyle = '''
  [
    {
      "elementType": "geometry",
      "stylers": [{"color": "#212121"}]
    },
    {
      "elementType": "labels.icon",
      "stylers": [{"visibility": "off"}]
    },
    {
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#757575"}]
    },
    {
      "elementType": "labels.text.stroke",
      "stylers": [{"color": "#212121"}]
    },
    {
      "featureType": "administrative",
      "elementType": "geometry",
      "stylers": [{"color": "#757575"}]
    },
    {
      "featureType": "road",
      "elementType": "geometry.fill",
      "stylers": [{"color": "#2c2c2c"}]
    },
    {
      "featureType": "water",
      "elementType": "geometry",
      "stylers": [{"color": "#000000"}]
    }
  ]
  ''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      body: Stack(
        children: [
          // 1. Google Map Background
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.65, // Extend map a bit more
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: _initialPosition,
                zoom: 15,
              ),
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
                controller.setMapStyle(_mapStyle);
              },
              myLocationEnabled: true, // Assuming permissions are handled
              zoomControlsEnabled: false,
              myLocationButtonEnabled: false,
            ),
          ),
          
          // 2. Metrics Overlay
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.5,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: FitnessStyles.getBgColor(context),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20, spreadRadius: 5),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 40, height: 4, 
                    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)),
                  ),
                  const SizedBox(height: 24),
                  
                  // Big Timer
                  Text(
                    _formatTime(_seconds),
                    style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 56, fontWeight: FontWeight.w200, fontFamily: 'monospace'),
                  ),
                  const Text("DURATION", style: TextStyle(color: FitnessStyles.textGrey, fontSize: 12, letterSpacing: 1.5)),
                  
                  const SizedBox(height: 32),
                  
                  // Grid Metrics
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildMetric("STEPS", "1,240", Icons.directions_walk),
                      Container(width: 1, height: 40, color: Colors.white10),
                      _buildMetric("PACE", "6'12\"", Icons.speed),
                      Container(width: 1, height: 40, color: Colors.white10),
                      _buildMetric("KCAL", "102", Icons.local_fire_department),
                    ],
                  ),
                  
                  const Spacer(),
                  
                  // Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildControlButton(
                        icon: Icons.stop_rounded, 
                        color: Colors.red.withOpacity(0.2), 
                        iconColor: Colors.red,
                        onTap: () {
                           // Navigate to Summary
                           Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const FitnessSummaryScreen()));
                        },
                      ),
                      const SizedBox(width: 24),
                      _buildControlButton(
                        icon: _isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded, 
                        color: FitnessStyles.primaryLime, 
                        iconColor: Colors.black,
                        size: 80,
                        onTap: () {
                          setState(() {
                            _isPaused = !_isPaused;
                          });
                        },
                      ),
                      const SizedBox(width: 24),
                      _buildControlButton(
                        icon: Icons.my_location, 
                        color: Colors.white10, 
                        iconColor: Colors.white,
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          
          // Back Button
          Positioned(
            top: 50, left: 20,
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: FitnessStyles.getTextColor(context)),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          // 3. Smart Suggestion Overlay (Hydration/Food) - Step 5
          if (_showHydrationAlert)
            Positioned(
              top: 120, left: 20, right: 20,
              child: _buildSuggestionCard(
                icon: Icons.water_drop,
                color: Colors.blueAccent,
                title: "Time for a hydration break!",
                subtitle: "You've walked 4km. Drink some water 💧",
                onDismiss: () => setState(() => _showHydrationAlert = false),
              ),
            ),

          // 4. Safety Alert Overlay (Fatigue) - Step 6
          if (_showFatigueAlert)
            Container(
              color: Colors.black87,
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: FitnessStyles.getCardColor(context),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.redAccent),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.warning_amber_rounded, color: Colors.amber, size: 48),
                      const SizedBox(height: 16),
                      const Text("High Fatigue Detected", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text(
                        "You've been walking for 2 hours. Consider taking a short rest to recharge.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {}, // Call Emergency
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text("Emergency SOS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () => setState(() => _showFatigueAlert = false),
                        child: Text("I'm fine, keep going", style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context))),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSuggestionCard({
    required IconData icon, required Color color, required String title, 
    required String subtitle, required VoidCallback onDismiss
  }) {
    return Dismissible(
      key: UniqueKey(),
      onDismissed: (_) => onDismiss(),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: FitnessStyles.getTextColor(context),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.black54, size: 20),
              onPressed: onDismiss,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: FitnessStyles.primaryLime, size: 24),
        const SizedBox(height: 8),
        Text(value, style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: FitnessStyles.textGrey, fontSize: 11)),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon, required Color color, required Color iconColor, 
    double size = 60, required VoidCallback onTap
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor, size: size * 0.4),
      ),
    );
  }
}
