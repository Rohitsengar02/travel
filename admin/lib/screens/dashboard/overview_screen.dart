import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/admin_colors.dart';

class OverviewScreen extends StatelessWidget {
  const OverviewScreen({super.key});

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
          _buildStatGrid(theme),
          const SizedBox(height: 32),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: _buildMainChart(theme)),
              const SizedBox(width: 32),
              Expanded(flex: 1, child: _buildQuickActions(theme)),
            ],
          ),
          const SizedBox(height: 32),
          _buildEngagementTrends(theme),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Real-time Overview',
          style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'Sunday, February 08, 2026',
          style: TextStyle(color: theme.textSecondary, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildStatGrid(AppThemeData theme) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 4,
      crossAxisSpacing: 24,
      mainAxisSpacing: 24,
      childAspectRatio: 1.8,
      children: [
        _buildStatCard('Total Users', '126.4k', '+12.5%', FontAwesomeIcons.users, AdminColors.primary, theme),
        _buildStatCard('Active Sessions', '3.2k', '+8.2%', FontAwesomeIcons.clock, AdminColors.secondary, theme),
        _buildStatCard('Reels Shared', '45.8k', '+24.5%', FontAwesomeIcons.video, AdminColors.accent, theme),
        _buildStatCard('Total Revenue', '\$84.2k', '+15.2%', FontAwesomeIcons.dollarSign, Colors.orange, theme),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, String trend, IconData icon, Color color, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.border, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: theme.textSecondary, fontSize: 14)),
                const Spacer(),
                Text(value, style: TextStyle(color: theme.textPrimary, fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(trend, style: TextStyle(color: trend.startsWith('+') ? AdminColors.secondary : AdminColors.error, fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildMainChart(AppThemeData theme) {
    return Container(
      height: 400,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('User Growth', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
              Icon(FontAwesomeIcons.ellipsisVertical, color: theme.textSecondary, size: 16),
            ],
          ),
          const SizedBox(height: 40),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 1, getDrawingHorizontalLine: (value) => FlLine(color: theme.border, strokeWidth: 1)),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      const FlSpot(0, 3),
                      const FlSpot(2, 4),
                      const FlSpot(4, 3.5),
                      const FlSpot(6, 5),
                      const FlSpot(8, 4),
                      const FlSpot(10, 6),
                    ],
                    isCurved: true,
                    color: AdminColors.primary,
                    barWidth: 4,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AdminColors.primary.withOpacity(0.1),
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

  Widget _buildQuickActions(AppThemeData theme) {
    return Column(
      children: [
        _buildActionTile('Add New Admin', FontAwesomeIcons.userPlus, AdminColors.primary, theme),
        const SizedBox(height: 16),
        _buildActionTile('Generate Report', FontAwesomeIcons.fileLines, AdminColors.secondary, theme),
        const SizedBox(height: 16),
        _buildActionTile('Moderate Posts', FontAwesomeIcons.shieldHalved, AdminColors.error, theme),
        const SizedBox(height: 16),
        _buildActionTile('System Status', FontAwesomeIcons.server, AdminColors.accent, theme),
      ],
    );
  }

  Widget _buildActionTile(String label, IconData icon, Color color, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.border, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 16),
          Text(label, style: TextStyle(color: theme.textPrimary, fontSize: 14, fontWeight: FontWeight.w600)),
          const Spacer(),
          Icon(FontAwesomeIcons.chevronRight, color: theme.textMuted, size: 12),
        ],
      ),
    );
  }

  Widget _buildEngagementTrends(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Engagement Trends', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
              const Spacer(),
              _buildTrendBadge('+24.8%', AdminColors.secondary),
            ],
          ),
          const SizedBox(height: 8),
          Text('Performance compared to last week', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
          const SizedBox(height: 24),
          SizedBox(
            height: 100,
            child: BarChart(
              BarChartData(
                barGroups: List.generate(12, (i) => BarChartGroupData(x: i, barRods: [BarChartRodData(toY: (i % 5 + 2).toDouble(), color: AdminColors.primary.withOpacity(0.3 + (i / 20)), width: 15, borderRadius: BorderRadius.circular(4))])),
                titlesData: const FlTitlesData(show: false),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendBadge(String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(value, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }
}
