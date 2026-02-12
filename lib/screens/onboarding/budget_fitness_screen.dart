import 'package:flutter/material.dart';
import 'package:visit/screens/onboarding/permissions_screen.dart';

class BudgetFitnessScreen extends StatefulWidget {
  const BudgetFitnessScreen({super.key});

  @override
  State<BudgetFitnessScreen> createState() => _BudgetFitnessScreenState();
}

class _BudgetFitnessScreenState extends State<BudgetFitnessScreen> {
  double _budget = 50000;
  String _stayPreference = 'Mid-range';
  String _fitnessPreference = 'Medium';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100,
        leading: Center(
          child: Text(
            'Step 2 of 3',
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Bar
            LinearProgressIndicator(
              value: 0.66,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.primary),
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 32),
            Text(
              'Set your travel style',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 32),
            
            // Budget Section
            Text(
              'Budget per trip (₹)',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('₹0', style: TextStyle(color: Colors.grey)),
                Text(
                  '₹${_budget.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                Text('₹5,00,000+', style: TextStyle(color: Colors.grey)),
              ],
            ),
            Slider(
              value: _budget,
              min: 0,
              max: 500000,
              divisions: 100,
              onChanged: (value) {
                setState(() {
                  _budget = value;
                });
              },
            ),

            const SizedBox(height: 32),
            
            // Stay Preference
            Text(
              'Stay preference',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildChoiceChip('Budget', _stayPreference == 'Budget'),
                const SizedBox(width: 12),
                _buildChoiceChip('Mid-range', _stayPreference == 'Mid-range'),
                const SizedBox(width: 12),
                _buildChoiceChip('Luxury', _stayPreference == 'Luxury'),
              ],
            ),

            const SizedBox(height: 32),
            
            // Fitness Preference
            Text(
              'Fitness preference',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildFitnessChip('Low', Icons.directions_walk_rounded, _fitnessPreference == 'Low'),
                const SizedBox(width: 12),
                _buildFitnessChip('Medium', Icons.directions_run_rounded, _fitnessPreference == 'Medium'),
                const SizedBox(width: 12),
                _buildFitnessChip('High', Icons.fitness_center_rounded, _fitnessPreference == 'High'),
              ],
            ),

            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PermissionsScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Next',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChoiceChip(String label, bool isSelected) {
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _stayPreference = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Theme.of(context).colorScheme.primary : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade300,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFitnessChip(String label, IconData icon, bool isSelected) {
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _fitnessPreference = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Theme.of(context).colorScheme.primary.withOpacity(0.1) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade300,
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade600,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade600,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
