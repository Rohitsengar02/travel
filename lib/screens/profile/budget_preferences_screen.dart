
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BudgetPreferencesScreen extends StatefulWidget {
  const BudgetPreferencesScreen({super.key});

  @override
  State<BudgetPreferencesScreen> createState() => _BudgetPreferencesScreenState();
}

class _BudgetPreferencesScreenState extends State<BudgetPreferencesScreen> {
  double _dailyBudget = 5000;
  String _budgetCategory = 'Medium';
  final Map<String, bool> _budgetBreakdown = {
    'Accommodation': true,
    'Food & Dining': true,
    'Transportation': true,
    'Activities': true,
    'Shopping': false,
  };
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Budget Preferences"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            "Daily Budget (₹)",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "₹${_dailyBudget.toInt()}",
            style: GoogleFonts.outfit(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          Slider(
            value: _dailyBudget,
            min: 1000,
            max: 20000,
            divisions: 38,
            label: "₹${_dailyBudget.toInt()}",
            onChanged: (value) => setState(() => _dailyBudget = value),
          ),
          
          const SizedBox(height: 32),
          
          Text(
            "Budget Category",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...[
            {'title': 'Budget', 'subtitle': '₹1,000 - ₹3,000 per day'},
            {'title': 'Medium', 'subtitle': '₹3,000 - ₹8,000 per day'},
            {'title': 'Luxury', 'subtitle': '₹8,000+ per day'},
          ].map((cat) => RadioListTile<String>(
            title: Text(cat['title']!),
            subtitle: Text(cat['subtitle']!, style: const TextStyle(fontSize: 12)),
            value: cat['title']!,
            groupValue: _budgetCategory,
            onChanged: (value) => setState(() => _budgetCategory = value!),
          )),
          
          const SizedBox(height: 32),
          
          Text(
            "Include in Budget Planning",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ..._budgetBreakdown.entries.map((entry) => SwitchListTile(
            title: Text(entry.key),
            value: entry.value,
            onChanged: (value) {
              setState(() => _budgetBreakdown[entry.key] = value);
            },
          )),
          
          const SizedBox(height: 40),
          
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Budget preferences saved")),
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
