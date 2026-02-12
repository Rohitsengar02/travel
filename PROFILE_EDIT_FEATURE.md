# Profile Edit Feature - Implementation Guide

## Overview
This document describes the implementation of the profile editing feature that allows users to update their profile picture, banner/cover photo, and personal information.

## Features Implemented

### 1. **Edit Profile Screen** (`edit_profile_screen.dart`)
A comprehensive profile editing interface with the following capabilities:

#### Image Management
- **Profile Picture Upload**: Users can update their profile avatar
- **Banner/Cover Photo Upload**: Users can update their profile banner/cover image
- **Multiple Image Sources**: 
  - Take a photo using the camera
  - Choose from gallery
  - Remove existing photo

#### Editable Fields
- **Full Name**: User's display name
- **Bio**: Short description about the user
- **Location**: User's current location

#### User Experience Features
- **Image Preview**: Real-time preview of selected images
- **Form Validation**: Ensures all required fields are filled
- **Loading States**: Visual feedback during save operations
- **Success Feedback**: Confirmation message after successful update
- **Responsive Design**: Works in both light and dark modes

## File Structure

```
lib/
├── screens/
│   └── profile/
│       ├── profile_screen.dart          # Main profile view (updated)
│       └── edit_profile_screen.dart     # New edit profile screen
└── models/
    └── user_profile.dart                # User profile data model
```

## Implementation Details

### 1. Profile Screen Updates (`profile_screen.dart`)

**Changes Made:**
- Added import for `edit_profile_screen.dart`
- Updated the edit button in the app bar to navigate to `EditProfileScreen`
- Passes the current `mockUserProfile` to the edit screen

**Code Location:**
- Import added at line 15
- Navigation logic updated at lines 160-170

### 2. Edit Profile Screen (`edit_profile_screen.dart`)

**Key Components:**

#### State Management
```dart
- _profileImage: File?          // Selected profile image
- _bannerImage: File?            // Selected banner image
- _profileImageUrl: String?      // Fallback network URL for profile
- _bannerImageUrl: String?       // Fallback network URL for banner
- _isLoading: bool               // Loading state for save operation
```

#### Image Picker Integration
```dart
Future<void> _pickImage(ImageSource source, bool isProfile)
```
- Uses `image_picker` package (already in pubspec.yaml)
- Supports both camera and gallery
- Optimizes images with quality settings
- Different max dimensions for profile (500x500) vs banner (1200x800)

#### Image Source Dialog
```dart
void _showImageSourceDialog(bool isProfile)
```
- Modal bottom sheet with options:
  - Take Photo (Camera)
  - Choose from Gallery
  - Remove Photo (if image exists)
- Beautiful, modern UI with icons
- Separate dialogs for profile and banner images

#### Form Validation
```dart
final _formKey = GlobalKey<FormState>()
```
- Validates all required fields
- Shows error messages for empty fields
- Prevents submission if validation fails

#### Save Functionality
```dart
Future<void> _saveProfile()
```
- Validates form before saving
- Shows loading indicator
- Simulates API call (2-second delay)
- Shows success message
- Returns to profile screen

### 3. UI/UX Design

#### Layout Structure
1. **App Bar with Banner**
   - Expandable header (220px)
   - Banner image with gradient overlay
   - "Edit Cover" button overlay
   - Pinned app bar on scroll

2. **Profile Picture Section**
   - Centered circular avatar (120px diameter)
   - White border matching background
   - Camera icon button for editing
   - Elevated shadow effect

3. **Form Section**
   - Clean, modern text fields
   - Icon prefixes for visual clarity
   - Rounded corners (16px)
   - Proper spacing and padding
   - Dark mode support

4. **Save Button**
   - Full-width primary button
   - Loading state with spinner
   - Disabled state during loading
   - 56px height for easy tapping

#### Color Scheme
- **Light Mode**: 
  - Background: `#F8FAFC`
  - Cards: White
  - Text: Black87
  
- **Dark Mode**:
  - Background: `#0F172A`
  - Cards: `#1E293B`
  - Text: White

#### Typography
- Uses Google Fonts (Outfit)
- Clear hierarchy with font sizes
- Bold headings for emphasis

## Dependencies Used

All required dependencies are already in `pubspec.yaml`:

