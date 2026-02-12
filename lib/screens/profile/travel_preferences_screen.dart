
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TravelPreferencesScreen extends StatefulWidget {
  const TravelPreferencesScreen({super.key});

  @override
  State<TravelPreferencesScreen> createState() => _TravelPreferencesScreenState();
}

class _TravelPreferencesScreenState extends State<TravelPreferencesScreen> {
  final List<String> _selectedInterests = ['Adventure', 'Food'];
  final List<String> _interests = ['Adventure', 'Food', 'Culture', 'Shopping', 'Nightlife', 'Beach', 'Mountains', 'Photography'];
  
  String _travelStyle = 'Balanced';
  String _accommodation = 'Medium Range';
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Travel Preferences"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            "Your Travel Interests",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _interests.map((interest) => FilterChip(
              label: Text(interest),
              selected: _selectedInterests.contains(interest),
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedInterests.add(interest);
                  } else {
                    _selectedInterests.remove(interest);
                  }
                });
              },
            )).toList(),
          ),
          
          const SizedBox(height: 32),
          
          Text(
            "Travel Style",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...[
            {'title': 'Adventurous', 'subtitle': 'High energy, active trips'},
            {'title': 'Balanced', 'subtitle': 'Mix of activities and relaxation'},
            {'title': 'Relaxed', 'subtitle': 'Slow-paced, leisurely trips'},
          ].map((style) => RadioListTile<String>(
            title: Text(style['title']!),
            subtitle: Text(style['subtitle']!, style: const TextStyle(fontSize: 12)),
            value: style['title']!,
            groupValue: _travelStyle,
            onChanged: (value) => setState(() => _travelStyle = value!),
          )),
          
          const SizedBox(height: 24),
          
          Text(
            "Accommodation Preference",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...[
            {'title': 'Budget', 'subtitle': 'Hostels, budget hotels'},
            {'title': 'Medium Range', 'subtitle': '3-star hotels, Airbnb'},
            {'title': 'Luxury', 'subtitle': '4-5 star hotels, resorts'},
          ].map((acc) => RadioListTile<String>(
            title: Text(acc['title']!),
            subtitle: Text(acc['subtitle']!, style: const TextStyle(fontSize: 12)),
            value: acc['title']!,
            groupValue: _accommodation,
            onChanged: (value) => setState(() => _accommodation = value!),
          )),
          
          const SizedBox(height: 40),
          
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Preferences saved successfully")),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("Save Preferences"),
          ),
        ],
      ),
    );
  }
}
