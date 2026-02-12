import 'package:flutter/material.dart';
import '../../theme/travel_planner_theme.dart';

class PlannerSettingsScreen extends StatefulWidget {
  const PlannerSettingsScreen({super.key});

  @override
  State<PlannerSettingsScreen> createState() => _PlannerSettingsScreenState();
}

class _PlannerSettingsScreenState extends State<PlannerSettingsScreen> {
  bool _offlineMode = false;
  bool _localNav = true;
  String _units = 'Metric (km)';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TravelPlannerStyles.bgDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Settings', style: TextStyle(fontSize: 16)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Connectivity'),
            _buildSettingToggle('Offline Mode', 'Download maps for offline use', _offlineMode, (v) => setState(() => _offlineMode = v)),
            _buildSettingToggle('Local Navigation', 'Use device sensor for better accuracy', _localNav, (v) => setState(() => _localNav = v)),
            const SizedBox(height: 48),
            _buildSectionHeader('AI Travel DNA'),
            _buildDNASection(),
            const SizedBox(height: 48),
            _buildSectionHeader('Preferences'),
            _buildSettingRow('Distance Units', _units, Icons.straighten_outlined, () {}),
            _buildSettingRow('Voice Guidance', 'Natural (English)', Icons.record_voice_over_outlined, () {}),
            const SizedBox(height: 60),
            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text('Clear AI-Learned Data', style: TextStyle(color: Colors.white30, fontSize: 13, decoration: TextDecoration.underline)),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
    );
  }

  Widget _buildSettingToggle(String title, String subtitle, bool val, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: TravelPlannerStyles.glassCard(
        child: SwitchListTile(
          value: val,
          onChanged: onChanged,
          activeColor: TravelPlannerStyles.primaryCyan,
          title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          subtitle: Text(subtitle, style: TravelPlannerStyles.body(11)),
        ),
      ),
    );
  }

  Widget _buildSettingRow(String title, String val, IconData icon, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: TravelPlannerStyles.glassCard(
        child: ListTile(
          onTap: onTap,
          leading: Icon(icon, color: TravelPlannerStyles.textGrey, size: 20),
          title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(val, style: const TextStyle(color: TravelPlannerStyles.textGrey, fontSize: 13)),
              const Icon(Icons.chevron_right, color: Colors.white30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDNASection() {
    return TravelPlannerStyles.glassCard(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // DNA Glow Animation Placeholder
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [TravelPlannerStyles.primaryCyan.withOpacity(0.05), TravelPlannerStyles.accentBlue.withOpacity(0.1)],
                ),
              ),
              child: Stack(
                children: [
                   Center(
                    child: Icon(Icons.waves, color: TravelPlannerStyles.primaryCyan.withOpacity(0.3), size: 100),
                  ),
                  Positioned(
                    bottom: 15,
                    left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('AI Travel DNA', style: TextStyle(color: TravelPlannerStyles.primaryCyan, fontWeight: FontWeight.bold, fontSize: 10)),
                        Text('Your Travel Style', style: TravelPlannerStyles.title(16)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Your health data based on your real-world movement and selection patterns.',
              style: TextStyle(color: Colors.white30, fontSize: 11),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildDNATag('Private Exploring', true),
                _buildDNATag('Fast Paced', false),
                _buildDNATag('Local Focus', true),
                _buildDNATag('Party Animal', false),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: TravelPlannerStyles.primaryCyan.withOpacity(0.1),
                  foregroundColor: TravelPlannerStyles.primaryCyan,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: TravelPlannerStyles.primaryCyan),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text('Recalibrate AI Profile', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDNATag(String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: active ? TravelPlannerStyles.primaryCyan.withOpacity(0.1) : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: active ? TravelPlannerStyles.primaryCyan.withOpacity(0.3) : Colors.transparent),
      ),
      child: Text(label, style: TextStyle(color: active ? TravelPlannerStyles.primaryCyan : Colors.white30, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }
}
