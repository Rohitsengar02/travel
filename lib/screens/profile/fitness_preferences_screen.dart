
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FitnessPreferencesScreen extends StatefulWidget {
  const FitnessPreferencesScreen({super.key});

  @override
  State<FitnessPreferencesScreen> createState() => _FitnessPreferencesScreenState();
}

class _FitnessPreferencesScreenState extends State<FitnessPreferencesScreen> {
  String _fitnessLevel = 'Moderate';
  double _dailyStepGoal = 10000;
  final Map<String, bool> _trackingOptions = {
    'Step Count': true,
    'Distance Traveled': true,
    'Calories Burned': true,
    'Active Minutes': false,
  };
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fitness Preferences"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            "Fitness Level",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...[
            {'title': 'Beginner', 'subtitle': 'Light activities, easy trails'},
            {'title': 'Moderate', 'subtitle': 'Regular exercise, moderate hiking'},
            {'title': 'Advanced', 'subtitle': 'High intensity, challenging trails'},
          ].map((level) => RadioListTile<String>(
            title: Text(level['title']!),
            subtitle: Text(level['subtitle']!, style: const TextStyle(fontSize: 12)),
            value: level['title']!,
            groupValue: _fitnessLevel,
            onChanged: (value) => setState(() => _fitnessLevel = value!),
          )),
          
          const SizedBox(height: 32),
          
          Text(
            "Daily Step Goal",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "${_dailyStepGoal.toInt()} steps",
            style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          Slider(
            value: _dailyStepGoal,
            min: 2000,
            max: 20000,
            divisions: 36,
            label: "${_dailyStepGoal.toInt()} steps",
            onChanged: (value) => setState(() => _dailyStepGoal = value),
          ),
          
          const SizedBox(height: 32),
          
          Text(
            "Track During Trips",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ..._trackingOptions.entries.map((entry) => SwitchListTile(
            title: Text(entry.key),
            value: entry.value,
            onChanged: (value) {
              setState(() => _trackingOptions[entry.key] = value);
            },
          )),
          
          const SizedBox(height: 40),
          
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Fitness preferences saved")),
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
