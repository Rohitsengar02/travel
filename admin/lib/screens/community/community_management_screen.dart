import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class CommunityManagementScreen extends StatelessWidget {
  const CommunityManagementScreen({super.key});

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
          _buildOverviewGrid(theme),
          const SizedBox(height: 32),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: _buildActiveGroups(theme)),
                const SizedBox(width: 32),
                Expanded(flex: 1, child: _buildChallengesPanel(theme)),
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
        Text('Community Hub Moderation', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Manage groups, events, and official community challenges', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildOverviewGrid(AppThemeData theme) {
    return Row(
      children: [
        _buildQuickStat('Created Groups', '542', FontAwesomeIcons.usersRectangle, AdminColors.primary, theme),
        const SizedBox(width: 24),
        _buildQuickStat('Active Challenges', '12', FontAwesomeIcons.trophy, Colors.amber, theme),
        const SizedBox(width: 24),
        _buildQuickStat('Upcoming Events', '84', FontAwesomeIcons.calendarDay, AdminColors.secondary, theme),
        const SizedBox(width: 24),
        _buildQuickStat('Pending Verifications', '28', FontAwesomeIcons.circleCheck, AdminColors.accent, theme),
      ],
    );
  }

  Widget _buildQuickStat(String label, String value, IconData icon, Color color, AppThemeData theme) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: theme.border)),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: theme.textSecondary, fontSize: 11, fontWeight: FontWeight.bold)),
                Text(value, style: TextStyle(color: theme.textPrimary, fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveGroups(AppThemeData theme) {
    return Container(
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Active Communities', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: () {}, child: const Text('View All')),
              ],
            ),
          ),
          Divider(color: theme.border, height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: 10,
              separatorBuilder: (context, index) => Divider(color: theme.border, height: 1),
              itemBuilder: (context, index) => _buildGroupTile(index, theme),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupTile(int index, AppThemeData theme) {
    final groupNames = ['Solo Travelers UK', 'Bali Digital Nomads', 'Mountain Hikers', 'Foodies in Paris', 'Budget Backpackers'];
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(color: theme.background, borderRadius: BorderRadius.circular(10)),
        child: Icon(FontAwesomeIcons.peopleGroup, color: theme.textMuted, size: 18),
      ),
      title: Text(groupNames[index % 5], style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold, fontSize: 14)),
      subtitle: Text('${(index + 1) * 120} members • ${index + 5} new posts today', style: TextStyle(color: theme.textMuted, fontSize: 12)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildIconAction(FontAwesomeIcons.shieldHalved, AdminColors.secondary),
          const SizedBox(width: 8),
          _buildIconAction(FontAwesomeIcons.trashCan, AdminColors.error),
        ],
      ),
    );
  }

  Widget _buildIconAction(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Icon(icon, color: color, size: 12),
    );
  }

  Widget _buildChallengesPanel(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Platform Challenges', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text('Active community-wide goals', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
          const SizedBox(height: 32),
          _buildChallengeItem('7 Days in Tokyo', '8.4k Joined', AdminColors.primary, theme),
          const SizedBox(height: 20),
          _buildChallengeItem('Fit Traveler 10k Steps', '2.1k Joined', AdminColors.secondary, theme),
          const SizedBox(height: 20),
          _buildChallengeItem('Hidden Cafe Hunter', '540 Joined', AdminColors.accent, theme),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AdminColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Create New Challenge', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeItem(String title, String count, Color color, AppThemeData theme) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(FontAwesomeIcons.trophy, color: color, size: 14),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold, fontSize: 13)),
            Text(count, style: TextStyle(color: theme.textMuted, fontSize: 11)),
          ],
        ),
      ],
    );
  }
}
