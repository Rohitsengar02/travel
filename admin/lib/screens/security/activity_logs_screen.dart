import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class ActivityLogsScreen extends StatelessWidget {
  const ActivityLogsScreen({super.key});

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
          _buildSecurityAlerts(theme),
          const SizedBox(height: 32),
          Expanded(child: _buildLogsTable(theme)),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Security & Activity Logs', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Audit trail of all administrative actions and security events', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildSecurityAlerts(AppThemeData theme) {
    return Row(
      children: [
        _buildAlertCard('Suspicious Login', 'IP 192.168.1.45 attempted access', FontAwesomeIcons.circleExclamation, AdminColors.error, theme),
        const SizedBox(width: 24),
        _buildAlertCard('API Rate Limit', 'Advertiser API reaching threshold', FontAwesomeIcons.bolt, Colors.orange, theme),
      ],
    );
  }

  Widget _buildAlertCard(String title, String desc, IconData icon, Color color, AppThemeData theme) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: color.withOpacity(0.05), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.2))),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold, fontSize: 16)),
                Text(desc, style: TextStyle(color: theme.textSecondary, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogsTable(AppThemeData theme) {
    return Container(
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Expanded(flex: 2, child: Text('Timestamp', style: TextStyle(color: theme.textMuted, fontWeight: FontWeight.bold, fontSize: 12))),
                Expanded(flex: 2, child: Text('Admin', style: TextStyle(color: theme.textMuted, fontWeight: FontWeight.bold, fontSize: 12))),
                Expanded(flex: 3, child: Text('Action', style: TextStyle(color: theme.textMuted, fontWeight: FontWeight.bold, fontSize: 12))),
                Expanded(flex: 2, child: Text('IP Address', style: TextStyle(color: theme.textMuted, fontWeight: FontWeight.bold, fontSize: 12))),
              ],
            ),
          ),
          Divider(color: theme.border, height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: 15,
              separatorBuilder: (context, index) => Divider(color: theme.border, height: 1),
              itemBuilder: (context, index) => _buildLogRow(index, theme),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogRow(int index, AppThemeData theme) {
    final actions = ['Updated AI Config', 'Banned User #492', 'Created Ad Campaign', 'Modified CMS Travel Tip', 'Exported Revenue Data'];
    final admins = ['Rohit Sengar', 'Admin_Sarah', 'Mod_Marcus', 'Admin_Emma', 'Mod_David'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text('Feb 08, 01:${10 + index}:45', style: TextStyle(color: theme.textSecondary, fontSize: 13))),
          Expanded(flex: 2, child: Text(admins[index % 5], style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.w600, fontSize: 13))),
          Expanded(flex: 3, child: Text(actions[index % 5], style: TextStyle(color: theme.textSecondary, fontSize: 13))),
          Expanded(flex: 2, child: Text('192.168.1.1', style: TextStyle(color: theme.textMuted, fontSize: 13))),
        ],
      ),
    );
  }
}
