import 'package:flutter/material.dart';
import '../../models/reel_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class SavedReelsScreen extends StatelessWidget {
  const SavedReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Saved Reels", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(2),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 2,
          crossAxisSpacing: 2,
          childAspectRatio: 0.6,
        ),
        itemCount: ReelModel.dummyReels.length, // Just using dummy data for preview
        itemBuilder: (context, index) {
          final reel = ReelModel.dummyReels[index];
          return Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: reel.thumbnailUrl,
                fit: BoxFit.cover,
              ),
              const Positioned(
                bottom: 4,
                left: 4,
                child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 20),
              ),
            ],
          );
        },
      ),
    );
  }
}
