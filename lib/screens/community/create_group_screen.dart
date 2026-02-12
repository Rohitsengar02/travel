
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/community_group.dart';

class CreateGroupScreen extends StatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  
  double _maxMembers = 10;
  String _fitnessLevel = 'Moderate';
  bool _isPublic = true;
  final List<String> _selectedInterests = [];
  final List<String> _interests = ['Hiking', 'Food', 'Nightlife', 'Culture', 'Photography', 'Budget', 'Luxury'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Travel Group"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Build your dream squad",
                style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              
              _buildTextField("Group Name", "e.g. Manali Adventure Crew", _nameController),
              const SizedBox(height: 20),
              _buildTextField("Destination", "e.g. Manali, Himachal", _destinationController),
              const SizedBox(height: 20),
              _buildTextField("Description", "What's the plan?", _descriptionController, maxLines: 4),
              
              const SizedBox(height: 32),
              
              Text("Group Size: ${_maxMembers.toInt()}", style: const TextStyle(fontWeight: FontWeight.bold)),
              Slider(
                value: _maxMembers,
                min: 2,
                max: 50,
                divisions: 48,
                onChanged: (val) => setState(() => _maxMembers = val),
              ),
              
              const SizedBox(height: 32),
              
              const Text("Fitness Level Required", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: ['Easy', 'Moderate', 'Hard'].map((level) => ChoiceChip(
                  label: Text(level),
                  selected: _fitnessLevel == level,
                  onSelected: (val) => setState(() => _fitnessLevel = level),
                )).toList(),
              ),
              
              const SizedBox(height: 32),
              
              const Text("Interests", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: _interests.map((interest) => FilterChip(
                  label: Text(interest),
                  selected: _selectedInterests.contains(interest),
                  onSelected: (val) {
                    setState(() {
                      if (val) _selectedInterests.add(interest);
                      else _selectedInterests.remove(interest);
                    });
                  },
                )).toList(),
              ),
              
              const SizedBox(height: 32),
              
              SwitchListTile(
                title: const Text("Public Group", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text("Anyone can join instantly without approval"),
                value: _isPublic,
                onChanged: (val) => setState(() => _isPublic = val),
              ),
              
              const SizedBox(height: 48),
              
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Group created successfully!")),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Create Group", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint, TextEditingController controller, {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
      validator: (val) => val == null || val.isEmpty ? "Required" : null,
    );
  }
}
