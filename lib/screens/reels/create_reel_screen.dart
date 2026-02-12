import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';

class CreateReelScreen extends StatefulWidget {
  const CreateReelScreen({super.key});

  @override
  State<CreateReelScreen> createState() => _CreateReelScreenState();
}

class _CreateReelScreenState extends State<CreateReelScreen> {
  final TextEditingController _captionController = TextEditingController();
  
  // State variables
  File? _selectedFile;
  bool _isVideo = false;
  String? _selectedLocation;
  bool _isFetchingLocation = false;
  
  // New features state
  List<String> _taggedPeople = [];
  String? _selectedAudio;
  String _visibility = "Public";

  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("New Reel", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          TextButton(
            onPressed: () {
              // Post logic placeholder
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Reel posted successfully!")),
              );
            },
            child: const Text("Post", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Media Selection / Preview Area
            GestureDetector(
              onTap: _pickMediaOptions,
              child: Container(
                height: 400,
                width: double.infinity,
                color: Colors.grey[900],
                child: _selectedFile != null
                    ? _buildMediaPreview()
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.video_library_rounded, color: Colors.grey, size: 50),
                            SizedBox(height: 12),
                            Text("Select Video or Photo", style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextField(
                      controller: _captionController,
                      style: const TextStyle(color: Colors.white),
                      cursorColor: Colors.blueAccent,
                      decoration: const InputDecoration(
                        hintText: "Write a caption...",
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                      maxLines: 3,
                    ),
                  ),
                  const Divider(color: Colors.white10),
                  
                  // Location Option
                  _buildOptionRow(
                    Icons.location_on, 
                    _selectedLocation ?? "Add Location", 
                    onTap: _showLocationOptions,
                    isHighlight: _selectedLocation != null,
                    isLoading: _isFetchingLocation,
                  ),
                  
                  // Tag People Option
                  _buildOptionRow(
                    Icons.person, 
                    _taggedPeople.isEmpty ? "Tag People" : "${_taggedPeople.length} People Tagged", 
                    onTap: _showTagPeopleSheet,
                    isHighlight: _taggedPeople.isNotEmpty,
                  ),
                  
                  // Add Audio Option
                  _buildOptionRow(
                    Icons.graphic_eq, 
                    _selectedAudio ?? "Add Audio", 
                    onTap: _showAudioSheet,
                    isHighlight: _selectedAudio != null,
                  ),
                  
                  // Visibility Option
                  _buildOptionRow(
                    Icons.visibility, 
                    "Visibility: $_visibility", 
                    onTap: _showVisibilitySheet,
                    isHighlight: true, // Always show active state
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaPreview() {
    if (_isVideo) {
      return Stack(
        alignment: Alignment.center,
        children: [
          Container(color: Colors.black, child: const Center(child: Text("Video Selected", style: TextStyle(color: Colors.white)))),
          const Icon(Icons.play_circle_fill, color: Colors.white, size: 60),
        ],
      );
    } else {
      return Image.file(_selectedFile!, fit: BoxFit.cover);
    }
  }

  Widget _buildOptionRow(IconData icon, String label, {required VoidCallback onTap, bool isHighlight = false, bool isLoading = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Icon(icon, color: isHighlight ? Colors.blueAccent : Colors.white70, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label, 
                style: TextStyle(
                  color: isHighlight ? Colors.blueAccent : Colors.white, 
                  fontSize: 16,
                  fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal
                )
              ),
            ),
            if (isLoading)
              const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            else
              const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }

  // --- Feature Implementations ---

  void _pickMediaOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.videocam, color: Colors.white),
              title: const Text("Record Video", style: TextStyle(color: Colors.white)),
              onTap: () { Navigator.pop(context); _pickFile(ImageSource.camera, true); },
            ),
            ListTile(
              leading: const Icon(Icons.video_library, color: Colors.white),
              title: const Text("Choose from Gallery", style: TextStyle(color: Colors.white)),
              onTap: () { Navigator.pop(context); _pickFile(ImageSource.gallery, true); },
            ),
             ListTile(
              leading: const Icon(Icons.photo, color: Colors.white),
              title: const Text("Choose Photo", style: TextStyle(color: Colors.white)),
              onTap: () { Navigator.pop(context); _pickFile(ImageSource.gallery, false); },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickFile(ImageSource source, bool isVideo) async {
    try {
      final XFile? file = isVideo 
          ? await _picker.pickVideo(source: source)
          : await _picker.pickImage(source: source);
      
      if (file != null) {
        setState(() {
          _selectedFile = File(file.path);
          _isVideo = isVideo;
        });
      }
    } catch (e) {
      debugPrint("Error picking file: $e");
    }
  }

  // --- Tag People Logic ---
  void _showTagPeopleSheet() {
    // Dummy user list
    final List<String> users = ["travel_sarah", "mike_adventures", "lens_captures", "annie_walks", "john_doe"];
    
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        expand: false,
        builder: (context, scrollController) {
          return StatefulBuilder(
            builder: (context, setSheetState) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text("Tag People", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final user = users[index];
                          final isTagged = _taggedPeople.contains(user);
                          return ListTile(
                            leading: const CircleAvatar(backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white)),
                            title: Text(user, style: const TextStyle(color: Colors.white)),
                            trailing: Icon(
                              isTagged ? Icons.check_circle : Icons.circle_outlined,
                              color: isTagged ? Colors.blueAccent : Colors.grey,
                            ),
                            onTap: () {
                              setSheetState(() {
                                if (isTagged) {
                                  _taggedPeople.remove(user);
                                } else {
                                  _taggedPeople.add(user);
                                }
                              });
                              // Update main state as well to reflect count changes immediately if needed
                              setState(() {}); 
                            },
                          );
                        },
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, minimumSize: const Size(double.infinity, 50)),
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Done", style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  // --- Add Audio Logic ---
  void _showAudioSheet() {
    final List<Map<String, String>> audioTracks = [
      {"title": "Travel Vibes", "artist": "LoFi Beats"},
      {"title": "Sunset Dreams", "artist": "ChillHop"},
      {"title": "Adventure Time", "artist": "Indie Folk"},
      {"title": "City Lights", "artist": "Pop Hits"},
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
       shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => SizedBox(
        height: 400,
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Select Audio", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: audioTracks.length,
                itemBuilder: (context, index) {
                  final track = audioTracks[index];
                  final isSelected = _selectedAudio == "${track['title']} - ${track['artist']}";
                  return ListTile(
                    leading: const Icon(Icons.music_note, color: Colors.blueAccent),
                    title: Text(track['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    subtitle: Text(track['artist']!, style: const TextStyle(color: Colors.white70)),
                    trailing: isSelected ? const Icon(Icons.check, color: Colors.blueAccent) : null,
                    onTap: () {
                      setState(() {
                        _selectedAudio = "${track['title']} - ${track['artist']}";
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Visibility Logic ---
  void _showVisibilitySheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
             _buildVisibilityOption("Public", "Anyone can see your reel"),
             _buildVisibilityOption("Friends", "Only your followers can see"),
             _buildVisibilityOption("Private", "Only you can see"),
          ],
        ),
      ),
    );
  }

  Widget _buildVisibilityOption(String title, String subtitle) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
      trailing: _visibility == title ? const Icon(Icons.radio_button_checked, color: Colors.blueAccent) : const Icon(Icons.radio_button_off, color: Colors.grey),
      onTap: () {
        setState(() {
          _visibility = title;
        });
        Navigator.pop(context);
      },
    );
  }

  // --- Location Logic (Existing) ---
  void _showLocationOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.my_location, color: Colors.blueAccent),
                title: const Text("Use Current Location", style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _getCurrentLocation();
                },
              ),
              ListTile(
                leading: const Icon(Icons.edit_location_alt, color: Colors.white70),
                title: const Text("Enter Manually", style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showManualLocationDialog();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isFetchingLocation = true;
    });

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) throw 'Location permissions are denied';
      }
      if (permission == LocationPermission.deniedForever) throw 'Location permissions are permanently denied';

      Position position = await Geolocator.getCurrentPosition();
      setState(() {
        // Simulating address lookup
        _selectedLocation = "Lat: ${position.latitude.toStringAsFixed(2)}, Lng: ${position.longitude.toStringAsFixed(2)}";
      });

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() {
        _isFetchingLocation = false;
      });
    }
  }

  void _showManualLocationDialog() {
    final TextEditingController locationController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E),
          title: const Text("Enter Location", style: TextStyle(color: Colors.white)),
          content: TextField(
            controller: locationController,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: "e.g. Paris, France",
              hintStyle: TextStyle(color: Colors.grey),
              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white54)),
              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.blueAccent)),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                if (locationController.text.isNotEmpty) {
                  setState(() {
                    _selectedLocation = locationController.text;
                  });
                }
                Navigator.pop(context);
              },
              child: const Text("Set"),
            ),
          ],
        );
      },
    );
  }
}
