import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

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
          _buildFilters(theme),
          const SizedBox(height: 24),
          Expanded(child: _buildUserTable(theme)),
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
            Text('User Management', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
            Text('Manage and monitor all platform users', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(FontAwesomeIcons.plus, size: 14),
          label: const Text('Add User'),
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

  Widget _buildFilters(AppThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            style: TextStyle(color: theme.textPrimary),
            decoration: InputDecoration(
              hintText: 'Search by name, email, or ID...',
              hintStyle: TextStyle(color: theme.textMuted),
              prefixIcon: Icon(FontAwesomeIcons.magnifyingGlass, color: theme.textMuted, size: 16),
              filled: true,
              fillColor: theme.surface,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        const SizedBox(width: 16),
        _buildFilterButton('Status', FontAwesomeIcons.sliders, theme),
        const SizedBox(width: 16),
        _buildFilterButton('Export', FontAwesomeIcons.fileExport, theme),
      ],
    );
  }

  Widget _buildFilterButton(String label, IconData icon, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: theme.textSecondary, size: 14),
          const SizedBox(width: 12),
          Text(label, style: TextStyle(color: theme.textPrimary, fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildUserTable(AppThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        children: [
          _buildTableHeader(theme),
          Divider(color: theme.border, height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: 10,
              separatorBuilder: (context, index) => Divider(color: theme.border, height: 1),
              itemBuilder: (context, index) => _buildUserRow(index, theme),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader(AppThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text('User', style: TextStyle(color: theme.textSecondary, fontWeight: FontWeight.bold))),
          Expanded(flex: 2, child: Text('Status', style: TextStyle(color: theme.textSecondary, fontWeight: FontWeight.bold))),
          Expanded(flex: 2, child: Text('Role', style: TextStyle(color: theme.textSecondary, fontWeight: FontWeight.bold))),
          Expanded(flex: 2, child: Text('Last Active', style: TextStyle(color: theme.textSecondary, fontWeight: FontWeight.bold))),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildUserRow(int index, AppThemeData theme) {
    final names = ['Alex Rivera', 'Sarah Jenkins', 'Marcus Chen', 'Emma Wilson', 'David Park'];
    final roles = ['Creator', 'User', 'Moderator', 'Traveler', 'Admin'];
    final statuses = ['Active', 'Suspended', 'Pending', 'Inactive'];
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=$index'),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(names[index % 5], style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.w600)),
                    Text('user$index@planora.com', style: TextStyle(color: theme.textMuted, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: _buildStatusBadge(statuses[index % 4]),
          ),
          Expanded(
            flex: 2,
            child: Text(roles[index % 5], style: TextStyle(color: theme.textSecondary)),
          ),
          Expanded(
            flex: 2,
            child: Text('2 hours ago', style: TextStyle(color: theme.textSecondary)),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(FontAwesomeIcons.ellipsisVertical, color: theme.textMuted, size: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    switch (status) {
      case 'Active': color = AdminColors.secondary; break;
      case 'Suspended': color = AdminColors.error; break;
      case 'Pending': color = Colors.orange; break;
      default: color = AdminColors.secondary.withOpacity(0.5);
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }
}
