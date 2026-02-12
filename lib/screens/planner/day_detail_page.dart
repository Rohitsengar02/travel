
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

class DayDetailPage extends StatefulWidget {
  final int day;
  final String destination;
  final Map<String, dynamic> dayData;

  const DayDetailPage({
    super.key,
    required this.day,
    required this.destination,
    required this.dayData,
  });

  @override
  State<DayDetailPage> createState() => _DayDetailPageState();
}

class _DayDetailPageState extends State<DayDetailPage> {
  late List<dynamic> _activities;
  late Map<String, dynamic> _day;

  @override
  void initState() {
    super.initState();
    _day = widget.dayData;
    _activities = _day['activities'] as List? ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: _buildHeader(),
          ),

          // Day Summary
          SliverToBoxAdapter(
            child: _buildDaySummary(),
          ),

          // Route Map
          SliverToBoxAdapter(
            child: _buildRouteMap(),
          ),

          // Timeline
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '📅 Day Timeline',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Optimized route by AI',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),

          // Activities Timeline
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index < _activities.length) {
                  return _buildActivityCard(_activities[index], index == _activities.length - 1);
                }
                return null;
              },
              childCount: _activities.length,
            ),
          ),

          // Travel Summary
          SliverToBoxAdapter(
            child: _buildTravelSummary(),
          ),

          // Transport Options
          SliverToBoxAdapter(
            child: _buildTransportOptions(),
          ),

          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _openFullRoute();
        },
        backgroundColor: Colors.blue,
        icon: const Icon(Icons.navigation, color: Colors.white),
        label: const Text('Start Navigation', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
        left: 20,
        right: 20,
        bottom: 20,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple.shade700, Colors.purple.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.white24,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.share, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              widget.destination,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Day ${widget.day}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Full of adventures & experiences',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildDaySummary() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildSummaryItem(Icons.place, _activities.length.toString(), 'Places'),
          Container(width: 1, height: 40, color: Colors.grey.withOpacity(0.2)),
          _buildSummaryItem(Icons.directions_walk, _day['walkingDistance'] ?? 'Unknown', 'Walking'),
          Container(width: 1, height: 40, color: Colors.grey.withOpacity(0.2)),
          _buildSummaryItem(Icons.currency_rupee, '₹${_day['totalCost'] ?? '0'}', 'Cost'),
          Container(width: 1, height: 40, color: Colors.grey.withOpacity(0.2)),
          _buildSummaryItem(Icons.fitness_center, _day['difficulty'] ?? 'Moderate', 'Effort'),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.purple, size: 22),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildRouteMap() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey[200],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              color: Colors.grey[300],
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.route, size: 48, color: Colors.purple),
                    SizedBox(height: 8),
                    Text('Route Map', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('7 stops • 8.5 km total', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            right: 12,
            child: ElevatedButton.icon(
              onPressed: _openFullRoute,
              icon: const Icon(Icons.fullscreen, size: 16),
              label: const Text('View Full Route', style: TextStyle(fontSize: 12)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),
          ),
          // Route dots
          Positioned(
            left: 30,
            top: 40,
            child: _buildRouteDot(Colors.orange),
          ),
          Positioned(
            left: 80,
            top: 60,
            child: _buildRouteDot(Colors.green),
          ),
          Positioned(
            left: 140,
            top: 50,
            child: _buildRouteDot(Colors.blue),
          ),
          Positioned(
            left: 200,
            top: 80,
            child: _buildRouteDot(Colors.purple),
          ),
          Positioned(
            left: 260,
            top: 70,
            child: _buildRouteDot(Colors.deepOrange),
          ),
        ],
      ),
    );
  }

  Widget _buildRouteDot(Color color) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.5), blurRadius: 6),
        ],
      ),
    );
  }

  Widget _buildActivityCard(Map<String, dynamic> activity, bool isLast) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline
          Column(
            children: [
              Container(
                width: 50,
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  activity['time'],
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: _getActivityColor(activity['type']),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 120,
                  color: Colors.grey.withOpacity(0.3),
                ),
            ],
          ),
          const SizedBox(width: 12),
          // Card
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        child: CachedNetworkImage(
                          imageUrl: activity['image'] ?? 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getActivityColor(activity['type']),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(_getActivityIcon(activity['type']), color: Colors.white, size: 12),
                              const SizedBox(width: 4),
                              Text(
                                activity['duration'] ?? 'N/A',
                                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Details
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activity['title'],
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          activity['description'],
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                        if (activity['cost'] != null) ...[
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                                Text(
                                  activity['cost']?.toString() ?? 'Free',
                                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
                                ),
                              GestureDetector(
                                onTap: () {},
                                child: Row(
                                  children: [
                                    Icon(Icons.navigation, size: 14, color: Colors.blue),
                                    const SizedBox(width: 4),
                                    Text('Navigate', style: TextStyle(fontSize: 12, color: Colors.blue)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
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

  Widget _buildTravelSummary() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green.withOpacity(0.1), Colors.teal.withOpacity(0.1)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.summarize, color: Colors.green),
              SizedBox(width: 8),
              Text('Travel Summary', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          _buildSummaryRow('Total Distance', '8.5 km'),
          _buildSummaryRow('Walking Distance', '4.2 km'),
          _buildSummaryRow('Travel Time', '~45 min'),
          _buildSummaryRow('Fitness Level', 'Moderate 🟡'),
          _buildSummaryRow('Est. Steps', '~12,000'),
          _buildSummaryRow('Calories Burn', '~450 kcal'),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[700])),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTransportOptions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Suggested Transport', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildTransportChip(Icons.directions_walk, 'Walk', '4.2 km', Colors.green),
              const SizedBox(width: 8),
              _buildTransportChip(Icons.local_taxi, 'Taxi', '₹400', Colors.orange),
              const SizedBox(width: 8),
              _buildTransportChip(Icons.directions_bus, 'Bus', '₹60', Colors.blue),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransportChip(IconData icon, String label, String detail, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 6),
            Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
            Text(detail, style: TextStyle(fontSize: 11, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  IconData _getActivityIcon(String? type) {
    switch (type) {
      case 'sightseeing': return Icons.landscape;
      case 'food': return Icons.restaurant;
      case 'activity': return Icons.local_activity;
      default: return Icons.place;
    }
  }

  Color _getActivityColor(String? type) {
    switch (type) {
      case 'sightseeing': return Colors.orange;
      case 'food': return Colors.green;
      case 'activity': return Colors.purple;
      default: return Colors.blue;
    }
  }

  void _openFullRoute() async {
    final String stops = _activities.map((a) => a['title'].toString()).join('/');
    final Uri url = Uri.parse('https://www.google.com/maps/dir/$stops');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
