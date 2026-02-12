import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../theme/fitness_custom_theme.dart';
import 'package:fl_chart/fl_chart.dart';

class RouteTraceScreen extends StatefulWidget {
  const RouteTraceScreen({super.key});

  @override
  State<RouteTraceScreen> createState() => _RouteTraceScreenState();
}

class _RouteTraceScreenState extends State<RouteTraceScreen> {
  late GoogleMapController mapController;
  final LatLng _center = const LatLng(37.7749, -122.4194); // San Francisco
  final Set<Polyline> _polylines = {};
  bool _isFullScreen = false;

  @override
  void initState() {
    super.initState();
    _polylines.add(
      Polyline(
        polylineId: const PolylineId('route1'),
        visible: true,
        points: [
          const LatLng(37.7749, -122.4194),
          const LatLng(37.7755, -122.4200),
          const LatLng(37.7760, -122.4210),
          const LatLng(37.7770, -122.4220),
          const LatLng(37.7780, -122.4200),
        ],
        color: FitnessStyles.primaryLime,
        width: 5,
      ),
    );
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    mapController.setMapStyle(_mapStyle);
  }

  // Dark Map Style JSON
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
      "featureType": "poi",
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#757575"}]
    },
    {
      "featureType": "road",
      "elementType": "geometry.fill",
      "stylers": [{"color": "#2c2c2c"}]
    },
    {
      "featureType": "road",
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#8a8a8a"}]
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
          // 1. Map Layer
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: double.infinity,
            child: GoogleMap(
              onMapCreated: _onMapCreated,
              initialCameraPosition: CameraPosition(
                target: _center,
                zoom: 15.0,
              ),
              polylines: _polylines,
              myLocationEnabled: false,
              zoomControlsEnabled: false,
            ),
          ),

          // 2. Top App Bar (Transparent)
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildBlurButton(
                  icon: Icons.arrow_back,
                  onTap: () => Navigator.pop(context),
                ),
                Text(
                  "Route Details",
                  style: FitnessStyles.headline(context).copyWith(shadows: [
                    const Shadow(blurRadius: 10, color: Colors.black, offset: Offset(0, 2))
                  ]),
                ),
                _buildBlurButton(
                  icon: _isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen,
                  onTap: () {
                    setState(() {
                      _isFullScreen = !_isFullScreen;
                    });
                  },
                ),
              ],
            ),
          ),

          // 3. Map Controls (Zoom/Rotate)
          Positioned(
            right: 20,
            top: MediaQuery.of(context).size.height * 0.4,
            child: Column(
              children: [
                _buildControlBtn(Icons.add, () {
                  mapController.animateCamera(CameraUpdate.zoomIn());
                }),
                const SizedBox(height: 12),
                _buildControlBtn(Icons.remove, () {
                  mapController.animateCamera(CameraUpdate.zoomOut());
                }),
                const SizedBox(height: 12),
                _buildControlBtn(Icons.compass_calibration, () {
                  mapController.animateCamera(
                    CameraUpdate.newCameraPosition(
                      CameraPosition(
                        target: _center,
                        zoom: 15.0,
                        bearing: 45.0,
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),

          // 4. Bottom Detail Card
          if (!_isFullScreen)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: FitnessStyles.getCardColor(context).withOpacity(0.95),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: FitnessStyles.getBorderColor(context)),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20, spreadRadius: 5),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Title & Share
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Morning Walk", style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 18, fontWeight: FontWeight.bold)),
                            Text("San Francisco • 6:42 AM", style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
                          ],
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.share, color: FitnessStyles.primaryLime),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    // Stats Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStat("Distance", "5.42", "km"),
                        _buildStat("Time", "1h 12m", ""),
                        _buildStat("Pace", "13'12\"", "/km"),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    // Elevation Graph (Mock)
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Elevation Profile", style: TextStyle(color: FitnessStyles.textGrey, fontSize: 12)),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 60,
                      child: LineChart(
                        LineChartData(
                          gridData: const FlGridData(show: false),
                          titlesData: const FlTitlesData(show: false),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            LineChartBarData(
                              spots: [
                                const FlSpot(0, 10),
                                const FlSpot(1, 15),
                                const FlSpot(2, 12),
                                const FlSpot(3, 20),
                                const FlSpot(4, 30),
                                const FlSpot(5, 25),
                                const FlSpot(6, 35),
                              ],
                              isCurved: true,
                              color: FitnessStyles.primaryLime,
                              barWidth: 3,
                              dotData: const FlDotData(show: false),
                              belowBarData: BarAreaData(
                                show: true,
                                color: FitnessStyles.primaryLime.withOpacity(0.2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Start/End Points
                    Row(
                      children: [
                        const Icon(Icons.circle, color: FitnessStyles.primaryLime, size: 12),
                        const SizedBox(width: 8),
                        Text("Start: Union Square", style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 5),
                      height: 16,
                      width: 2,
                      color: Colors.white24,
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.redAccent, size: 12),
                        const SizedBox(width: 8),
                        Text("End: Coit Tower", style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBlurButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.black45,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white10),
        ),
        child: Icon(icon, color: FitnessStyles.getTextColor(context), size: 20),
      ),
    );
  }

  Widget _buildControlBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: FitnessStyles.getCardColor(context),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: FitnessStyles.getBorderColor(context)),
          boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 4)],
        ),
        child: Icon(icon, color: FitnessStyles.getTextColor(context), size: 24),
      ),
    );
  }

  Widget _buildStat(String label, String value, String unit) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: FitnessStyles.getTextColor(context), fontSize: 20, fontWeight: FontWeight.bold)),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 10)),
            if (unit.isNotEmpty) 
              Text(" $unit", style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 10)),
          ],
        ),
      ],
    );
  }
}
