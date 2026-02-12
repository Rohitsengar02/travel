import 'package:flutter/material.dart';

class ReelActionButtons extends StatelessWidget {
  final int likes;
  final int comments;
  final bool isLiked;
  final bool isSaved;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onShare;
  final VoidCallback onSave;
  final VoidCallback onPlanWithAI;

  const ReelActionButtons({
    super.key,
    required this.likes,
    required this.comments,
    required this.isLiked,
    required this.isSaved,
    required this.onLike,
    required this.onComment,
    required this.onShare,
    required this.onSave,
    required this.onPlanWithAI,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildActionButton(
          context,
          icon: isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          color: isLiked ? Colors.redAccent : Colors.white,
          label: _formatNumber(likes + (isLiked ? 1 : 0)), // Optimistic update
          onTap: onLike,
        ),
        const SizedBox(height: 20),
        _buildActionButton(
          context,
          icon: Icons.chat_bubble_outline_rounded,
          label: _formatNumber(comments),
          onTap: onComment,
        ),
        const SizedBox(height: 20),
        _buildActionButton(
          context,
          icon: Icons.send_rounded, // Paper plane style
          label: 'Share',
          onTap: onShare,
        ),
        const SizedBox(height: 20),
        _buildActionButton(
          context,
          icon: isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          color: isSaved ? Colors.yellowAccent : Colors.white,
          label: 'Save',
          onTap: onSave,
        ),
        const SizedBox(height: 20),
        // Special "Plan with AI" button
        GestureDetector(
          onTap: onPlanWithAI,
          child: Column(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.purpleAccent, Colors.blueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.4),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Plan AI',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  shadows: [Shadow(color: Colors.black54, blurRadius: 4)],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context,
      {required IconData icon, required String label, required VoidCallback onTap, Color color = Colors.white}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 32,
            shadows: const [Shadow(color: Colors.black54, blurRadius: 10)],
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              shadows: [Shadow(color: Colors.black54, blurRadius: 4)],
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}k';
    }
    return number.toString();
  }
}
