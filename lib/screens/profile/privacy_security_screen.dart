
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacySecurityScreen extends StatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  State<PrivacySecurityScreen> createState() => _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends State<PrivacySecurityScreen> {
  final Map<String, bool> _privacySettings = {
    'Location Sharing': true,
    'Fitness Tracking': true,
    'Friend Discovery': false,
    'Show Online Status': true,
    'Show Trip History': false,
  };
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy & Security"),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Privacy Controls",
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Manage your privacy and data security",
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
          
          _buildSection(
            context,
            "Data Sharing",
            [
              _buildPrivacyToggle('Location Sharing', Icons.location_on, 'Share your location with friends'),
              _buildPrivacyToggle('Fitness Tracking', Icons.directions_run, 'Track and share fitness data'),
              _buildPrivacyToggle('Show Trip History', Icons.history, 'Make your trips visible to others'),
            ],
          ),
          
          _buildSection(
            context,
            "Visibility",
            [
              _buildPrivacyToggle('Friend Discovery', Icons.person_search, 'Let others find you'),
              _buildPrivacyToggle('Show Online Status', Icons.online_prediction, 'Show when you\'re active'),
            ],
          ),
          
          _buildSection(
            context,
            "Account Security",
            [
              _buildActionItem(context, 'Change Password', Icons.lock_outline, () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Password change - Coming soon")),
                );
              }),
              _buildActionItem(context, 'Two-Factor Authentication', Icons.security, () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("2FA setup - Coming soon")),
                );
              }),
              _buildActionItem(context, 'Blocked Users', Icons.block, () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Blocked users - Coming soon")),
                );
              }),
            ],
          ),
          
          _buildSection(
            context,
            "Data Management",
            [
              _buildActionItem(context, 'Download My Data', Icons.download, () {
                _showConfirmDialog(context, 'Download Data', 'Request a copy of your data?');
              }),
              _buildActionItem(context, 'Delete Account', Icons.delete_forever, () {
                _showDeleteAccountDialog(context);
              }, isDestructive: true),
            ],
          ),
          
          const SizedBox(height: 80),
        ],
      ),
    );
  }
  
  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
        ),
        ...children,
        const Divider(height: 32),
      ],
    );
  }
  
  Widget _buildPrivacyToggle(String title, IconData icon, String subtitle) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      value: _privacySettings[title] ?? false,
      onChanged: (value) {
        setState(() => _privacySettings[title] = value);
      },
      secondary: Icon(icon, color: Theme.of(context).colorScheme.primary),
    );
  }
  
  Widget _buildActionItem(BuildContext context, String title, IconData icon, VoidCallback onTap, {bool isDestructive = false}) {
    return ListTile(
      leading: Icon(icon, color: isDestructive ? Colors.red : Theme.of(context).colorScheme.primary),
      title: Text(title, style: TextStyle(color: isDestructive ? Colors.red : null)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
  
  void _showConfirmDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Processing your request...")),
              );
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }
  
  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Account?"),
        content: const Text("This action cannot be undone. All your data will be permanently deleted."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Account deletion requested")),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
}