```yaml
dependencies:
  image_picker: ^1.2.1           # For selecting images
  google_fonts: ^8.0.0           # For typography
  cached_network_image: ^3.4.1   # For network images (existing)
```

## How to Use

### For Users:
1. Navigate to the Profile screen
2. Tap the edit icon (✏️) in the top-right corner
3. Update profile picture:
   - Tap the camera icon on the avatar
   - Choose camera or gallery
   - Select/capture image
4. Update banner photo:
   - Tap "Edit Cover" button
   - Choose camera or gallery
   - Select/capture image
5. Edit text fields (name, bio, location)
6. Tap "Save Changes" button
7. Wait for confirmation message

### For Developers:

#### To integrate with real backend:

1. **Update the save function** in `edit_profile_screen.dart`:

```dart
Future<void> _saveProfile() async {
  if (!_formKey.currentState!.validate()) {
    return;
  }

  setState(() {
    _isLoading = true;
  });

  try {
    // Upload images to storage (e.g., Firebase Storage, AWS S3)
    String? newProfileUrl;
    String? newBannerUrl;
    
    if (_profileImage != null) {
      newProfileUrl = await uploadImageToStorage(_profileImage!);
    }
    
    if (_bannerImage != null) {
      newBannerUrl = await uploadImageToStorage(_bannerImage!);
    }

    // Update user profile in database
    await updateUserProfile(
      name: _nameController.text,
      bio: _bioController.text,
      location: _locationController.text,
      avatarUrl: newProfileUrl ?? _profileImageUrl,
      bannerUrl: newBannerUrl ?? _bannerImageUrl,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context, true); // Return true to indicate success
    }
  } catch (e) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error updating profile: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  } finally {
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }
}
```

2. **Add state management** (optional but recommended):
   - Use Provider, Riverpod, or Bloc for state management
   - Update profile data across the app when changes are saved
   - Refresh profile screen after successful update

3. **Add image compression** (optional):
   - Use `flutter_image_compress` package
   - Reduce file size before upload
   - Improve upload speed and storage costs

## Platform-Specific Configuration

### Android (`android/app/src/main/AndroidManifest.xml`)
Already configured for image picker. Ensure these permissions exist:

```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
```

### iOS (`ios/Runner/Info.plist`)
Add these keys if not present:

```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to update your profile picture</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need photo library access to update your profile picture</string>
```

## Testing Checklist

- [ ] Profile picture upload from camera
- [ ] Profile picture upload from gallery
- [ ] Banner photo upload from camera
- [ ] Banner photo upload from gallery
- [ ] Remove profile picture
- [ ] Remove banner photo
- [ ] Edit name field
- [ ] Edit bio field
- [ ] Edit location field
- [ ] Form validation (empty fields)
- [ ] Save button loading state
- [ ] Success message display
- [ ] Navigation back to profile
- [ ] Dark mode appearance
- [ ] Light mode appearance
- [ ] Image preview updates
- [ ] Responsive layout on different screen sizes

## Future Enhancements

1. **Image Cropping**: Add image cropping functionality
2. **Image Filters**: Allow users to apply filters to images
3. **Additional Fields**: Add more profile fields (phone, email, website, etc.)
4. **Social Links**: Add social media profile links
5. **Privacy Settings**: Control who can view profile information
6. **Profile Verification**: Add verification badge system
7. **Activity History**: Show recent profile changes
8. **Undo Changes**: Allow users to revert unsaved changes

## Troubleshooting

### Common Issues:

1. **Image picker not working on iOS**
   - Solution: Add required permissions to Info.plist

2. **Image picker not working on Android**
   - Solution: Check AndroidManifest.xml permissions
   - Ensure app has storage permissions granted

3. **Images not displaying**
   - Solution: Check network connectivity for network images
   - Verify file paths for local images

4. **Form not validating**
   - Solution: Ensure _formKey is properly initialized
   - Check validator functions return proper error messages

## Summary

The profile edit feature provides a complete solution for users to manage their profile information and images. The implementation follows Flutter best practices with:

- Clean, maintainable code structure
- Proper error handling
- User-friendly interface
- Dark mode support
- Form validation
- Loading states
- Success feedback

The feature is ready for integration with a backend service and can be easily extended with additional functionality as needed.
