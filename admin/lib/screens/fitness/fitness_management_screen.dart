import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/admin_colors.dart';

class FitnessManagementScreen extends StatefulWidget {
  const FitnessManagementScreen({super.key});

  @override
  State<FitnessManagementScreen> createState() => _FitnessManagementScreenState();
}

class _FitnessManagementScreenState extends State<FitnessManagementScreen> {
  double _maxDistance = 25.0;
  bool _fatigueAlerts = true;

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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: _buildUsageAnalytics(theme)),
              const SizedBox(width: 32),
              Expanded(flex: 1, child: _buildThresholdSettings(theme)),
            ],
          ),
          const SizedBox(height: 32),
          _buildHealthConciergeControl(theme),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Fitness Module Management', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Monitoring anonymized health trends and safety thresholds', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildUsageAnalytics(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Anonymized Activity Volume', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: theme.background, borderRadius: BorderRadius.circular(8)),
                child: Text('Last 30 Days', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 48),
          SizedBox(
            height: 300,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 1, getDrawingHorizontalLine: (value) => FlLine(color: theme.border, strokeWidth: 1)),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: [const FlSpot(0, 5), const FlSpot(4, 7), const FlSpot(8, 6), const FlSpot(12, 10), const FlSpot(16, 8), const FlSpot(20, 12)],
                    isCurved: true,
                    color: AdminColors.secondary,
                    barWidth: 4,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(show: true, color: AdminColors.secondary.withOpacity(0.05)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMetric('Avg Daily Steps', '8.4k', theme),
              _buildMetric('Calorie Burn (Avg)', '1.2k', theme),
              _buildMetric('Avg Walking Dist', '5.2km', theme),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value, AppThemeData theme) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: theme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: theme.textMuted, fontSize: 12)),
      ],
    );
  }

  Widget _buildThresholdSettings(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Safety Thresholds', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 32),
          _buildThresholdSlider('Max Walking Distance', _maxDistance, 'km', (val) => setState(() => _maxDistance = val), theme),
          Divider(color: theme.border, height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Auto-Fatigue Alerts', style: TextStyle(color: theme.textPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                    Text('Warn users when activity peaks', style: TextStyle(color: theme.textMuted, fontSize: 12)),
                  ],
                ),
              ),
              Switch(value: _fatigueAlerts, onChanged: (val) => setState(() => _fatigueAlerts = val), activeColor: AdminColors.secondary),
            ],
          ),
          const SizedBox(height: 48),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AdminColors.secondary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                const Icon(FontAwesomeIcons.circleExclamation, color: AdminColors.secondary, size: 16),
                const SizedBox(width: 12),
                Expanded(child: Text('Thresholds apply to all "Active Plan" users globally.', style: TextStyle(color: theme.textPrimary, fontSize: 11))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThresholdSlider(String label, double value, String unit, Function(double) onChanged, AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(color: theme.textPrimary, fontSize: 14)),
            Text('${value.toInt()} $unit', style: const TextStyle(color: AdminColors.secondary, fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(value: value, min: 5, max: 50, onChanged: onChanged, activeColor: AdminColors.secondary, inactiveColor: theme.background),
      ],
    );
  }

  Widget _buildHealthConciergeControl(AppThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AdminColors.secondary.withOpacity(0.1), shape: BoxShape.circle),
            child: const Icon(FontAwesomeIcons.heartPulse, color: AdminColors.secondary, size: 24),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Real-time Security Guard', style: TextStyle(color: theme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                Text('No PII (Personally Identifiable Information) or specific heart-rate data is ever stored on Planora servers.', style: TextStyle(color: theme.textMuted, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(width: 32),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: theme.border),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              foregroundColor: theme.textSecondary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Download Audit Log'),
          ),
        ],
      ),
    );
  }
}
