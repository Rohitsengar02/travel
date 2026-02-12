import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ReelShareSheet extends StatelessWidget {
  const ReelShareSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E1E),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle Bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey[600],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          const Text("Share to", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),

          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                icon: Icon(Icons.search, color: Colors.grey),
                hintText: "Search friends",
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Horizontal Users List (Direct Share)
          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildShareUser("Add to Story", Icons.add_circle_outline, isAction: true),
                _buildShareUser("Alex", null, imageUrl: "https://randomuser.me/api/portraits/men/32.jpg"),
                _buildShareUser("Sarah", null, imageUrl: "https://randomuser.me/api/portraits/women/44.jpg"),
                _buildShareUser("Mike", null, imageUrl: "https://randomuser.me/api/portraits/men/22.jpg"),
                _buildShareUser("Emily", null, imageUrl: "https://randomuser.me/api/portraits/women/12.jpg"),
              ],
            ),
          ),

          const Divider(color: Colors.white10, height: 32),

          // Action Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildShareAction(Icons.share, "Share Externally", () {}),
              _buildShareAction(Icons.copy, "Copy Link", () {}),
              _buildShareAction(Icons.people, "Community", () {}),
              _buildShareAction(Icons.sms_outlined, "SMS", () {}),
            ],
          ),
          const SizedBox(height: 20),
          // WhatsApp Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
             children: [
               _buildShareAction(
                 FontAwesomeIcons.whatsapp, 
                 "WhatsApp", 
                 _launchWhatsApp,
                 color: Colors.green
               ),
             ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  void _launchWhatsApp() async {
    const url = "https://wa.me/?text=Check out this amazing place I found on Planora! 🌍✈️";
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  Widget _buildShareUser(String name, IconData? icon, {String? imageUrl, bool isAction = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isAction ? Colors.transparent : Colors.grey[800],
              border: isAction ? Border.all(color: Colors.white) : null,
              image: imageUrl != null
                  ? DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover)
                  : null,
            ),
            child: icon != null
                ? Icon(icon, color: Colors.white, size: 30)
                : null,
          ),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildShareAction(IconData icon, String label, VoidCallback onTap, {Color color = Colors.white}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.white10,
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}
