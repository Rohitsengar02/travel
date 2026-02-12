
import 'package:flutter/material.dart';
import '../../data/mock_community_data.dart';
import 'widgets/post_card.dart';

class SavedPostsScreen extends StatelessWidget {
  const SavedPostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock saved posts (filter first 2 for demo)
    final savedPosts = mockPosts.take(2).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Trips"),
      ),
      body: savedPosts.isEmpty 
          ? const Center(child: Text("No saved trips yet"))
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: savedPosts.length,
              itemBuilder: (context, index) {
                return PostCard(post: savedPosts[index]);
              },
            ),
    );
  }
}
