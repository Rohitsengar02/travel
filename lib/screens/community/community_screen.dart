
import 'package:flutter/material.dart';
import '../../data/mock_community_data.dart';
import 'widgets/post_card.dart';
import 'widgets/post_category_bottom_sheet.dart';
import 'create_post_screen.dart';
import 'saved_posts_screen.dart';
import 'challenges_tab.dart';
import 'challenges_tab.dart';

import 'upload_challenge_form_screen.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  String _selectedTab = 'Feed';
  final List<String> _tabs = ['Feed', 'Challenges'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 80.0), // Shift up to avoid nav bar
        child: _selectedTab == 'Challenges' ? FloatingActionButton.extended(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const UploadChallengeFormScreen()));
            },
            backgroundColor: theme.colorScheme.primary,
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text("Create Challenge", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ) : FloatingActionButton.extended(
            onPressed: _showPostOptions,
            backgroundColor: theme.colorScheme.primary,
            icon: const Icon(Icons.add_photo_alternate_outlined, color: Colors.white),
            label: const Text("Post to Community", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // 1. Custom App Bar with Tabs
            SliverAppBar(
              floating: true,
              pinned: true,
              expandedHeight: 120,
              backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
              elevation: 0,
              title: Text(
                "Explore Community",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
              ),
              centerTitle: false,
              actions: [
                IconButton(
                  onPressed: (){}, 
                  icon: const Icon(Icons.search, size: 24),
                ),
                IconButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const SavedPostsScreen()));
                  }, 
                  icon: const Icon(Icons.bookmark_outline, size: 24),
                ),
                const SizedBox(width: 8),
              ],
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(60),
                child: Container(
                  height: 45,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _tabs.length,
                    itemBuilder: (context, index) {
                      final tab = _tabs[index];
                      final isSelected = _selectedTab == tab;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedTab = tab),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? theme.colorScheme.primary : theme.cardColor,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: isSelected ? [
                              BoxShadow(
                                color: theme.colorScheme.primary.withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              )
                            ] : [],
                          ),
                          child: Text(
                            tab,
                            style: TextStyle(
                              color: isSelected ? Colors.white : theme.textTheme.bodyMedium?.color?.withOpacity(0.6),
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            
            // 3. Tab Content
            switch (_selectedTab) {
              'Challenges' => const SliverToBoxAdapter(child: ChallengesTab()),
              'Feed' || _ => SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (index == 0) return _buildCreatePostHeader(context);
                        if (index == 1) return _buildFeaturedBanner(context);
                        return PostCard(post: mockPosts[index - 2]);
                      },
                      childCount: mockPosts.length + 2,
                    ),
                  ),
                ),
            },

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  void _showPostOptions() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const PostCategoryBottomSheet(),
    );

    if (result != null && mounted) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const CreatePostScreen()));
    }
  }

  Widget _buildCreatePostHeader(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: _showPostOptions,
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 24),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=me'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  "What's your travel story?",
                  style: TextStyle(
                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Icon(Icons.add_photo_alternate, color: theme.colorScheme.primary),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedBanner(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      height: 180,
      width: double.infinity,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.network(
              'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=1200&q=80',
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.greenAccent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text("WEEKLY CHALLENGE", style: TextStyle(color: Colors.black, fontSize: 9, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 8),
                const Text("Highest Peak\nof the Month", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text("See details", style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward, color: Colors.white, size: 14),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
