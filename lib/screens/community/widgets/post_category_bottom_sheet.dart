
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../create_post_screen.dart';
import '../create_event_screen.dart';
import '../create_group_screen.dart';

class PostCategoryBottomSheet extends StatelessWidget {
  const PostCategoryBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "Share Your Journey",
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Choose a category for your post",
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 32),
          
          _buildCategoryOption(
            context,
            "Feed Post",
            "Share photos and your travel story",
            Icons.grid_view_rounded,
            Colors.blue,
          ),
          const SizedBox(height: 16),
          _buildCategoryOption(
            context,
            "Challenge Entry",
            "Post progress for an active challenge",
            Icons.emoji_events_outlined,
            Colors.orange,
          ),
          const SizedBox(height: 16),
          _buildCategoryOption(
            context,
            "Event Highlight",
            "Share moments from a community meetup",
            Icons.calendar_month_outlined,
            Colors.purple,
          ),
          const SizedBox(height: 16),
          _buildCategoryOption(
            context,
            "Group Update",
            "Update your travel squad",
            Icons.groups_3_outlined,
            Colors.green,
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildCategoryOption(BuildContext context, String title, String subtitle, IconData icon, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        if (title == "Feed Post") {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CreatePostScreen()));
        } else if (title == "Challenge Entry") {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CreatePostScreen())); // Re-use for now or specific challenge flow
        } else if (title == "Event Highlight") {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateEventScreen()));
        } else if (title == "Group Update") {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateGroupScreen()));
        }
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withOpacity(0.2)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}
