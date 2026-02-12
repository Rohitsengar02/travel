import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class CMSScreen extends StatelessWidget {
  const CMSScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AdminColors.of(context);
    
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(theme),
          const SizedBox(height: 32),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              children: [
                _buildCMSCard('Travel Tips', 'Manage weekly safety & travel guides', FontAwesomeIcons.lightbulb, AdminColors.primary, theme),
                _buildCMSCard('App FAQs', 'Update system help and support center', FontAwesomeIcons.circleQuestion, AdminColors.secondary, theme),
                _buildCMSCard('Announcements', 'Push global messages and banners', FontAwesomeIcons.bullhorn, AdminColors.accent, theme),
                _buildCMSCard('Safety Guidelines', 'Critical regulatory and safety content', FontAwesomeIcons.shieldHeart, AdminColors.error, theme),
                _buildCMSCard('Region Content', 'Localized descriptions and metadata', FontAwesomeIcons.earthAmericas, Colors.orange, theme),
                _buildCMSCard('Maintenance', 'Update downtime and status pages', FontAwesomeIcons.wrench, theme.textMuted, theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Content Management (CMS)', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Real-time updates for manual app content and guides', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildCMSCard(String title, String subtitle, IconData icon, Color color, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: color, size: 24),
          ),
          const Spacer(),
          Text(title, style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(subtitle, style: TextStyle(color: theme.textMuted, fontSize: 13, height: 1.5)),
          const SizedBox(height: 24),
          Row(
            children: [
              TextButton(onPressed: () {}, child: Text('Manage Items', style: TextStyle(color: color, fontWeight: FontWeight.bold))),
              const Spacer(),
              Icon(FontAwesomeIcons.chevronRight, color: theme.textMuted.withOpacity(0.5), size: 12),
            ],
          ),
        ],
      ),
    );
  }
}
