
import 'package:flutter/material.dart';
import '../../models/community_post.dart';
import 'widgets/post_card.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PostDetailScreen extends StatefulWidget {
  final CommunityPost post;

  const PostDetailScreen({super.key, required this.post});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final TextEditingController _commentController = TextEditingController();
  final List<Comment> _comments = [
    Comment(
      userId: 'u10',
      userName: 'David Kim',
      userAvatar: 'https://i.pravatar.cc/150?img=10',
      text: 'This looks absolutely stunning! How was the weather?',
      timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
     Comment(
      userId: 'u11',
      userName: 'Sarah Jenkins',
      userAvatar: 'https://i.pravatar.cc/150?img=11',
      text: 'Adding this to my bucket list. Thanks for sharing!',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
  ];

  void _addComment() {
    if (_commentController.text.isEmpty) return;
    setState(() {
      _comments.insert(0, Comment(
        userId: 'me',
        userName: 'You',
        userAvatar: 'https://i.pravatar.cc/150?img=12', // Current user
        text: _commentController.text,
      ));
      _commentController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Post"),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  PostCard(post: widget.post),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Comments (${_comments.length})",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _comments.length,
                    itemBuilder: (context, index) {
                      final comment = _comments[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(comment.userAvatar),
                        ),
                        title: Text(comment.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(comment.text),
                            const SizedBox(height: 4),
                            // Interaction row
                            Row(
                              children: [
                                Text("Reply", style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                                const SizedBox(width: 16),
                                const Icon(Icons.favorite_border, size: 14, color: Colors.grey),
                              ],
                            )
                          ],
                        ),
                        trailing: Text(
                          "${DateTime.now().difference(comment.timestamp).inMinutes}m",
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 100), // Space for input
                ],
              ),
            ),
          ),
          
          // Comment Input
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2))],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 16,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: const InputDecoration(
                        hintText: "Add a comment...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _addComment,
                    icon: Icon(Icons.send, color: Theme.of(context).primaryColor),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
