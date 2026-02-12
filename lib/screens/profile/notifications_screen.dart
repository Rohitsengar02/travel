
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final Map<String, bool> _notifications = {
    'Trip Reminders': true,
    'Community Posts': true,
    'Fitness Milestones': true,
    'Friend Requests': true,
    'Group Invitations': false,
    'Event Notifications': true,
    'Challenge Updates': false,
    'Price Alerts': true,
    'AI Suggestions': true,
  };
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Manage Notifications",
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Choose what notifications you want to receive",
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
          
          _buildSection(
            context,
            "Trip & Travel",
            [
              _buildNotificationItem('Trip Reminders', Icons.flight_takeoff, 'Reminders before your trips'),
              _buildNotificationItem('AI Suggestions', Icons.auto_awesome, 'Get AI-powered trip recommendations'),
              _buildNotificationItem('Price Alerts', Icons.attach_money, 'Alerts on price drops'),
            ],
          ),
          
          _buildSection(
            context,
            "Community",
            [
              _buildNotificationItem('Community Posts', Icons.people, 'New posts from friends'),
              _buildNotificationItem('Friend Requests', Icons.person_add, 'New friend requests'),
              _buildNotificationItem('Group Invitations', Icons.group_add, 'Group join requests'),
            ],
          ),
          
          _buildSection(
            context,
            "Activities",
            [
              _buildNotificationItem('Event Notifications', Icons.event, 'Upcoming events'),
              _buildNotificationItem('Challenge Updates', Icons.emoji_events, 'Challenge progress updates'),
              _buildNotificationItem('Fitness Milestones', Icons.fitness_center, 'Fitness achievements'),
            ],
          ),
          
          const SizedBox(height: 80),
        ],
      ),
    );
  }
  
  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
        ),
        ...children,
        const Divider(height: 32),
      ],
    );
  }
  
  Widget _buildNotificationItem(String title, IconData icon, String subtitle) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      value: _notifications[title] ?? false,
      onChanged: (value) {
        setState(() => _notifications[title] = value);
      },
      secondary: Icon(icon, color: Theme.of(context).colorScheme.primary),
    );
  }
}
