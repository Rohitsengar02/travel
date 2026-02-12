
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../data/mock_community_data.dart';
import '../../models/community_post.dart';
import 'widgets/post_card.dart';

class UserProfileScreen extends StatelessWidget {
  final String userId;
  final String userName;
  final String userAvatar;

  const UserProfileScreen({
    super.key,
    required this.userId,
    required this.userName,
    required this.userAvatar,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userPosts = mockPosts.where((p) => p.userId == userId || p.userName == userName).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(userName),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 24),
            // Profile Header
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(userAvatar),
            ),
            const SizedBox(height: 16),
            Text(
              userName,
              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              "Travel Enthusiast 🌍 | Foodie 🍕",
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            
            // Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat(context, "Posts", "${userPosts.length}"),
                _buildStat(context, "Followers", "1.2k"),
                _buildStat(context, "Following", "450"),
              ],
            ),
            const SizedBox(height: 24),
            
            // Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Follow"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: OutlinedButton(
                      onPressed: null,
                      child: Text("Message"),
                    ),
                  ),
                ],
              ),
            ),
             const SizedBox(height: 24),
             
             // Content Tabs
             DefaultTabController(
               length: 3,
               child: Column(
                 children: [
                   const TabBar(
                     tabs: [
                       Tab(icon: Icon(Icons.grid_on)),
                       Tab(icon: Icon(Icons.favorite_border)),
                       Tab(icon: Icon(Icons.bookmark_border)),
                     ],
                   ),
                   SizedBox(
                     height: 500, // Fixed height for simplicity in nested scroll
                     child: TabBarView(
                       children: [
                         _buildGrid(userPosts),
                         const Center(child: Text("No favorites yet")),
                         const Center(child: Text("No saved items")),
                       ],
                     ),
                   )
                 ],
               ),
             )
          ],
        ),
      ),
    );
  }

  Widget _buildStat(BuildContext context, String label, String value) {
    return Column(
      children: [
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
      ],
    );
  }

  Widget _buildGrid(List<CommunityPost> posts) {
     if (posts.isEmpty) {
       return const Center(child: Text("No posts yet"));
     }
     return GridView.builder(
       padding: const EdgeInsets.all(2),
       itemCount: posts.length,
       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
         crossAxisCount: 3,
         crossAxisSpacing: 2,
         mainAxisSpacing: 2,
       ),
       itemBuilder: (context, index) {
         return CachedNetworkImage(
           imageUrl: posts[index].imageUrls.first,
           fit: BoxFit.cover,
         );
       },
     );
  }
}
