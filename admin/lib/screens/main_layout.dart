import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../theme/admin_colors.dart';
import '../theme/theme_service.dart';
import 'dashboard/overview_screen.dart';
import 'users/user_management_screen.dart';
import 'reels/reels_management_screen.dart';
import 'ads/ads_management_screen.dart';
import 'community/community_management_screen.dart';
import 'ai/ai_config_screen.dart';
import 'fitness/fitness_management_screen.dart';
import 'moderation/reports_moderation_screen.dart';
import 'cms/cms_screen.dart';
import 'analytics/analytics_screen.dart';
import 'settings/feature_settings_screen.dart';
import 'security/roles_permissions_screen.dart';
import 'security/activity_logs_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const OverviewScreen(),
    const UserManagementScreen(),
    const ReelsManagementScreen(),
    const AdsManagementScreen(),
    const CommunityManagementScreen(),
    const AIConfigScreen(),
    const FitnessManagementScreen(),
    const ReportsModerationScreen(),
    const CMSScreen(),
    const AnalyticsScreen(),
    const FeatureSettingsScreen(),
    const RolesPermissionsScreen(),
    const ActivityLogsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDarkMode;
    final theme = AdminColors.of(context);

    return Scaffold(
      backgroundColor: theme.background,
      body: Row(
        children: [
          // Sidebar
          _buildSidebar(isDark, theme),
          
          // Main Content
          Expanded(
            child: Column(
              children: [
                _buildTopBar(isDark, theme),
                Expanded(child: _screens[_selectedIndex]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(bool isDark, AppThemeData theme) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: BoxDecoration(
        color: theme.surface,
        border: Border(bottom: BorderSide(color: theme.border, width: 1)),
      ),
      child: Row(
        children: [
          Text(
            _getScreenTitle(),
            style: TextStyle(
              color: theme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          // Profile in Top Bar (Standard Admin Pattern)
          _buildTopBarProfile(isDark, theme),
        ],
      ),
    );
  }

  String _getScreenTitle() {
    switch (_selectedIndex) {
      case 0: return 'Dashboard Overview';
      case 1: return 'User Management';
      case 2: return 'Reels Hub';
      case 3: return 'Ads & Sponsored Content';
      case 4: return 'Community Hub';
      case 5: return 'AI Engine Configuration';
      case 6: return 'Fitness Module Settings';
      case 7: return 'Moderation Reports';
      case 8: return 'Content Management';
      case 9: return 'Platform Analytics';
      case 10: return 'Feature Toggles';
      case 11: return 'Roles & Permissions';
      case 12: return 'Security Audit Logs';
      default: return 'Planora Admin';
    }
  }

  Widget _buildTopBarProfile(bool isDark, AppThemeData theme) {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Rohit Sengar',
              style: TextStyle(color: theme.textPrimary, fontSize: 13, fontWeight: FontWeight.bold),
            ),
            Text(
              'Super Admin',
              style: TextStyle(color: theme.textMuted, fontSize: 11),
            ),
          ],
        ),
        const SizedBox(width: 16),
        const CircleAvatar(
          radius: 18,
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=admin_rohit'),
        ),
        const SizedBox(width: 12),
        IconButton(
          onPressed: () {},
          icon: Icon(FontAwesomeIcons.rightFromBracket, size: 14, color: theme.isDark ? Colors.white60 : Colors.black45),
        ),
      ],
    );
  }

  Widget _buildSidebar(bool isDark, AppThemeData theme) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: theme.surface,
        border: Border(right: BorderSide(color: theme.border, width: 1)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 32),
          _buildLogo(isDark, theme),
          const SizedBox(height: 32),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildSectionHeader('CORE', theme),
                _buildNavItem(0, 'Dashboard', FontAwesomeIcons.chartPie, theme),
                _buildNavItem(1, 'Users', FontAwesomeIcons.users, theme),
                _buildNavItem(2, 'Reels', FontAwesomeIcons.photoFilm, theme),
                _buildNavItem(3, 'Ads & Content', FontAwesomeIcons.rectangleAd, theme),
                _buildNavItem(4, 'Community', FontAwesomeIcons.peopleGroup, theme),
                
                _buildSectionHeader('ENGINE', theme),
                _buildNavItem(5, 'AI Plans', FontAwesomeIcons.robot, theme),
                _buildNavItem(6, 'Fitness', FontAwesomeIcons.heartPulse, theme),
                
                _buildSectionHeader('MANAGEMENT', theme),
                _buildNavItem(7, 'Reports', FontAwesomeIcons.shieldHalved, theme),
                _buildNavItem(8, 'App CMS', FontAwesomeIcons.fileLines, theme),
                _buildNavItem(9, 'Analytics', FontAwesomeIcons.chartLine, theme),
                
                _buildSectionHeader('SYSTEM', theme),
                _buildNavItem(10, 'Toggles', FontAwesomeIcons.sliders, theme),
                _buildNavItem(11, 'Permissions', FontAwesomeIcons.userShield, theme),
                _buildNavItem(12, 'Security Logs', FontAwesomeIcons.listCheck, theme),
                const SizedBox(height: 20),
              ],
            ),
          ),
          // MODAL THEME SELECTOR - EXTREMELY VISIBLE
          _buildThemeSelector(isDark, theme),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildThemeSelector(bool isDark, AppThemeData theme) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.background : Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'APPEARANCE',
            style: TextStyle(
              color: theme.textMuted,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildThemeOption(true, 'Dark', FontAwesomeIcons.solidMoon, isDark, theme),
              const SizedBox(width: 8),
              _buildThemeOption(false, 'Light', FontAwesomeIcons.solidSun, isDark, theme),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption(bool dark, String label, IconData icon, bool currentIsDark, AppThemeData theme) {
    bool isSelected = dark == currentIsDark;
    return Expanded(
      child: InkWell(
        onTap: () {
          if (dark != currentIsDark) {
            context.read<ThemeService>().toggleTheme();
          }
        },
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AdminColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isSelected ? AdminColors.primary : theme.border),
            boxShadow: isSelected ? [
              BoxShadow(
                color: AdminColors.primary.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              )
            ] : null,
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 14,
                color: isSelected ? Colors.white : theme.textSecondary,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : theme.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, AppThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 24, bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          color: theme.textMuted,
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildLogo(bool isDark, AppThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: AdminColors.primaryGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(FontAwesomeIcons.bolt, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Text(
            'PLANORA',
            style: TextStyle(
              color: theme.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String label, IconData icon, AppThemeData theme) {
    bool isSelected = _selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: InkWell(
        onTap: () => setState(() => _selectedIndex = index),
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AdminColors.primary.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 16,
                color: isSelected ? AdminColors.primary : theme.textSecondary,
              ),
              const SizedBox(width: 16),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? theme.textPrimary : theme.textSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                Container(
                  width: 4,
                  height: 4,
                  decoration: const BoxDecoration(
                    color: AdminColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}
