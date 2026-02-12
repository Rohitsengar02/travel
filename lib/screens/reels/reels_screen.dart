import 'package:flutter/material.dart';
import '../../models/reel_model.dart';
import '../../widgets/reels/reel_item.dart';
import 'create_reel_screen.dart';
import 'saved_reels_screen.dart';

class ReelsScreen extends StatefulWidget {
  final bool isActive;
  const ReelsScreen({super.key, this.isActive = false});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  final PageController _pageController = PageController();
  final List<ReelModel> _reels = ReelModel.dummyReels;
  final ValueNotifier<bool> _isMutedNotifier = ValueNotifier(false);

  @override
  void dispose() {
    _pageController.dispose();
    _isMutedNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          ValueListenableBuilder<bool>(
            valueListenable: _isMutedNotifier,
            builder: (context, isMuted, child) {
              return IconButton(
                icon: Icon(isMuted ? Icons.volume_off : Icons.volume_up),
                onPressed: () {
                  _isMutedNotifier.value = !_isMutedNotifier.value;
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CreateReelScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            onPressed: () {
               Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SavedReelsScreen()),
              );
            },
          ),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: _reels.length,
        itemBuilder: (context, index) {
          return ReelItem(
            reel: _reels[index],
            volumeNotifier: _isMutedNotifier,
            isActive: widget.isActive,
          );
        },
      ),
    );
  }
}
