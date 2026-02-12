
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Help & Support"),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "How can we help you?",
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Find answers or contact our support team",
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
          
          _buildSection(
            context,
            "Help Center",
            [
              _buildHelpItem(context, 'FAQs', Icons.help_outline, 'Frequently asked questions', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const FAQScreen()));
              }),
              _buildHelpItem(context, 'Getting Started Guide', Icons.play_circle_outline, 'Learn how to use the app', () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Opening guide...")),
                );
              }),
              _buildHelpItem(context, 'Feature Tutorials', Icons.school_outlined, 'Video tutorials and tips', () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Tutorials - Coming soon")),
                );
              }),
            ],
          ),
          
          _buildSection(
            context,
            "Contact Support",
            [
              _buildHelpItem(context, 'Live Chat', Icons.chat_bubble_outline, 'Chat with support team', () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Opening chat...")),
                );
              }),
              _buildHelpItem(context, 'Email Support', Icons.email_outlined, 'support@aitravel.com', () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Opening email client...")),
                );
              }),
              _buildHelpItem(context, 'Report a Bug', Icons.bug_report_outlined, 'Help us improve the app', () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Bug report form - Coming soon")),
                );
              }),
            ],
          ),
          
          _buildSection(
            context,
            "Feedback",
            [
              _buildHelpItem(context, 'Rate Our App', Icons.star_outline, 'Share your experience', () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Thank you for your feedback!")),
                );
              }),
              _buildHelpItem(context, 'Suggest a Feature', Icons.lightbulb_outline, 'Share your ideas with us', () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Feature suggestion - Coming soon")),
                );
              }),
            ],
          ),
          
          const SizedBox(height: 80),
        ],
      ),
    );
  }
  
  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
        ),
        ...children,
        const Divider(height: 32),
      ],
    );
  }
  
  Widget _buildHelpItem(BuildContext context, String title, IconData icon, String subtitle, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
}

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = [
      {'q': 'How do I create a travel plan?', 'a': 'Go to the AI Planner tab, enter your destination and preferences, and the AI will generate a personalized plan for you.'},
      {'q': 'Can I share my trips with friends?', 'a': 'Yes! You can share your trips in the Community tab by creating a post with photos and details.'},
      {'q': 'How does fitness tracking work?', 'a': 'The app tracks your steps, distance, and activities during trips. You can view your progress in the Fitness tab.'},
      {'q': 'Is my data secure?', 'a': 'Yes, we use industry-standard encryption and never share your personal data without permission.'},
      {'q': 'How do I join a travel group?', 'a': 'Browse groups in the Community tab, find one that matches your interests, and tap "Join Group".'},
    ];
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("FAQs"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ExpansionTile(
              title: Text(
                faqs[index]['q']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    faqs[index]['a']!,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
