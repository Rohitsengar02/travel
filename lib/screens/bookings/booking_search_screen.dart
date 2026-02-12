import 'package:flutter/material.dart';
import 'dart:ui';

enum BookingType { flight, hotel, train, bus, cab, visa, insurance }

class BookingSearchScreen extends StatefulWidget {
  final BookingType bookingType;
  final String title;

  const BookingSearchScreen({super.key, required this.bookingType, required this.title});

  @override
  State<BookingSearchScreen> createState() => _BookingSearchScreenState();
}

class _BookingSearchScreenState extends State<BookingSearchScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _promptController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  bool _isGenerating = false;
  List<Map<String, String>> _aiResults = [];
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color accentColor = _getThemeColor();
    
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: accentColor.withOpacity(0.5), width: 1),
              ),
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, color: accentColor, size: 14),
                  const SizedBox(width: 8),
                  Text("AI ${widget.title} Agent", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // 1. Dynamic Background
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF0F0F0F),
                    accentColor.withOpacity(0.15),
                    const Color(0xFF0F0F0F),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
          // Abstract Shapes
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accentColor.withOpacity(0.1),
                boxShadow: [
                  BoxShadow(color: accentColor.withOpacity(0.2), blurRadius: 100, spreadRadius: 20),
                ],
              ),
            ),
          ),

          // 2. Main Content
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        // Hero Text
                        Text(
                          "Describe your perfect\n${widget.title} plan.",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white.withOpacity(0.9),
                            height: 1.1,
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 30),
                        
                        // Glass Input Panel
                        _buildGlassInputPanel(accentColor),
                        
                        const SizedBox(height: 40),

                        // Results Area
                        if (_isGenerating) 
                          _buildModernLoading(accentColor)
                        else if (_aiResults.isNotEmpty)
                          _buildResultsList(accentColor)
                        else
                          _buildEmptyState(accentColor),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(Color accentColor) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.auto_awesome_outlined, color: accentColor.withOpacity(0.8), size: 40),
            ),
            const SizedBox(height: 20),
            Text(
              "AI Ready to Plan",
              style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Tell us where you want to go above,\nand we'll find the best options.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassInputPanel(Color accentColor) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 30,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Destination Input
              Text("Where are you going?", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search_rounded, color: accentColor, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _locationController,
                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                        decoration: const InputDecoration(
                          hintText: "Enter City or Region...",
                          hintStyle: TextStyle(color: Colors.white24),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // AIS Prompt Input
              Text("Any specific preferences?", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: TextField(
                  controller: _promptController,
                  style: const TextStyle(color: Colors.white, height: 1.5),
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: _getPromptHint(),
                    hintStyle: const TextStyle(color: Colors.white54),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Action Button
              GestureDetector(
                onTap: _startAISearch,
                child: Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [accentColor, accentColor.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: accentColor.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8)),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                      const SizedBox(width: 12),
                      const Text(
                        "Generate Options", 
                        style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernLoading(Color accentColor) {
    return Center(
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 80, height: 80,
                child: CircularProgressIndicator(color: accentColor.withOpacity(0.3), strokeWidth: 4),
              ),
               SizedBox(
                width: 60, height: 60,
                child: CircularProgressIndicator(color: accentColor, strokeWidth: 2),
              ),
              Icon(Icons.auto_awesome, color: accentColor, size: 30),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            "AI is crafting your plan...",
            style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            "Analyzing ${_locationController.text} for best matches",
            style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsList(Color accentColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Top Recommended", style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 18, fontWeight: FontWeight.bold)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: const Text("3 results", style: TextStyle(color: Colors.white70, fontSize: 12)),
            )
          ],
        ),
        const SizedBox(height: 16),
        ..._aiResults.asMap().entries.map((entry) {
          int idx = entry.key;
          var result = entry.value;
          return _buildResultCard(result, accentColor, idx);
        }),
      ],
    );
  }

  Widget _buildResultCard(Map<String, String> data, Color accentColor, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E), // Solid dark grey for better contrast
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(_getIconForType(), color: accentColor, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(data['title']!, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(data['subtitle']!, style: const TextStyle(color: Colors.white, fontSize: 13)), // Fully white for visibility
                        ],
                      ),
                    ),
                    Text(data['price']!, style: TextStyle(color: accentColor, fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 20),
                const Divider(color: Colors.white24, height: 1), // Brighter divider
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: (data['tags']!).split(',').map((tag) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1), // Slightly brighter background
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: Text(tag.trim(), style: const TextStyle(color: Colors.white, fontSize: 11)), // Fully white text
                  )).toList(),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: const Text("View Details", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Logic Helpers (Same as before) ---
  Color _getThemeColor() {
    switch (widget.bookingType) {
      case BookingType.flight: return const Color(0xFF4F46E5);
      case BookingType.hotel: return const Color(0xFFE11D48);
      case BookingType.train: return const Color(0xFF0D9488);
      case BookingType.bus: return const Color(0xFFD97706);
      case BookingType.cab: return const Color(0xFFF59E0B);
      default: return const Color(0xFF6366F1);
    }
  }

  IconData _getIconForType() {
    switch (widget.bookingType) {
      case BookingType.flight: return Icons.flight;
      case BookingType.hotel: return Icons.hotel;
      case BookingType.train: return Icons.train;
      case BookingType.bus: return Icons.directions_bus;
      case BookingType.cab: return Icons.local_taxi;
      default: return Icons.confirmation_number;
    }
  }

  String _getPromptHint() {
    switch (widget.bookingType) {
      case BookingType.flight: return "e.g. Non-stop to Mumbai, under ₹5000, morning flight...";
      case BookingType.hotel: return "e.g. 5-star near Eiffel Tower, sea view, breakfast included...";
      case BookingType.train: return "e.g. Vande Bharat, AC Chair Car, window seat...";
      case BookingType.bus: return "e.g. Sleeper bus, Volvo AC, evening departure...";
      case BookingType.cab: return "e.g. SUV for 6 people, round trip, pet friendly...";
      case BookingType.visa: return "e.g. Tourist visa for Dubai, 30 days, express processing...";
      case BookingType.insurance: return "e.g. Medical coverage, adventure sports, flight cancellation...";
      default: return "e.g. Cheapest option, best rated...";
    }
  }

  void _startAISearch() {
    if (_locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Please enter a destination city/region first"),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ));
      return;
    }
    setState(() {
      _isGenerating = true;
      _aiResults = [];
    });

    _animationController.repeat();

    // Simulate AI Latency
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isGenerating = false;
          _aiResults = _generateMockData();
        });
        _animationController.reset();
      }
    });
  }

  List<Map<String, String>> _generateMockData() {
    final loc = _locationController.text;
    switch (widget.bookingType) {
      case BookingType.flight:
        return [
          {"title": "IndiGo 6E-204", "price": "₹4,500", "subtitle": "Non-stop • 2h 15m to $loc", "tags": "Economy, Value Choice, On-time"},
          {"title": "Air India AI-809", "price": "₹5,200", "subtitle": "1 Stop • 4h 30m to $loc", "tags": "Meals Included, Baggage Check-in"},
          {"title": "Vistara UK-993", "price": "₹6,800", "subtitle": "Non-stop • 2h 10m to $loc", "tags": "Premium Economy, Lounge Access"},
        ];
      case BookingType.hotel:
        return [
          {"title": "Grand Hyatt $loc", "price": "₹12,000/n", "subtitle": "5 Star • City Center", "tags": "Luxury, Spa, Pool, Breakfast"},
          {"title": "The $loc Residency", "price": "₹4,500/n", "subtitle": "4 Star • Near Airport", "tags": "Business Friendly, Gym, Wifi"},
          {"title": "Zostel $loc", "price": "₹1,200/n", "subtitle": "Hostel • Backpacker Friendly", "tags": "Social Vibes, Budget, Shared Room"},
        ];
      case BookingType.train:
        return [
          {"title": "Vande Bharat Exp", "price": "₹2,100", "subtitle": "5h 30m to $loc • Chair Car", "tags": "Superfast, Meals, Wifi"},
          {"title": "Rajdhani Express", "price": "₹3,200", "subtitle": "16h 30m to $loc • AC 1st Class", "tags": "Sleeping, Meals, Premium"},
          {"title": "Shatabdi Express", "price": "₹1,500", "subtitle": "6h 10m to $loc • AC Chair", "tags": "Day Travel, AC, Seating"},
        ];
      case BookingType.bus:
        return [
          {"title": "ZingBus Premier", "price": "₹1,200", "subtitle": "Volvo 9600 • AC Sleeper to $loc", "tags": "Luxury, Charging Points, Water"},
          {"title": "IntrCity SmartBus", "price": "₹950", "subtitle": "Scania Multi-Axle to $loc", "tags": "Reliable, Washroom, Tracking"},
          {"title": "State Transport", "price": "₹600", "subtitle": "Standard Non-AC to $loc", "tags": "Budget, Government, Frequent"},
        ];
      case BookingType.cab:
        return [
          {"title": "Uber Intercity", "price": "₹3,500", "subtitle": "Sedan • 4 Seats to $loc", "tags": "Door-to-Door, AC, Private"},
          {"title": "Ola Outstation", "price": "₹4,200", "subtitle": "SUV • 6 Seats to $loc", "tags": "Spacious, Family, Luggage"},
          {"title": "Shared Cab", "price": "₹800", "subtitle": "Seat Basis to $loc", "tags": "Budget, Shared, Fixed Points"},
        ];
      case BookingType.visa:
        return [
          {"title": "Tourist Valid - 30 Days", "price": "₹2,500", "subtitle": "Processing: 3-5 Days for $loc", "tags": "Standard, Digital Photo, Easy"},
          {"title": "Express Entry Visa", "price": "₹5,500", "subtitle": "Processing: 24 Hours for $loc", "tags": "Priority, Fast Track, Business"},
          {"title": "Long Term Stay", "price": "₹9,000", "subtitle": "Valid: 5 Years for $loc", "tags": "Multiple Entry, Student, Frequent"},
        ];
      case BookingType.insurance:
        return [
          {"title": "Comprehensive Travel Shield", "price": "₹800", "subtitle": "Medical + Baggage for $loc Trip", "tags": "Recommended, \$100k Coverage, Covid-19"},
          {"title": "Flight & Trip Protect", "price": "₹450", "subtitle": "Cancellation & Delay for $loc", "tags": "Flight Only, Delay Cover"},
          {"title": "Adventure Sports Add-on", "price": "₹1,200", "subtitle": "Medical + Sports for $loc", "tags": "Scuba, Trekking, Skiiing"},
        ];
      default:
        return [
           {"title": "Premium Option", "price": "₹2,000", "subtitle": "Best available plan", "tags": "Recommended, High Rated"},
        ];
    }
  }
}
