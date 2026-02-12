import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:visit/services/gemini_service.dart';
import 'ai_plan/ai_plan_main_screen.dart';

class EnhancedAIPlanScreen extends StatefulWidget {
  const EnhancedAIPlanScreen({super.key});

  @override
  State<EnhancedAIPlanScreen> createState() => _EnhancedAIPlanScreenState();
}

class _EnhancedAIPlanScreenState extends State<EnhancedAIPlanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _destinationController = TextEditingController();
  int _duration = 3;
  double _budget = 10000;
  String _travelStyle = 'Adventure';
  String _foodPreference = 'Both';
  bool _fitnessAware = true;
  bool _hiddenGems = true;
  bool _communityApproved = true;
  bool _isGenerating = false;
  String _generatingStep = '';

  final List<String> _travelStyles = [
    'Adventure',
    'Budget',
    'Luxury',
    'Food & Culture',
    'Nature & Wildlife',
    'Spiritual',
  ];

  final List<String> _foodPreferences = ['Veg', 'Non-Veg', 'Both'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Trip Planner'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _isGenerating ? _buildGeneratingState() : _buildForm(theme),
    );
  }

  Widget _buildForm(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with AI Features
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF9333EA), Color(0xFF7C3AED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.auto_awesome, color: Colors.white, size: 32),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'AI-Powered Trip Planning',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'Powered by Gemini 2.5 Flash',
                                style: TextStyle(color: Colors.white, fontSize: 10),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '✨ AI Features Included:',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  _buildFeatureChip('🌐 Real Web Data'),
                  _buildFeatureChip('💰 Budget-Aware Planning'),
                  _buildFeatureChip('🏃 Fitness Intelligence'),
                  _buildFeatureChip('👥 Community Insights'),
                  _buildFeatureChip('🗺️ Smart Route Planning'),
                  _buildFeatureChip('🔮 Hidden Gems Discovery'),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Destination Input with AI Understanding
            _buildSectionHeader('🧠 Destination', 'AI understands natural language'),
            const SizedBox(height: 12),
            TextFormField(
              controller: _destinationController,
              decoration: InputDecoration(
                hintText: 'e.g., "3 days Manali under 10k" or just "Goa"',
                prefixIcon: const Icon(Icons.place),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: theme.cardColor,
                helperText: 'AI will auto-detect location type, season, crowd level',
                helperMaxLines: 2,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a destination';
                }
                return null;
              },
            ),

            const SizedBox(height: 24),

            // Duration Slider
            _buildSectionHeader('📅 Trip Duration', '$_duration days'),
            const SizedBox(height: 12),
            Slider(
              value: _duration.toDouble(),
              min: 1,
              max: 30,
              divisions: 29,
              label: '$_duration days',
              onChanged: (value) {
                setState(() {
                  _duration = value.toInt();
                });
              },
            ),
            Text(
              'AI will distribute places smartly across days',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),

            const SizedBox(height: 24),

            // Budget Slider with AI Breakdown
            _buildSectionHeader('💰 Budget', '₹${_budget.toInt()}'),
            const SizedBox(height: 12),
            Slider(
              value: _budget,
              min: 5000,
              max: 100000,
              divisions: 19,
              label: '₹${_budget.toInt()}',
              onChanged: (value) {
                setState(() {
                  _budget = value;
                });
              },
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'AI Budget Breakdown:',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildBudgetItem('🏨 Stay', '${(_budget * 0.4).toInt()}'),
                      _buildBudgetItem('🍜 Food', '${(_budget * 0.3).toInt()}'),
                      _buildBudgetItem('🚗 Travel', '${(_budget * 0.2).toInt()}'),
                      _buildBudgetItem('🎯 Activities', '${(_budget * 0.1).toInt()}'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Travel Style
            _buildSectionHeader('🎨 Travel Style', 'AI will match recommendations'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _travelStyles.map((style) {
                final isSelected = _travelStyle == style;
                return ChoiceChip(
                  label: Text(style),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _travelStyle = style;
                    });
                  },
                  selectedColor: Colors.purple,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Food Preference
            _buildSectionHeader('🍜 Food Preference', 'AI will filter restaurants'),
            const SizedBox(height: 12),
            Row(
              children: _foodPreferences.map((pref) {
                final isSelected = _foodPreference == pref;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(pref),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _foodPreference = pref;
                        });
                      },
                      selectedColor: Colors.orange,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // AI Intelligence Toggles
            _buildSectionHeader('🤖 AI Intelligence', 'Customize AI behavior'),
            const SizedBox(height: 12),
            _buildToggleOption(
              '🏃 Fitness-Aware Planning',
              'Calculate walking distance, difficulty, suggest rest breaks',
              _fitnessAware,
              (value) => setState(() => _fitnessAware = value),
            ),
            _buildToggleOption(
              '🔮 Include Hidden Gems',
              'Discover less-known places, local shortcuts, cultural tips',
              _hiddenGems,
              (value) => setState(() => _hiddenGems = value),
            ),
            _buildToggleOption(
              '👥 Community-Approved Only',
              'Prioritize places used by other travelers',
              _communityApproved,
              (value) => setState(() => _communityApproved = value),
            ),

            const SizedBox(height: 32),

            // Generate Button with AI Features List
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _generateTrip,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.auto_awesome),
                    SizedBox(width: 8),
                    Text(
                      'Generate AI Trip Plan',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // What AI Will Do
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '🤖 What AI Will Do:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  _buildAIStep('1. Understand your destination & preferences'),
                  _buildAIStep('2. Fetch real-time data from web (hotels, places, food)'),
                  _buildAIStep('3. Clean & rank data using AI intelligence'),
                  _buildAIStep('4. Generate day-wise itinerary with smart distribution'),
                  _buildAIStep('5. Calculate budget breakdown & fitness effort'),
                  _buildAIStep('6. Add route planning & transport options'),
                  _buildAIStep('7. Include community insights & hidden gems'),
                  _buildAIStep('8. Provide AI explanations for each choice'),
                ],
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildGeneratingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.auto_awesome, size: 80, color: Colors.purple),
          const SizedBox(height: 24),
          const Text(
            'AI is crafting your perfect trip...',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            _generatingStep,
            style: const TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Shimmer.fromColors(
            baseColor: Colors.purple.withOpacity(0.3),
            highlightColor: Colors.purple.withOpacity(0.1),
            child: Container(
              width: 200,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Powered by Gemini 2.5 Flash\nFetching real web data...',
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildFeatureChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.white, size: 16),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildBudgetItem(String label, String amount) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 10)),
        Text(
          '₹$amount',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildToggleOption(
    String title,
    String description,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildAIStep(String step) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check, size: 16, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              step,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  void _generateTrip() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isGenerating = true;
        _generatingStep = 'Initializing AI engine...';
      });

      try {
        final planData = await GeminiService.generateTripPlan(
          destination: _destinationController.text,
          duration: _duration,
          budget: _budget,
          travelStyle: _travelStyle,
          foodPreference: _foodPreference,
          fitnessAware: _fitnessAware,
          hiddenGems: _hiddenGems,
          communityApproved: _communityApproved,
          onProgress: (step) {
            setState(() {
              _generatingStep = step;
            });
          },
        );

        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => AIPlanMainScreen(
                destination: _destinationController.text,
                planData: planData,
              ),
            ),
          );
        }
      } catch (e) {
        setState(() {
          _isGenerating = false;
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _destinationController.dispose();
    super.dispose();
  }
}

// Comprehensive AI Plan Result Screen
class ComprehensiveAIPlanResultScreen extends StatelessWidget {
  final String destination;
  final int duration;
  final double budget;
  final String travelStyle;
  final String foodPreference;
  final bool fitnessAware;
  final bool hiddenGems;
  final bool communityApproved;
  final Map<String, dynamic> planData;

  const ComprehensiveAIPlanResultScreen({
    super.key,
    required this.destination,
    required this.duration,
    required this.budget,
    required this.travelStyle,
    required this.foodPreference,
    required this.fitnessAware,
    required this.hiddenGems,
    required this.communityApproved,
    required this.planData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your AI Trip Plan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // Re-plan functionality
            },
          ),
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // AI Summary Header
          _buildAISummaryCard(context),
          
          const SizedBox(height: 20),
          
          // AI Insights
          _buildAIInsightsCard(context),
          
          const SizedBox(height: 20),
          
          // Budget Breakdown
          _buildBudgetBreakdownCard(context),
          
          const SizedBox(height: 20),
          
          // Fitness Overview (if enabled)
          if (fitnessAware) _buildFitnessOverviewCard(context),
          if (fitnessAware) const SizedBox(height: 20),
          
          // Day-wise Itinerary
          const Text(
            '📅 Day-wise Itinerary',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          
          ...List.from(planData['itinerary'] ?? []).map((dayData) {
            return _buildComprehensiveDayCard(context, dayData);
          }),

          const SizedBox(height: 100),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.purple,
        icon: const Icon(Icons.check, color: Colors.white),
        label: const Text('Save Plan', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildAISummaryCard(BuildContext context) {
    final summary = planData['summary'] ?? {};
    final dest = summary['destination'] ?? 'Destination';
    final days = summary['duration'] ?? 0;
    final totalBudget = summary['totalBudget'] ?? 0;
    final style = summary['travelStyle'] ?? 'Standard';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF9333EA), Color(0xFF7C3AED)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: Colors.white),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'AI Generated • Gemini 1.5 Flash',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '$days Days in $dest',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Budget: ₹$totalBudget • $style • $foodPreference',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (fitnessAware) _buildFeatureBadge('🏃 Fitness-Aware'),
              if (hiddenGems) _buildFeatureBadge('🔮 Hidden Gems'),
              if (communityApproved) _buildFeatureBadge('👥 Community-Approved'),
              _buildFeatureBadge('🌐 Web Grounded'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 11),
      ),
    );
  }

  Widget _buildAIInsightsCard(BuildContext context) {
    final insights = List<String>.from(planData['insights'] ?? []);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb, color: Colors.blue),
              const SizedBox(width: 8),
              const Text(
                'AI Insights & Web Data',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (insights.isEmpty)
             const Text('Analyzing current trends and local data...', style: TextStyle(fontSize: 13, color: Colors.grey)),
          ...insights.map((insight) => _buildInsightItem('• $insight')),
        ],
      ),
    );
  }

  Widget _buildInsightItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: const TextStyle(fontSize: 13)),
    );
  }

  Widget _buildBudgetBreakdownCard(BuildContext context) {
    final breakdown = planData['budgetBreakdown'] ?? {};
    final total = planData['summary']?['totalBudget'] ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '💰 AI Budget Allocation',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildBudgetRow('🏨 Accommodation', (breakdown['accommodation'] ?? 0).toDouble(), Colors.blue),
          _buildBudgetRow('🍜 Food & Dining', (breakdown['food'] ?? 0).toDouble(), Colors.orange),
          _buildBudgetRow('🚗 Transport', (breakdown['transport'] ?? 0).toDouble(), Colors.green),
          _buildBudgetRow('🎯 Activities', (breakdown['activities'] ?? 0).toDouble(), Colors.purple),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Estimated Total', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                '₹$total',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBudgetRow(String label, double amount, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 4),
                Text(
                  '₹${amount.toInt()}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFitnessOverviewCard(BuildContext context) {
    final fitness = planData['fitness'] ?? {};
    final totalWalk = fitness['totalWalk'] ?? 'TBD';
    final avgPerDay = fitness['avgPerDay'] ?? 'TBD';
    final difficulty = fitness['difficulty'] ?? 'Moderate';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF10B981), Color(0xFF059669)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.fitness_center, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                'AI Fitness Insights',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildFitnessStat(totalWalk, 'Total Walking'),
              _buildFitnessStat(avgPerDay, 'Avg per Day'),
              _buildFitnessStat(difficulty, 'Difficulty'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFitnessStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildComprehensiveDayCard(BuildContext context, Map<String, dynamic> dayData) {
    final dayNum = dayData['day'] ?? 0;
    final walkDist = dayData['walkDist'] ?? '0km';
    final activities = List<Map<String, dynamic>>.from(dayData['activities'] ?? []);
    final transport = List<Map<String, dynamic>>.from(dayData['transport'] ?? []);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Day Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.purple.withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Day $dayNum',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.directions_walk, size: 16, color: Colors.green),
                    const SizedBox(width: 4),
                    Text(walkDist, style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          
          // Activities
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: activities.map((act) => _buildActivityItem(
                act['time'] ?? '--',
                act['activity'] ?? 'Activity',
                act['cost'] ?? 'Free',
                act['tag'] ?? '',
                (act['activity']?.toString().toLowerCase().contains('food') ?? false) || 
                (act['activity']?.toString().toLowerCase().contains('lunch') ?? false) ||
                (act['activity']?.toString().toLowerCase().contains('dinner') ?? false) 
                ? Icons.restaurant : Icons.place,
              )).toList(),
            ),
          ),
          
          // Transport Options
          if (transport.isNotEmpty)
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '🚗 Transport suggestions:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: transport.map((t) => Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: _buildTransportChip(t['mode'] ?? 'Mode', t['cost'] ?? 'Free'),
                      )).toList(),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(
    String time,
    String activity,
    String cost,
    String tag,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.purple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: Colors.purple),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        cost,
                        style: const TextStyle(fontSize: 10, color: Colors.green),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  activity,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  tag,
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransportChip(String label, String detail) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 11)),
          const SizedBox(width: 4),
          Text(
            detail,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
