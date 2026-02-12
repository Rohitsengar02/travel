import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class RolesPermissionsScreen extends StatelessWidget {
  const RolesPermissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AdminColors.of(context);
    
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(theme),
          const SizedBox(height: 32),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildPermissionsMatrix(theme)),
                const SizedBox(width: 32),
                Expanded(flex: 2, child: _buildRolesList(theme)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Roles & Permissions', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Define access levels for administrative personnel', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildPermissionsMatrix(AppThemeData theme) {
    return Container(
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Permission Matrix', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          Divider(color: theme.border, height: 1),
          Expanded(
            child: ListView(
              children: [
                _buildPermissionRow('Manage Users', true, theme),
                _buildPermissionRow('Edit AI Engine', false, theme),
                _buildPermissionRow('Moderate Reels', true, theme),
                _buildPermissionRow('Financial Data Access', false, theme),
                _buildPermissionRow('System Config Change', false, theme),
                _buildPermissionRow('Audit Log Viewing', true, theme),
                _buildPermissionRow('CMS Content Edit', true, theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionRow(String label, bool active, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(color: active ? AdminColors.primary.withOpacity(0.05) : Colors.transparent, border: Border(bottom: BorderSide(color: theme.border))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.w600)),
              Text(active ? 'Access Granted' : 'Restricted', style: TextStyle(color: active ? AdminColors.secondary : theme.textMuted, fontSize: 12)),
            ],
          ),
          Switch(value: active, onChanged: (val) {}, activeColor: AdminColors.primary),
        ],
      ),
    );
  }

  Widget _buildRolesList(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Admin Roles', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 32),
          _buildRoleCard('Super Admin', 'Full system control', FontAwesomeIcons.userShield, AdminColors.primary, theme),
          const SizedBox(height: 16),
          _buildRoleCard('Moderator', 'Content & user management', FontAwesomeIcons.shieldHalved, AdminColors.secondary, theme),
          const SizedBox(height: 16),
          _buildRoleCard('Advertiser', 'Ad campaign access', FontAwesomeIcons.rectangleAd, AdminColors.accent, theme),
          const SizedBox(height: 16),
          _buildRoleCard('Content Manager', 'CMS and App updates', FontAwesomeIcons.fileLines, Colors.orange, theme),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AdminColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Add Custom Role', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleCard(String title, String desc, IconData icon, Color color, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: theme.background, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold, fontSize: 14)),
              Text(desc, style: TextStyle(color: theme.textMuted, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
