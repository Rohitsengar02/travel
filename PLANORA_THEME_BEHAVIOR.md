# Planora - Theme Toggle Behavior

## How the Theme System Works

### 🎨 Theme Toggle Button
The theme toggle button in the top-right corner of the home screen controls the **global app theme** for screens that support both light and dark modes.

### 🌓 Theme Behavior by Screen

#### Screens That ALWAYS Stay Dark (Premium Neon Aesthetic):
These screens maintain the premium dark neon aesthetic regardless of the theme toggle:

1. **Home Tab** - The main home screen with travel recommendations
2. **AI Trip Planner Input Page** - The trip planning form with glassmorphic cards
3. **AI Trip Planner Result Page** - The generated itinerary display

These screens are wrapped with `Theme(data: AppTheme.darkTheme)` to force dark mode because they're specifically designed with:
- Dark navy background (#0A0F1D)
- Neon cyan accents
- Glassmorphic effects
- Premium dark aesthetic

#### Screens That Respect Theme Toggle:
Other screens in the app (like settings, profile, community, etc.) will switch between light and dark themes when you tap the toggle button.

### 🔧 Technical Implementation

**Forced Dark Theme Screens:**
```dart
@override
Widget build(BuildContext context) {
  return Theme(
    data: AppTheme.darkTheme,  // Force dark theme
    child: Scaffold(
      backgroundColor: TravelPlannerStyles.bgDark,
      // ... rest of the widget
    ),
  );
}
```

**Theme-Aware Screens:**
```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    // Uses global theme from themeModeNotifier
    // ... rest of the widget
  );
}
```

### 💡 Why This Design?

The premium dark neon aesthetic with glassmorphism, gradients, and cyan accents is specifically designed for dark backgrounds. Forcing these screens to stay dark ensures:

1. **Visual Consistency** - The premium aesthetic remains intact
2. **Brand Identity** - Planora's signature look is preserved
3. **User Experience** - No jarring transitions on core planning screens
4. **Design Integrity** - Glassmorphic effects work best on dark backgrounds

### 🎯 User Experience

- **Home Screen**: Always dark with premium neon aesthetic
- **AI Trip Planner**: Always dark with glassmorphic cards
- **Other Screens**: Toggle between light/dark as needed
- **Theme Button**: Shows sun (☀️) in dark mode, moon (🌙) in light mode

This gives you the best of both worlds - a stunning premium dark experience for the core travel planning features, while allowing flexibility for other parts of the app!
