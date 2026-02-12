import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shimmer/shimmer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'ai_planner_result_page.dart';
import '../../services/gemini_service.dart';
import '../../theme/travel_planner_theme.dart';
import '../../theme/app_theme.dart';

class AIPlannerInputPage extends StatefulWidget {
  const AIPlannerInputPage({super.key});

  @override
  State<AIPlannerInputPage> createState() => _AIPlannerInputPageState();
}

class _AIPlannerInputPageState extends State<AIPlannerInputPage> {
  final _formKey = GlobalKey<FormState>();
  final _destinationController = TextEditingController();
  final _budgetController = TextEditingController(text: '15000');
  final _durationController = TextEditingController(text: '3');
  int _duration = 3;
  double _budget = 15000;
  String _travelStyle = 'Adventure';
  String _foodPreference = 'Both';
  bool _fitnessAware = true;
  bool _hiddenGems = true;
  bool _communityApproved = true;
  bool _isGenerating = false;
  String _generatingStep = '';
  double _progress = 0;
  late PageController _pageController;
  int _currentPage = 0;
  Timer? _carouselTimer;

  final List<String> _carouselImages = [
    'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800',
    'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800',
    'https://images.unsplash.com/photo-1540959733332-e94e270b4d48?w=800',
    'https://images.unsplash.com/photo-1516483638261-f4dbaf036963?w=800',
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _carouselTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentPage < _carouselImages.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  final List<String> _travelStyles = [
    'Adventure',
    'Budget',
    'Luxury',
    'Food & Culture',
    'Nature',
    'Spiritual',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _isGenerating ? null : AppBar(
        title: Text(
          'AI Trip Planner', 
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isGenerating ? _buildGeneratingState() : _buildForm(),
    );
  }

  Widget _buildForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Carousel Header
            _buildImageCarousel(),

            const SizedBox(height: 32),
            // Destination
            _buildInputCard(
              title: '🧠 Where do you want to go?',
              child: TextFormField(
                controller: _destinationController,
                decoration: InputDecoration(
                  hintText: 'e.g., "Manali", "3 days Goa under 15k"',
                  prefixIcon: Icon(Icons.place, color: Theme.of(context).iconTheme.color?.withOpacity(0.6)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.black.withOpacity(0.03),
                  helperText: 'AI understands natural language input',
                  helperStyle: TextStyle(
                    color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.5),
                  ),
                  hintStyle: TextStyle(
                    color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.4),
                  ),
                ),
                style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a destination';
                  }
                  return null;
                },
              ),
            ),

            const SizedBox(height: 20),

            // Duration
            _buildInputCard(
              title: '📅 Trip Duration (Days)',
              child: TextFormField(
                controller: _durationController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter number of days',
                  prefixIcon: Icon(Icons.calendar_today, color: Theme.of(context).iconTheme.color?.withOpacity(0.6)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.black.withOpacity(0.03),
                  hintStyle: TextStyle(
                    color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.4),
                  ),
                ),
                style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
                onChanged: (value) {
                  final int? newDuration = int.tryParse(value);
                  if (newDuration != null) {
                    setState(() {
                      _duration = newDuration;
                    });
                  }
                },
              ),
            ),

            const SizedBox(height: 20),

            // Budget
            _buildInputCard(
              title: '💰 Budget: ₹${_budget.toInt()}',
              child: Column(
                children: [
                  TextFormField(
                    controller: _budgetController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Enter your budget (e.g., 20000)',
                      prefixIcon: Icon(Icons.currency_rupee, color: Theme.of(context).iconTheme.color?.withOpacity(0.6)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.black.withOpacity(0.03),
                      hintStyle: TextStyle(
                        color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.4),
                      ),
                    ),
                    style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
                    onChanged: (value) {
                      final double? newBudget = double.tryParse(value);
                      if (newBudget != null) {
                        setState(() {
                          _budget = newBudget;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  // Budget breakdown preview
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: TravelPlannerStyles.primaryCyan.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: TravelPlannerStyles.primaryCyan.withOpacity(0.2)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildBudgetItem('🏨', '${(_budget * 0.4).toInt()}'),
                        _buildBudgetItem('🍜', '${(_budget * 0.25).toInt()}'),
                        _buildBudgetItem('🚗', '${(_budget * 0.2).toInt()}'),
                        _buildBudgetItem('🎯', '${(_budget * 0.15).toInt()}'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Travel Style
            _buildInputCard(
              title: '🎨 Travel Style',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _travelStyles.map((style) {
                  final isSelected = _travelStyle == style;
                  final isDark = Theme.of(context).brightness == Brightness.dark;
                  return ChoiceChip(
                    label: Text(style),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _travelStyle = style;
                      });
                    },
                    selectedColor: TravelPlannerStyles.primaryCyan,
                    checkmarkColor: Colors.black,
                    backgroundColor: isDark 
                        ? Colors.white.withOpacity(0.05) 
                        : Colors.black.withOpacity(0.05),
                    labelStyle: TextStyle(
                      color: isSelected 
                          ? Colors.black 
                          : (isDark ? Colors.white70 : Colors.black87),
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12,
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // Food Preference
            _buildInputCard(
              title: '🍜 Food Preference',
              child: Row(
                children: ['Veg', 'Non-Veg', 'Both'].map((pref) {
                  final isSelected = _foodPreference == pref;
                  final isDark = Theme.of(context).brightness == Brightness.dark;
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
                        selectedColor: TravelPlannerStyles.neonOrange,
                        checkmarkColor: Colors.white,
                        backgroundColor: isDark 
                            ? Colors.white.withOpacity(0.05) 
                            : Colors.black.withOpacity(0.05),
                        labelStyle: TextStyle(
                          color: isSelected 
                              ? Colors.white 
                              : (isDark ? Colors.white70 : Colors.black87),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 28),

            // AI Intelligence Toggles
            _buildInputCard(
              title: '🤖 AI Intelligence',
              child: Column(
                children: [
                  _buildToggle(
                    '🏃 Fitness-Aware Planning',
                    'Walking distance & rest breaks',
                    _fitnessAware,
                    (v) => setState(() => _fitnessAware = v),
                  ),
                  _buildToggle(
                    '🔮 Include Hidden Gems',
                    'Discover less-known local spots',
                    _hiddenGems,
                    (v) => setState(() => _hiddenGems = v),
                  ),
                  _buildToggle(
                    '👥 Community-Approved',
                    'Prioritize traveler-recommended places',
                    _communityApproved,
                    (v) => setState(() => _communityApproved = v),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Generate Button
            Container(
              width: double.infinity,
              height: 64,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [TravelPlannerStyles.primaryCyan, Color(0xFF007AFF)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: TravelPlannerStyles.primaryCyan.withOpacity(0.4),
                    blurRadius: 25,
                    offset: const Offset(0, 12),
                  ),
                  BoxShadow(
                    color: const Color(0xFF007AFF).withOpacity(0.2),
                    blurRadius: 40,
                    offset: const Offset(0, 15),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: _generatePlan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                  elevation: 0,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'VIEW YOUR PLAN',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded, size: 20),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCarousel() {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemCount: _carouselImages.length,
              itemBuilder: (context, index) {
                return CachedNetworkImage(
                  imageUrl: _carouselImages[index],
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Theme.of(context).brightness == Brightness.dark 
                        ? Colors.white10 
                        : Colors.black12,
                  ),
                );
              },
            ),
            // Gradient Overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black26, Colors.black.withOpacity(0.6)],
                ),
              ),
            ),
            // Text Content on Carousel
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Plan Your Dream Trip', 
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Always white on image overlay
                    ),
                  ),
                ],
              ),
            ),
            // Indicators
            Positioned(
              bottom: 20,
              right: 20,
              child: Row(
                children: List.generate(_carouselImages.length, (index) {
                  return Container(
                    margin: const EdgeInsets.only(left: 6),
                    width: _currentPage == index ? 20 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _currentPage == index 
                          ? TravelPlannerStyles.primaryCyan 
                          : (Theme.of(context).brightness == Brightness.dark 
                              ? Colors.white30 
                              : Colors.white70),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGeneratingState() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated Icon
          TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(seconds: 1),
            builder: (context, value, child) {
              return Transform.scale(
                scale: 0.8 + (value * 0.2),
                child: Icon(Icons.auto_awesome, size: 80, color: TravelPlannerStyles.primaryCyan),
              );
            },
          ),
          const SizedBox(height: 32),
          Text(
            'AI is creating your trip...',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).textTheme.titleLarge?.color,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              _generatingStep,
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6), 
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32),
          // Progress Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: _progress,
                    backgroundColor: isDark ? Colors.white10 : Colors.black12,
                    valueColor: AlwaysStoppedAnimation<Color>(TravelPlannerStyles.primaryCyan),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${(_progress * 100).toInt()}%',
                  style: TextStyle(color: TravelPlannerStyles.primaryCyan, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Shimmer.fromColors(
            baseColor: TravelPlannerStyles.primaryCyan.withOpacity(0.3),
            highlightColor: TravelPlannerStyles.primaryCyan.withOpacity(0.1),
            child: Container(
              width: 200,
              height: 4,
              decoration: BoxDecoration(
                color: TravelPlannerStyles.primaryCyan,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Powered by Gemini 2.5 Flash\nGrounding with Google Search...',
            style: TextStyle(
              fontSize: 12, 
              color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.4),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAIFeature(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(
            Icons.check_circle, 
            color: Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.8), 
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            text, 
            style: TextStyle(
              color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7), 
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputCard({required String title, required Widget child}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  Colors.white.withOpacity(0.12),
                  Colors.white.withOpacity(0.05),
                ]
              : [
                  Colors.black.withOpacity(0.03),
                  Colors.black.withOpacity(0.01),
                ],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.15) : Colors.black.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle(title),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.9),
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildBudgetItem(String emoji, String amount) {
    return Column(
      children: [
        Text(emoji, style: TextStyle(fontSize: 18)),
        Text('₹$amount', style: TextStyle(
          fontSize: 11, 
          fontWeight: FontWeight.bold, 
          color: Theme.of(context).textTheme.bodyLarge?.color,
        )),
      ],
    );
  }

  Widget _buildToggle(String title, String desc, bool value, Function(bool) onChanged) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark 
            ? Colors.white.withOpacity(0.05) 
            : Colors.black.withOpacity(0.03),
        border: Border.all(
          color: isDark 
              ? Colors.white.withOpacity(0.1) 
              : Colors.black.withOpacity(0.1),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                )),
                const SizedBox(height: 2),
                Text(desc, style: TextStyle(
                  fontSize: 11, 
                  color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.5),
                )),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: TravelPlannerStyles.primaryCyan,
            inactiveTrackColor: Colors.white10,
          ),
        ],
      ),
    );
  }

  void _generatePlan() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isGenerating = true;
        _progress = 0;
      });

      try {
        final plan = await GeminiService.generateTripPlan(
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
              // Increment progress slightly for each step
              if (_progress < 0.9) _progress += 0.1;
            });
          },
        );

        if (mounted) {
          setState(() => _progress = 1.0);
          await Future.delayed(const Duration(milliseconds: 500));
          
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => AIPlannerResultPage(planData: plan),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _isGenerating = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${e.toString()}'),
              backgroundColor: Colors.red,
              action: SnackBarAction(
                label: 'Retry',
                textColor: Colors.white,
                onPressed: _generatePlan,
              ),
            ),
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _destinationController.dispose();
    _budgetController.dispose();
    _pageController.dispose();
    _carouselTimer?.cancel();
    super.dispose();
  }
}
