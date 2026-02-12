import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class FeatureSettingsScreen extends StatefulWidget {
  const FeatureSettingsScreen({super.key});

  @override
  State<FeatureSettingsScreen> createState() => _FeatureSettingsScreenState();
}

class _FeatureSettingsScreenState extends State<FeatureSettingsScreen> {
  final Map<String, bool> _features = {
    'AI Multi-Day Itineraries': true,
    'Live Fitness Tracking': true,
    'Community Reels (Global)': true,
    'Direct Booking API': false,
    'Social Challenges': true,
    'Voice Search Command': false,
  };

  @override
  Widget build(BuildContext context) {
    final theme = AdminColors.of(context);
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(theme),
          const SizedBox(height: 32),
          _buildInfrastructureStatus(theme),
          const SizedBox(height: 32),
          _buildFeatureToggleGrid(theme),
          const SizedBox(height: 32),
          _buildMaintenanceMode(theme),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('App Settings & Features', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Global feature toggles and technical infrastructure control', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildInfrastructureStatus(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: theme.border)),
      child: Row(
        children: [
          _buildStatusItem('API Gateway', 'Operational', AdminColors.secondary, theme),
          _buildVerticalDivider(theme),
          _buildStatusItem('AI Engine', 'Peak Performance', AdminColors.secondary, theme),
          _buildVerticalDivider(theme),
          _buildStatusItem('DB Clusters', '99.9% Up', AdminColors.accent, theme),
          _buildVerticalDivider(theme),
          _buildStatusItem('CDN Latency', '24ms', AdminColors.primary, theme),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider(AppThemeData theme) {
    return Container(height: 40, width: 1, color: theme.border, margin: const EdgeInsets.symmetric(horizontal: 32));
  }

  Widget _buildStatusItem(String label, String status, Color color, AppThemeData theme) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: theme.textSecondary, fontSize: 12)),
          const SizedBox(height: 4),
          Text(status, style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildFeatureToggleGrid(AppThemeData theme) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 24, mainAxisSpacing: 24, childAspectRatio: 2.2),
      itemCount: _features.length,
      itemBuilder: (context, index) {
        String key = _features.keys.elementAt(index);
        return _buildToggleCard(key, _features[key]!, theme);
      },
    );
  }

  Widget _buildToggleCard(String title, bool active, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: active ? AdminColors.primary.withOpacity(0.5) : theme.border, width: active ? 2 : 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold, fontSize: 15)),
                Text(active ? 'Deployment: Global' : 'Disabled', style: TextStyle(color: theme.textMuted, fontSize: 11)),
              ],
            ),
          ),
          Switch(
            value: active,
            onChanged: (val) => setState(() => _features[title] = val),
            activeColor: AdminColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildMaintenanceMode(AppThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(color: AdminColors.error.withOpacity(0.05), borderRadius: BorderRadius.circular(24), border: Border.all(color: AdminColors.error.withOpacity(0.2))),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AdminColors.error.withOpacity(0.1), shape: BoxShape.circle),
            child: const Icon(FontAwesomeIcons.triangleExclamation, color: AdminColors.error, size: 24),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Emergency Maintenance Mode', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                Text('Enabling this will prevent all users from accessing the app. Use only in case of critical security threats.', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(width: 32),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AdminColors.error,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('ACTIVATE LOCKDOWN', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
