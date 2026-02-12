import 'package:flutter/material.dart';

class UploadChallengeFormScreen extends StatefulWidget {
  const UploadChallengeFormScreen({super.key});

  @override
  State<UploadChallengeFormScreen> createState() => _UploadChallengeFormScreenState();
}

class _UploadChallengeFormScreenState extends State<UploadChallengeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _description = '';
  String _target = '';
  
  bool _isUploading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Upload Challenge", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Create a New Challenge",
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                "Inspire the community with a new goal.",
                style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14),
              ),
              const SizedBox(height: 32),
              
              // Title Input
              _buildLabel("Challenge Title"),
              TextFormField(
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration("e.g. 10km Morning Run"),
                validator: (val) => val!.isEmpty ? 'Please enter a title' : null,
                onSaved: (val) => _title = val!,
              ),
              const SizedBox(height: 24),

              // Description Input
              _buildLabel("Description"),
              TextFormField(
                style: const TextStyle(color: Colors.white),
                maxLines: 3,
                decoration: _inputDecoration("Briefly describe the challenge..."),
                 validator: (val) => val!.isEmpty ? 'Please enter a description' : null,
                onSaved: (val) => _description = val!,
              ),
              const SizedBox(height: 24),

              // Target Input
              _buildLabel("Target (e.g. 50km, 3 Cities)"),
              TextFormField(
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration("e.g. 1000 Steps"),
                 validator: (val) => val!.isEmpty ? 'Please enter a target' : null,
                onSaved: (val) => _target = val!,
              ),
              const SizedBox(height: 40),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _isUploading ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: _isUploading 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Create Challenge", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14, fontWeight: FontWeight.w600)),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
      filled: true,
      fillColor: Colors.white.withOpacity(0.05),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      contentPadding: const EdgeInsets.all(16),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() => _isUploading = true);
      
      // Simulate API call
      Future.delayed(const Duration(seconds: 2), () {
        if(mounted) {
          setState(() => _isUploading = false);
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Challenge Created Successfully!")));
          Navigator.pop(context);
        }
      });
    }
  }
}
