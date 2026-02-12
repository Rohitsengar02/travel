# Planora - App Name & Theme Toggle Setup

## Changes Made

### 1. App Name Changed to "Planora"
- Updated `lib/main.dart` - Changed app title from "AI Travel Guide" to "Planora"

### 2. Theme Toggle Functionality Added

#### Global Theme Management
- Added `ValueNotifier<ThemeMode>` in `main.dart` to manage theme state globally
- Wrapped `MaterialApp` with `ValueListenableBuilder` to react to theme changes
- Set default theme to Dark Mode

#### Theme Toggle Button on Home Page
- Added a premium glassmorphic theme toggle button in the home tab header
- Button displays:
  - 🌞 Light mode icon when in dark mode (click to switch to light)
  - 🌙 Dark mode icon when in light mode (click to switch to dark)
- Styled with neon cyan accent color matching the app's premium aesthetic
- Located next to the user profile avatar in the top-right corner

### 3. Features
- **Instant Theme Switching**: Tap the theme button to instantly switch between light and dark modes
- **Persistent State**: Theme preference is maintained throughout the app session
- **Premium Design**: The toggle button features a glassmorphic design with subtle borders and hover effects

## How to Use

1. **Launch the app** - It starts in Dark Mode by default
2. **Locate the theme button** - Top-right corner of the home screen (sun/moon icon)
3. **Tap to toggle** - Switch between light and dark themes instantly

## Technical Details

### Files Modified:
1. `lib/main.dart` - Added theme notifier and ValueListenableBuilder
2. `lib/screens/tabs/home_tab.dart` - Added theme toggle button to header

### Theme System:
- Light Theme: Uses `AppTheme.lightTheme` (Slate 50 background, clean white surfaces)
- Dark Theme: Uses `AppTheme.darkTheme` (Slate 900 background, neon accents)
- Both themes are fully defined in `lib/theme/app_theme.dart`

## Design Notes

The theme toggle button follows the app's premium dark neon aesthetic:
- Semi-transparent background with glassmorphism effect
- Neon cyan icon color (`TravelPlannerStyles.primaryCyan`)
- Smooth transitions and Material Design ripple effects
- Consistent with the overall "Planora" brand identity
