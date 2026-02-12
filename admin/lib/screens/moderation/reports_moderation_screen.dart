import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class ReportsModerationScreen extends StatelessWidget {
  const ReportsModerationScreen({super.key});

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
          _buildSummaryStats(theme),
          const SizedBox(height: 32),
          Expanded(child: _buildModerationQueue(theme)),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Moderation & Reports', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Review flagship violations and user reported content', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildSummaryStats(AppThemeData theme) {
    return Row(
      children: [
        _buildModerationStat('Pending Reports', '142', AdminColors.error, theme),
        const SizedBox(width: 24),
        _buildModerationStat('Urgent High-Risk', '18', AdminColors.error, theme, isUrgent: true),
        const SizedBox(width: 24),
        _buildModerationStat('Resolved Today', '340', AdminColors.secondary, theme),
        const SizedBox(width: 24),
        _buildModerationStat('Average RTL', '12m', AdminColors.accent, theme),
      ],
    );
  }

  Widget _buildModerationStat(String label, String value, Color color, AppThemeData theme, {bool isUrgent = false}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isUrgent ? AdminColors.error : theme.border, width: isUrgent ? 2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: theme.textSecondary, fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(color: isUrgent ? AdminColors.error : theme.textPrimary, fontSize: 28, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildModerationQueue(AppThemeData theme) {
    return Container(
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Text('Active Moderation Queue', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                const Spacer(),
                _buildFilterChip('All', true, theme),
                const SizedBox(width: 12),
                _buildFilterChip('High Severity', false, theme),
              ],
            ),
          ),
          Divider(color: theme.border, height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: 8,
              separatorBuilder: (context, index) => Divider(color: theme.border, height: 1),
              itemBuilder: (context, index) => _buildModerationRow(index, theme),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool active, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: active ? AdminColors.primary.withOpacity(0.1) : theme.background, borderRadius: BorderRadius.circular(12), border: Border.all(color: active ? AdminColors.primary : theme.border)),
      child: Text(label, style: TextStyle(color: active ? AdminColors.primary : theme.textSecondary, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildModerationRow(int index, AppThemeData theme) {
    final reasons = ['Harassment', 'Spam', 'Inappropriate Image', 'Hate Speech', 'Violent Content'];
    final types = ['Post', 'User', 'Comment', 'Reel', 'Group'];
    bool isHigh = index == 0 || index == 3;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: (isHigh ? AdminColors.error : AdminColors.primary).withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(isHigh ? FontAwesomeIcons.circleExclamation : FontAwesomeIcons.flag, color: isHigh ? AdminColors.error : AdminColors.primary, size: 16),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(reasons[index % 5], style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold)),
                Text('Reported in ${types[index % 5]} #45${index}82', style: TextStyle(color: theme.textMuted, fontSize: 12)),
              ],
            ),
          ),
          Expanded(flex: 2, child: Text('Reported by @user${index}', style: TextStyle(color: theme.textSecondary, fontSize: 13))),
          Expanded(flex: 2, child: Text(isHigh ? 'URGENT' : 'Pending', style: TextStyle(color: isHigh ? AdminColors.error : Colors.orange, fontSize: 13, fontWeight: FontWeight.bold))),
          Row(
            children: [
              _buildModernAction(FontAwesomeIcons.check, AdminColors.secondary, 'Dismiss'),
              const SizedBox(width: 12),
              _buildModernAction(FontAwesomeIcons.trashCan, AdminColors.error, 'Remove'),
              const SizedBox(width: 12),
              _buildModernAction(FontAwesomeIcons.ban, AdminColors.error, 'Ban User'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModernAction(IconData icon, Color color, String tooltip) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Icon(icon, color: color, size: 14),
    );
  }
}
