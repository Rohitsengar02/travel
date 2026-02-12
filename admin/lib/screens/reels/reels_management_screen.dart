import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/admin_colors.dart';

class ReelsManagementScreen extends StatelessWidget {
  const ReelsManagementScreen({super.key});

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
          Expanded(child: _buildReelsGrid(theme)),
        ],
      ),
    );
  }

  Widget _buildHeader(AppThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Manage Reels', style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Approve, reject, or feature community content', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildFilters(AppThemeData theme) {
    return Row(
      children: [
        _buildFilterTab('All Reels', true, theme),
        const SizedBox(width: 8),
        _buildFilterTab('Reported', false, theme, isAlert: true),
        const SizedBox(width: 8),
        _buildFilterTab('Sponsored', false, theme),
        const Spacer(),
        _buildActionButton(FontAwesomeIcons.magnifyingGlass, theme),
        const SizedBox(width: 12),
        _buildActionButton(FontAwesomeIcons.arrowDownWideShort, theme),
      ],
    );
  }

  Widget _buildFilterTab(String label, bool isActive, AppThemeData theme, {bool isAlert = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? AdminColors.primary.withOpacity(0.1) : theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isActive ? AdminColors.primary : theme.border),
      ),
      child: Row(
        children: [
          Text(label, style: TextStyle(color: isActive ? AdminColors.primary : theme.textSecondary, fontWeight: FontWeight.bold, fontSize: 13)),
          if (isAlert) ...[
            const SizedBox(width: 8),
            Container(width: 8, height: 8, decoration: const BoxDecoration(color: AdminColors.error, shape: BoxShape.circle)),
          ]
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: theme.border)),
      child: Icon(icon, color: theme.textSecondary, size: 16),
    );
  }

  Widget _buildReelsGrid(AppThemeData theme) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        childAspectRatio: 0.65,
      ),
      itemCount: 8,
      itemBuilder: (context, index) => _buildReelCard(index, theme),
    );
  }

  Widget _buildReelCard(int index, AppThemeData theme) {
    bool isReported = index == 1 || index == 5;
    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isReported ? AdminColors.error.withOpacity(0.5) : theme.border),
        boxShadow: [
          BoxShadow(
            color: theme.isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.05), 
            blurRadius: 10, 
            offset: const Offset(0, 5)
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-${1500000000000 + index}?w=400',
                    fit: BoxFit.cover,
                  ),
                  _buildCardOverlay(isReported),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text('@traveler_soul', style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 4),
                   Text('Exploring the hidden gems of Venice... #travel', style: TextStyle(color: theme.textSecondary, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 16),
                  _buildModActions(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardOverlay(bool isReported) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withOpacity(0.8)]),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (isReported)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AdminColors.error, borderRadius: BorderRadius.circular(8)),
                child: const Text('REPORTED', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              )
            else
              const SizedBox.shrink(),
            const Row(
              children: [
                Icon(FontAwesomeIcons.heart, color: Colors.white, size: 12),
                SizedBox(width: 4),
                Text('12.4k', style: TextStyle(color: Colors.white, fontSize: 11)),
                SizedBox(width: 12),
                Icon(FontAwesomeIcons.comment, color: Colors.white, size: 12),
                SizedBox(width: 4),
                Text('842', style: TextStyle(color: Colors.white, fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModActions() {
    return Row(
      children: [
        _buildModButton(FontAwesomeIcons.check, AdminColors.secondary),
        const SizedBox(width: 8),
        _buildModButton(FontAwesomeIcons.trash, AdminColors.error),
        const SizedBox(width: 8),
        _buildModButton(FontAwesomeIcons.volumeXmark, AdminColors.accent),
        const Spacer(),
        const Icon(FontAwesomeIcons.star, color: Colors.amber, size: 16),
      ],
    );
  }

  Widget _buildModButton(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Icon(icon, color: color, size: 12),
    );
  }
}
