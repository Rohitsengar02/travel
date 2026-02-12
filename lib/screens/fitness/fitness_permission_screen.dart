
import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';

class FitnessPermissionScreen extends StatefulWidget {
  const FitnessPermissionScreen({super.key});

  @override
  State<FitnessPermissionScreen> createState() => _FitnessPermissionScreenState();
}

class _FitnessPermissionScreenState extends State<FitnessPermissionScreen> {
  bool _locationEnabled = true;
  bool _motionEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                   IconButton(
                    icon: Icon(Icons.arrow_back, color: FitnessStyles.getTextColor(context)),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: FitnessStyles.primaryLime.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.verified_user_outlined, size: 60, color: FitnessStyles.primaryLime),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      "Trust & Safety First",
                      style: FitnessStyles.headline(context).copyWith(fontSize: 32),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Your fitness data stays on your device and is only used to provide travel insights. You are in control.",
                      style: FitnessStyles.body(context).copyWith(fontSize: 16, height: 1.6),
                    ),
                    const SizedBox(height: 40),
                    _buildPermissionCard(
                      "Location Access",
                      "Used to map your walking routes during trips.",
                      Icons.location_on_rounded,
                      _locationEnabled,
                      (val) => setState(() => _locationEnabled = val),
                    ),
                    const SizedBox(height: 20),
                    _buildPermissionCard(
                      "Physical Activity",
                      "Used to count steps and estimate calories.",
                      Icons.directions_run_rounded,
                      _motionEnabled,
                      (val) => setState(() => _motionEnabled = val),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Logic to request permissions
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Permissions Updated")),
                    );
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: FitnessStyles.primaryLime,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text("Save Preferences", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Skip for Now", style: TextStyle(color: FitnessStyles.textGrey)),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionCard(String title, String subtitle, IconData icon, bool value, Function(bool) onChanged) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: FitnessStyles.cardDecoration(context),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: FitnessStyles.getTextColor(context)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: FitnessStyles.getTextColor(context), fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: FitnessStyles.textGrey, fontSize: 12)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: FitnessStyles.primaryLime,
            activeTrackColor: FitnessStyles.primaryLime.withOpacity(0.3),
            inactiveTrackColor: Colors.white10,
          ),
        ],
      ),
    );
  }
}
