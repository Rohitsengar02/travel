import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/admin_colors.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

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
          _buildTopRowGraphs(theme),
          const SizedBox(height: 32),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 1, child: _buildRegionalDistribution(theme)),
              const SizedBox(width: 32),
              Expanded(flex: 1, child: _buildFeatureFunnel(theme)),
            ],
          ),
          const SizedBox(height: 32),
          _buildFinancialMetrics(theme),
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
            Text('Analytics & Deep Insights', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
            Text('Tracking user lifecycle and financial performance', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(FontAwesomeIcons.download, size: 14),
          label: const Text('Export CSV'),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.background,
            foregroundColor: theme.textPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: theme.border)),
          ),
        ),
      ],
    );
  }

  Widget _buildTopRowGraphs(AppThemeData theme) {
    return Row(
      children: [
        Expanded(child: _buildChartCard('User Retention', '64%', '+4.2% from last month', AdminColors.primary, theme)),
        const SizedBox(width: 24),
        Expanded(child: _buildChartCard('Daily Active Users (DAU)', '45.2k', '+12.5% vs average', AdminColors.secondary, theme)),
        const SizedBox(width: 24),
        Expanded(child: _buildChartCard('Revenue Growth', '\$242k', '+22.4% MoM', AdminColors.accent, theme)),
      ],
    );
  }

  Widget _buildChartCard(String title, String value, String sub, Color color, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: theme.textSecondary, fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(value, style: TextStyle(color: theme.textPrimary, fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(sub, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          SizedBox(
            height: 60,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [FlSpot(0, 1), FlSpot(1, 1.5), FlSpot(2, 1.2), FlSpot(3, 2), FlSpot(4, 1.8), FlSpot(5, 2.5)],
                    isCurved: true,
                    color: color,
                    barWidth: 3,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(show: true, color: color.withOpacity(0.1)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegionalDistribution(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Regional Active Users', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 32),
          _buildRegionBar('Europe', 0.85, AdminColors.primary, theme),
          const SizedBox(height: 16),
          _buildRegionBar('Southeast Asia', 0.62, AdminColors.secondary, theme),
          const SizedBox(height: 16),
          _buildRegionBar('North America', 0.45, AdminColors.accent, theme),
          const SizedBox(height: 16),
          _buildRegionBar('Others', 0.28, theme.textMuted, theme),
        ],
      ),
    );
  }

  Widget _buildRegionBar(String name, double val, Color color, AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name, style: TextStyle(color: theme.textSecondary, fontSize: 12)),
            Text('${(val * 100).toInt()}%', style: TextStyle(color: theme.textPrimary, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(value: val, backgroundColor: theme.background, valueColor: AlwaysStoppedAnimation<Color>(color), minHeight: 6),
        ),
      ],
    );
  }

  Widget _buildFeatureFunnel(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Feature Funnel Conversion', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 32),
          _buildFunnelItem('App Launch', '100%', 1.0, theme),
          _buildFunnelItem('Generate AI Plan', '42%', 0.42, theme),
          _buildFunnelItem('Save to Itinerary', '18%', 0.18, theme),
          _buildFunnelItem('Book with Partner', '3.4%', 0.034, theme),
        ],
      ),
    );
  }

  Widget _buildFunnelItem(String label, String val, double width, AppThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(label, style: TextStyle(color: theme.textSecondary, fontSize: 12))),
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                Container(height: 20, decoration: BoxDecoration(color: theme.background, borderRadius: BorderRadius.circular(4))),
                FractionallySizedBox(
                  widthFactor: width,
                  child: Container(
                    height: 20,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [AdminColors.primary.withOpacity(0.5), AdminColors.primary]),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                Positioned.fill(child: Center(child: Text(val, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialMetrics(AppThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildFinancialStat('LTV (Lifetime Value)', '\$142.50', AdminColors.primary, theme),
          _buildFinancialStat('CAC (Acquisition Cost)', '\$12.20', AdminColors.secondary, theme),
          _buildFinancialStat('Monthly Burn', '\$84k', AdminColors.error, theme),
          _buildFinancialStat('Net Profitability', '18.4%', AdminColors.accent, theme),
        ],
      ),
    );
  }

  Widget _buildFinancialStat(String label, String value, Color color, AppThemeData theme) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: theme.textMuted, fontSize: 12)),
      ],
    );
  }
}
