import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class AdsManagementScreen extends StatelessWidget {
  const AdsManagementScreen({super.key});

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
          _buildPerformanceRow(theme),
          const SizedBox(height: 32),
          _buildActiveCampaigns(theme),
          const SizedBox(height: 32),
          _buildCreateAdCard(theme),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ads & Sponsored Content', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
            Text('Monitor ROI and manage advertiser campaigns', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(FontAwesomeIcons.circlePlus, size: 14),
          label: const Text('New Campaign'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AdminColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }

  Widget _buildPerformanceRow(AppThemeData theme) {
    return Row(
      children: [
        _buildSmallStat('Total Reach', '1.2M', '+15%', FontAwesomeIcons.users, theme),
        const SizedBox(width: 24),
        _buildSmallStat('Ad Spend', '\$45.8k', '+8%', FontAwesomeIcons.dollarSign, theme),
        const SizedBox(width: 24),
        _buildSmallStat('Avg. CPC', '\$0.42', '-5%', FontAwesomeIcons.chartLine, theme),
        const SizedBox(width: 24),
        _buildSmallStat('Conversions', '12k', '+22%', FontAwesomeIcons.bullseye, theme),
      ],
    );
  }

  Widget _buildSmallStat(String label, String value, String trend, IconData icon, AppThemeData theme) {
    bool isPositive = trend.startsWith('+');
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: theme.border)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label, style: TextStyle(color: theme.textSecondary, fontSize: 13)),
                Icon(icon, color: AdminColors.primary, size: 14),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(value, style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                Text(trend, style: TextStyle(color: isPositive ? AdminColors.secondary : AdminColors.error, fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveCampaigns(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Active Campaigns', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          _buildCampaignRow('Adventure Travel Promo', 'Nike Travel', '\$12,000', '15 Days left', 'Live', theme),
          Divider(color: theme.border, height: 32),
          _buildCampaignRow('Bali Summer Sale', 'Agoda', '\$8,500', '4 Days left', 'Live', theme),
          Divider(color: theme.border, height: 32),
          _buildCampaignRow('Swiss Alps Winter', 'North Face', '\$24,000', 'Paused', 'Paused', theme),
        ],
      ),
    );
  }

  Widget _buildCampaignRow(String name, String advertiser, String budget, String status, String badge, AppThemeData theme) {
    bool isLive = badge == 'Live';
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: theme.background, borderRadius: BorderRadius.circular(12)),
          child: Icon(FontAwesomeIcons.rectangleAd, color: theme.textMuted, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold)),
              Text(advertiser, style: TextStyle(color: theme.textSecondary, fontSize: 12)),
            ],
          ),
        ),
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Budget', style: TextStyle(color: theme.textMuted, fontSize: 11)),
              Text(budget, style: TextStyle(color: theme.textPrimary, fontSize: 13, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        Expanded(
          flex: 2,
          child: _buildBadge(badge, isLive ? AdminColors.secondary : Colors.orange),
        ),
        IconButton(onPressed: () {}, icon: Icon(FontAwesomeIcons.penToSquare, size: 14, color: theme.textMuted)),
        IconButton(onPressed: () {}, icon: const Icon(FontAwesomeIcons.circlePause, size: 14, color: AdminColors.error)),
      ],
    );
  }

  Widget _buildBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildCreateAdCard(AppThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AdminColors.primary, Color(0xFF4F46E5)]),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Launch New Promotion', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Directly upload and target sponsored reels to specific travel regions.', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AdminColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(FontAwesomeIcons.rocket, size: 16),
                SizedBox(width: 12),
                Text('Start Ad Wizard', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
