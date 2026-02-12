import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class AIConfigScreen extends StatefulWidget {
  const AIConfigScreen({super.key});

  @override
  State<AIConfigScreen> createState() => _AIConfigScreenState();
}

class _AIConfigScreenState extends State<AIConfigScreen> {
  bool _aiActive = true;
  double _budgetWeight = 0.6;
  double _distanceWeight = 0.4;
  String _selectedModel = 'GPT-4o Premium';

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
          _buildEngineStatus(theme),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: _buildModelHeuristics(theme)),
              const SizedBox(width: 24),
              Expanded(flex: 1, child: _buildPromptTemplates(theme)),
            ],
          ),
          const SizedBox(height: 24),
          _buildAdvancedSettings(theme),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('AI Plan Configuration', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Configure the heuristic engine and recommendation logic', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildEngineStatus(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AdminColors.primary.withOpacity(0.1), shape: BoxShape.circle),
            child: const Icon(FontAwesomeIcons.brain, color: AdminColors.primary, size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Core Generation Engine', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                const Text('Status: Operational • Version 2.4.0-stable', style: TextStyle(color: AdminColors.secondary, fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Switch(
            value: _aiActive,
            onChanged: (val) => setState(() => _aiActive = val),
            activeColor: AdminColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildModelHeuristics(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Engine Heuristics', style: TextStyle(color: theme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          _buildSliderSetting('Budget Strictness', _budgetWeight, (val) => setState(() => _budgetWeight = val), theme),
          Divider(color: theme.border, height: 40),
          _buildSliderSetting('Distance Optimization', _distanceWeight, (val) => setState(() => _distanceWeight = val), theme),
          Divider(color: theme.border, height: 40),
          Text('Model Recommendation Strategy', style: TextStyle(color: theme.textSecondary, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildModelSelector(theme),
        ],
      ),
    );
  }

  Widget _buildSliderSetting(String label, double value, Function(double) onChanged, AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(color: theme.textPrimary, fontSize: 14)),
            Text('${(value * 100).toInt()}%', style: const TextStyle(color: AdminColors.primary, fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          value: value,
          onChanged: onChanged,
          activeColor: AdminColors.primary,
          inactiveColor: theme.background,
        ),
      ],
    );
  }

  Widget _buildModelSelector(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: theme.background, borderRadius: BorderRadius.circular(12)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedModel,
          dropdownColor: theme.surface,
          isExpanded: true,
          items: ['GPT-4o Premium', 'Claude 3.5 Sonnet', 'Gemini 1.5 Pro']
              .map((e) => DropdownMenuItem(value: e, child: Text(e, style: TextStyle(color: theme.textPrimary, fontSize: 14))))
              .toList(),
          onChanged: (val) => setState(() => _selectedModel = val!),
        ),
      ),
    );
  }

  Widget _buildPromptTemplates(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Prompt Templates', style: TextStyle(color: theme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          _buildTemplateItem('Summer Itinerary V2', 'Active', theme),
          const SizedBox(height: 12),
          _buildTemplateItem('Budget Backpacking', 'Paused', theme),
          const SizedBox(height: 12),
          _buildTemplateItem('Luxury Resort Guide', 'Draft', theme),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.background,
              foregroundColor: theme.textPrimary,
              minimumSize: const Size(double.infinity, 45),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('View All Templates', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateItem(String name, String status, AppThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name, style: TextStyle(color: theme.textSecondary, fontSize: 13)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: theme.background, borderRadius: BorderRadius.circular(6)),
          child: Text(status, style: TextStyle(color: theme.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildAdvancedSettings(AppThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: theme.border)),
      child: Row(
        children: [
          const Icon(FontAwesomeIcons.circleInfo, color: AdminColors.accent, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Increasing budget weight beyond 80% may result in more repetitive itineraries. It is recommended to keep it between 40-70% for optimal creative variance.',
              style: TextStyle(color: theme.textSecondary, fontSize: 12, height: 1.5),
            ),
          ),
          const SizedBox(width: 24),
          TextButton(onPressed: () {}, child: const Text('Documentation')),
        ],
      ),
    );
  }
}
