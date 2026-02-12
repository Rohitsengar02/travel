import 'package:flutter/material.dart';
import '../../theme/fitness_custom_theme.dart';

class FitnessSettingsScreen extends StatefulWidget {
  const FitnessSettingsScreen({super.key});

  @override
  State<FitnessSettingsScreen> createState() => _FitnessSettingsScreenState();
}

class _FitnessSettingsScreenState extends State<FitnessSettingsScreen> {
  bool _trackingEnabled = true;
  bool _mapTrackingEnabled = true;
  bool _autoPause = true;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessStyles.getBgColor(context),
      appBar: AppBar(
        backgroundColor: FitnessStyles.getBgColor(context),
        elevation: 0,
        title: Text("Fitness Settings", style: TextStyle(color: FitnessStyles.getTextColor(context))),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: FitnessStyles.getTextColor(context)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionHeader("Tracking Preferences"),
          _buildSwitchTile(
            "Enable Fitness Tracking",
            "Allow app to track your steps and activity",
            _trackingEnabled,
            (v) => setState(() => _trackingEnabled = v),
          ),
          _buildSwitchTile(
            "Live Map Tracking",
            "Show your path on map while walking",
            _mapTrackingEnabled,
            (v) => setState(() => _mapTrackingEnabled = v),
          ),
          _buildSwitchTile(
            "Auto-Pause",
            "Pause tracking when you stop moving",
            _autoPause,
            (v) => setState(() => _autoPause = v),
          ),

          const SizedBox(height: 24),
          _buildSectionHeader("Notifications & Alerts"),
          _buildSwitchTile(
            "Health Notifications",
            "Get hydration and fatigue alerts",
            _notifications,
            (v) => setState(() => _notifications = v),
          ),

          const SizedBox(height: 24),
          _buildSectionHeader("Data & Privacy"),
          _buildActionTile(
            "Manage Permissions",
            "Location, Activity, and Health Access",
            Icons.security,
            () {},
          ),
          _buildActionTile(
            "Export Fitness Data",
            "Download your activity history",
            Icons.download_rounded,
            () {},
          ),
          const SizedBox(height: 12),
          _buildActionTile(
            "Delete All Data",
            "Permanently remove all fitness records",
            Icons.delete_forever,
            () {
              _showDeleteConfirmation(context);
            },
            isDestructive: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: FitnessStyles.getTextSecondaryColor(context),
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: FitnessStyles.getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: FitnessStyles.getBorderColor(context)),
      ),
      child: SwitchListTile(
        activeColor: FitnessStyles.primaryLime,
        contentPadding: const EdgeInsets.all(12),
        title: Text(title, style: TextStyle(color: FitnessStyles.getTextColor(context), fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildActionTile(String title, String subtitle, IconData icon, VoidCallback onTap, {bool isDestructive = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: FitnessStyles.getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDestructive ? Colors.redAccent.withOpacity(0.3) : FitnessStyles.getBorderColor(context)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: (Theme.of(context).brightness == Brightness.dark ? (isDestructive ? Colors.redAccent.withOpacity(0.1) : Colors.white10) : (isDestructive ? Colors.redAccent.withOpacity(0.1) : Colors.grey.withOpacity(0.1))),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: isDestructive ? Colors.redAccent : FitnessStyles.getTextColor(context)),
      ),
      title: Text(
        title, 
        style: TextStyle(
          color: isDestructive ? Colors.redAccent : FitnessStyles.getTextColor(context), 
          fontWeight: FontWeight.bold
        )
      ),
      subtitle: Text(subtitle, style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context), fontSize: 12)),
      trailing: Icon(Icons.arrow_forward_ios, color: FitnessStyles.getTextSecondaryColor(context), size: 16),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: FitnessStyles.getCardColor(context),
        title: Text("Delete All Data?", style: TextStyle(color: FitnessStyles.getTextColor(context))),
        content: Text(
          "This action cannot be undone. All your workout history and stats will be lost.",
          style: TextStyle(color: FitnessStyles.getTextSecondaryColor(context)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Delete", style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }
}
