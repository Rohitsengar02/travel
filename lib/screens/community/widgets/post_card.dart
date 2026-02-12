
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:intl/intl.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../../models/community_post.dart';
import '../full_screen_image_viewer.dart';
import '../post_detail_screen.dart';
import '../user_profile_screen.dart';

class PostCard extends StatefulWidget {
  final CommunityPost post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  int _currentImageIndex = 0;
  late bool _isLiked;
  late int _likeCount;
  late bool _isSaved;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.post.isLiked;
    _likeCount = widget.post.likes;
    _isSaved = widget.post.isSaved;  
  }

  void _openPostDetail() {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => PostDetailScreen(post: widget.post),
    ));
  }

  void _navigateToProfile() {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => UserProfileScreen(
        userId: widget.post.userId,
        userName: widget.post.userName,
        userAvatar: widget.post.userAvatar,
      ),
    ));
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      if (_isLiked) {
        _likeCount++;
      } else {
        _likeCount--;
      }
    });
  }

  void _toggleSave() {
    setState(() {
      _isSaved = !_isSaved;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isSaved ? "Post saved!" : "Post removed from saved"),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _sharePost() {
    Share.share(
      "Check out this amazing trip to ${widget.post.destination} by ${widget.post.userName}! \n\n${widget.post.description}",
      subject: "Trip to ${widget.post.destination}"
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(24), 
        boxShadow: [
           BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Header (User Info)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                GestureDetector(
                  onTap: _navigateToProfile,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Colors.purple, Colors.orange, Colors.red],
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(widget.post.userAvatar),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: _navigateToProfile,
                        child: Row(
                          children: [
                            Text(
                              widget.post.userName,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.verified, color: Colors.blue, size: 14),
                          ],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "${_formatTime(widget.post.timestamp)} • ${widget.post.destination}",
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz),
                  onPressed: () {},
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ],
            ),
          ),

          // 2. Image Carousel
          GestureDetector(
             onTap: () {
               Navigator.push(context, MaterialPageRoute(
                 builder: (_) => FullScreenImageViewer(
                   imageUrls: widget.post.imageUrls,
                   initialIndex: _currentImageIndex,
                 ),
               ));
             },
             onDoubleTap: _toggleLike,
             child: Stack(
               children: [
                 AspectRatio(
                    aspectRatio: 1, // Square aesthetic
                    child: PageView.builder(
                      itemCount: widget.post.imageUrls.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentImageIndex = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        return CachedNetworkImage(
                          imageUrl: widget.post.imageUrls[index],
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Shimmer.fromColors(
                            baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
                            highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
                            child: Container(color: Colors.white),
                          ),
                          errorWidget: (context, url, error) => const Icon(Icons.error),
                        );
                      },
                    ),
                 ),
                 // Elegant Page Indicator
                 if (widget.post.imageUrls.length > 1)
                   Positioned(
                     bottom: 20,
                     left: 0,
                     right: 0,
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: List.generate(
                         widget.post.imageUrls.length,
                         (index) => Container(
                           margin: const EdgeInsets.symmetric(horizontal: 2),
                           width: _currentImageIndex == index ? 24 : 6,
                           height: 6,
                           decoration: BoxDecoration(
                             color: _currentImageIndex == index ? Colors.white : Colors.white54,
                             borderRadius: BorderRadius.circular(3),
                           ),
                         ),
                       ),
                     ),
                   ),
                 // Budget & Duration Overlay
                 Positioned(
                   top: 16,
                   left: 16,
                   child: Container(
                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                     decoration: BoxDecoration(
                       color: Colors.black.withOpacity(0.6),
                       borderRadius: BorderRadius.circular(20),
                     ),
                     child: Row(
                       mainAxisSize: MainAxisSize.min,
                       children: [
                         const Icon(Icons.timer_outlined, color: Colors.white, size: 14),
                         const SizedBox(width: 4),
                         Text(widget.post.duration, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                         const SizedBox(width: 12),
                         const Icon(Icons.currency_rupee, color: Colors.white, size: 14),
                         Text("${widget.post.budget.toInt()}", style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                       ],
                     ),
                   ),
                 ),
               ],
             ),
          ),

          // 3. Action Buttons & Rating
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                _buildActionButton(
                   _isLiked ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.heart, 
                   _isLiked ? Colors.red : theme.iconTheme.color!,
                   "$_likeCount",
                   onTap: _toggleLike,
                ),
                const SizedBox(width: 20),
                _buildActionButton(
                  FontAwesomeIcons.comment, 
                  theme.iconTheme.color!,
                  "${widget.post.comments}",
                  onTap: _openPostDetail,
                ),
                const SizedBox(width: 20),
                _buildActionButton(
                  FontAwesomeIcons.paperPlane, 
                  theme.iconTheme.color!,
                  "",
                   onTap: _sharePost,
                ), 
                const Spacer(),
                // Star Rating Display
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(widget.post.rating.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _isSaved ? FontAwesomeIcons.solidBookmark : FontAwesomeIcons.bookmark,
                    color: _isSaved ? theme.primaryColor : theme.iconTheme.color,
                    size: 20,
                  ),
                  onPressed: _toggleSave,
                ),
              ],
            ),
          ),

          // 4. Description & Trip Review
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: _openPostDetail,
                  child: RichText(
                    text: TextSpan(
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                      children: [
                        TextSpan(
                          text: "${widget.post.userName} ",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: widget.post.description),
                      ],
                    ),
                  ),
                ),
                
                // Best Time Recommendation
                if (widget.post.bestTime != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: theme.colorScheme.primary.withOpacity(0.1)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.lightbulb_outline, color: theme.colorScheme.primary, size: 18),
                        const SizedBox(width: 8),
                        const Text("Best Time: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        Text(widget.post.bestTime!, style: const TextStyle(fontSize: 13)),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 12),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: widget.post.tags.map((tag) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "#$tag",
                      style: TextStyle(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  )).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, Color color, String label, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          if (label.isNotEmpty) ...[
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          ]
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inHours < 1) return "${diff.inMinutes}m ago";
    if (diff.inHours < 24) return "${diff.inHours}h ago";
    return DateFormat.MMMd().format(time);
  }
}
