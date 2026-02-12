# 🎨 FITNESS MODULE - UI REFERENCE GUIDE

## 📱 SCREEN BREAKDOWN (Based on Reference Image)

### Screen 1: Dashboard with User Profile
**Implemented as**: Fitness Dashboard Screen
**File**: `lib/screens/fitness/fitness_dashboard_screen.dart`

**Elements**:
- ✅ User profile header with greeting
- ✅ Trip name badge
- ✅ Summary metrics cards (Steps, Distance, Calories)
- ✅ Start Tracking button
- ✅ View Fitness History button
- ✅ Gradient background
- ✅ Light/Dark mode support

**Colors Used**:
- Background: Gradient blue (#E0F2FE to #F8FAFC)
- Cards: White with shadow
- Primary button: Blue (#3B82F6)

---

### Screen 2: Fitness Permission
**Implemented as**: Fitness Permission Screen
**File**: `lib/screens/fitness/fitness_permission_screen.dart`

**Elements**:
- ✅ Permission title and description
- ✅ Location Tracking card with icon
- ✅ Motion & Fitness card with icon
- ✅ Toggle switches (shown as granted status)
- ✅ Skip button
- ✅ Allow button
- ✅ Trust message with shield icon

**Colors Used**:
- Location icon: Blue (#3B82F6)
- Motion icon: Green (#10B981)
- Allow button: Blue (#3B82F6)

---

### Screen 3: Live Tracking
**Implemented as**: Live Tracking Screen
**File**: `lib/screens/fitness/live_tracking_screen.dart`

**Elements**:
- ✅ "Live Tracking..." header
- ✅ Large steps counter (5,260)
- ✅ Distance display (3.8 km)
- ✅ Calories burned (340)
- ✅ Time elapsed (2848:33.3)
- ✅ Pause button (green circle)
- ✅ Stop button (red square)
- ✅ Real-time graph (future enhancement)
- ✅ Pulsing "TRACKING" badge

**Colors Used**:
- Steps: Blue (#3B82F6)
- Distance: Green (#10B981)
- Calories: Red/Orange (#FF6B6B)
- Pause button: Green (#10B981)
- Stop button: Red (#EF4444)

---

### Screen 4: Challenges Tab
**Future Enhancement** (Not yet implemented)
**Reference**: Shows community fitness challenges

**Planned Elements**:
- Challenge cards (Climb 50 Floors, Hill Climber, Walk 2 Trails)
- Progress bars
- Status badges (In Progress, Completed)
- Map preview
- Participant count

---

### Screen 5: Fitness History
**Implemented as**: Fitness History Screen
**File**: `lib/screens/fitness/fitness_history_screen.dart`

**Elements**:
- ✅ Trip list with thumbnails
- ✅ Date range display
- ✅ Trip zones indicator
- ✅ Steps count
- ✅ Distance (km)
- ✅ Calories burned
- ✅ Grouped by date

**Colors Used**:
- Card background: White
- Metrics: Blue, Green, Orange
- Date headers: Bold text

---

### Screen 6: Day 2 Itinerary
**Future Enhancement** (Fitness + Itinerary Integration)
**Reference**: Shows fitness difficulty per day

**Planned Elements**:
- Difficulty rating (7.2 Moderate)
- Difficulty tag (🟡 Moderate, 3.5km)
- Day schedule with activities
- Distance per activity
- Warning messages
- Suggestions

---

### Screen 7: Fitness Insights
**Future Enhancement** (AI-powered)
**Reference**: Shows AI-generated insights

**Planned Elements**:
- Total metrics (9,250 steps, 7.2 km, 504 calories)
- AI message card
- Health suggestions
- "Require" status
- Share summary button
- Call for help button
- Trip details

---

### Screen 8: Badges & Achievements
**Future Enhancement**
**Reference**: Shows earned badges

**Planned Elements**:
- Badge grid (2x3 layout)
- Badge icons (Hill Walker, 10K Steps Pro, etc.)
- Star ratings
- Badge categories
- Unlock status

---

## 🎨 DESIGN SYSTEM

### Typography
- **Font Family**: Outfit (Google Fonts)
- **Headings**: Bold, 24-32px
- **Body**: Regular, 14-16px
- **Small**: Regular, 12px

### Spacing
- **Card Padding**: 16-20px
- **Section Spacing**: 24px
- **Element Spacing**: 8-12px
- **Border Radius**: 12-16px

### Colors

#### Light Mode
```dart
Background: #F8FAFC (Slate 50)
Surface: #FFFFFF (White)
Primary: #3B82F6 (Blue)
Secondary: #10B981 (Green)
Accent: #FF6B6B (Coral)
Text Primary: #0F172A (Slate 900)
Text Secondary: #64748B (Slate 500)
```

#### Dark Mode
```dart
Background: #0F172A (Slate 900)
Surface: #1E293B (Slate 800)
Primary: #3B82F6 (Blue)
Secondary: #10B981 (Green)
Accent: #FF6B6B (Coral)
Text Primary: #FFFFFF (White)
Text Secondary: #94A3B8 (Slate 400)
```

### Shadows
```dart
Card Shadow:
  color: rgba(0, 0, 0, 0.05)
  blur: 10px
  offset: (0, 4)
```

### Gradients
```dart
Dashboard Header:
  from: primary.withOpacity(0.8)
  to: primary
  direction: topLeft to bottomRight

Background:
  Light: #E0F2FE to #F8FAFC
  Dark: #0F172A to #1E293B
  direction: topCenter to bottomCenter
```

---

## 📊 METRIC CARDS LAYOUT

### Small Metric Card (3-column)
```
┌─────────────────┐
│      Icon       │
│   (28x28px)     │
│                 │
│   5,260 steps   │ ← Bold, Large
│     Steps       │ ← Small, Gray
└─────────────────┘
```

### Large Metric Card (Full width)
```
┌─────────────────────────────┐
│          Icon               │
│        (40x40px)            │
│                             │
│          5,260              │ ← Very Large (48px)
│          Steps              │ ← Medium
└─────────────────────────────┘
```

### Session Card (History)
```
┌─────────────────────────────────────┐
│ 📷 Image  │ Mussoorie Adventure    │
│           │ Apr 20 - 22 • 3 zones  │
│           │                         │
│           │ 10,30 steps • 12.5 km   │
└─────────────────────────────────────┘
```

---

## 🎯 INTERACTIVE ELEMENTS

### Buttons

#### Primary Button (Start Tracking)
```dart
ElevatedButton(
  backgroundColor: #3B82F6
  foregroundColor: #FFFFFF
  padding: 16px vertical
  borderRadius: 12px
  fontSize: 16px
  fontWeight: bold
)
```

#### Secondary Button (View History)
```dart
OutlinedButton(
  borderColor: #3B82F6
  foregroundColor: #3B82F6
  padding: 16px vertical
  borderRadius: 12px
  fontSize: 16px
  fontWeight: bold
)
```

#### Floating Action Button (Pause/Stop)
```dart
FloatingActionButton(
  size: 56px
  elevation: 4
  backgroundColor: #10B981 (pause) or #EF4444 (stop)
  icon: 24px
)
```

---

## 🔄 ANIMATIONS

### Tracking Status Badge
```dart
FadeTransition(
  duration: 1500ms
  repeat: true
  reverse: true
  opacity: 0.5 to 1.0
)
```

### Card Entrance
```dart
SlideTransition(
  duration: 300ms
  offset: (0, 20) to (0, 0)
  curve: easeOut
)
```

### Button Press
```dart
ScaleTransition(
  duration: 100ms
  scale: 1.0 to 0.95
)
```

---

## 📐 RESPONSIVE LAYOUT

### Mobile (< 600px)
- Single column layout
- Full-width cards
- 3-column metric grid
- Bottom navigation

### Tablet (600-900px)
- 2-column layout for cards
- Larger metrics
- Side navigation (future)

### Desktop (> 900px)
- 3-column layout
- Sidebar navigation
- Larger preview cards

---

## 🎨 ICON MAPPING

### Metrics
- **Steps**: `Icons.directions_walk`
- **Distance**: `Icons.straighten`
- **Calories**: `Icons.local_fire_department`
- **Pace**: `Icons.speed`
- **Time**: `Icons.timer`

### Actions
- **Start**: `Icons.play_arrow`
- **Pause**: `Icons.pause`
- **Stop**: `Icons.stop`
- **Resume**: `Icons.play_arrow`
- **History**: `Icons.history`

### Status
- **Tracking**: `Icons.circle` (pulsing)
- **Paused**: `Icons.pause_circle_filled`
- **Completed**: `Icons.check_circle`

### Permissions
- **Location**: `Icons.location_on`
- **Motion**: `Icons.directions_walk`
- **Security**: `Icons.shield_outlined`

---

## 🌈 DIFFICULTY LEVEL INDICATORS

### Light 🟢
```dart
Color: #10B981 (Green)
Icon: 🟢
Label: "Light"
Criteria: < 3 km
```

### Moderate 🟡
```dart
Color: #F59E0B (Orange)
Icon: 🟡
Label: "Moderate"
Criteria: 3-8 km
```

### Heavy 🔴
```dart
Color: #EF4444 (Red)
Icon: 🔴
Label: "Heavy"
Criteria: > 8 km
```

---

## 📱 STATUS BADGES

### Live Tracking
```
┌──────────────┐
│ ● TRACKING   │ ← Pulsing green dot
└──────────────┘
Color: #10B981
Animation: Fade in/out
```

### Paused
```
┌──────────────┐
│ ⏸ PAUSED     │
└──────────────┘
Color: #F59E0B
```

### Trip Badge
```
┌──────────────────┐
│ #MussoorieAdv    │
└──────────────────┘
Background: rgba(255,255,255,0.2)
Text: White
```

---

## ✨ SPECIAL EFFECTS

### Glassmorphism (Future)
```dart
backdrop-filter: blur(10px)
background: rgba(255, 255, 255, 0.1)
border: 1px solid rgba(255, 255, 255, 0.2)
```

### Shimmer Loading
```dart
Shimmer.fromColors(
  baseColor: Colors.grey[300]
  highlightColor: Colors.grey[100]
  period: 1500ms
)
```

### Gradient Overlay
```dart
LinearGradient(
  begin: Alignment.topCenter
  end: Alignment.bottomCenter
  colors: [
    Colors.transparent,
    Colors.black.withOpacity(0.7)
  ]
)
```

---

## 🎯 IMPLEMENTATION STATUS

### ✅ Fully Implemented
- Permission Screen
- Dashboard Screen
- Live Tracking Screen
- History Screen
- Metric Cards
- Status Badges
- Light/Dark Mode
- Animations

### 🚧 Partially Implemented
- GPS Route Map (service ready, UI pending)
- Charts (package added, UI pending)

### 📋 Planned
- Challenges Tab
- Day-wise Analysis
- AI Insights
- Badges & Achievements
- Itinerary Integration

---

## 📸 SCREENSHOT COMPARISON

### Reference Image Features → Implementation

1. **Dashboard Header** ✅
   - User greeting → Implemented
   - Trip badge → Implemented
   - Gradient background → Implemented

2. **Metric Cards** ✅
   - 3-column layout → Implemented
   - Icons → Implemented
   - Values → Implemented

3. **Live Tracking** ✅
   - Large step counter → Implemented
   - Real-time metrics → Implemented
   - Control buttons → Implemented

4. **History List** ✅
   - Session cards → Implemented
   - Date grouping → Implemented
   - Metrics display → Implemented

---

**Last Updated**: 2026-02-05
**Design Version**: 1.0
**Status**: Core UI Complete ✅
