import 'dart:async';
import 'package:flutter/material.dart';
import '../../models/reel_model.dart';
import 'reel_action_buttons.dart';
import 'reel_info_overlay.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'reel_comment_sheet.dart';
import 'reel_share_sheet.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

class ReelItem extends StatefulWidget {
  final ReelModel reel;
  final ValueNotifier<bool>? volumeNotifier;
  final bool isActive;

  const ReelItem({super.key, required this.reel, this.volumeNotifier, this.isActive = true});

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> with WidgetsBindingObserver {
  late VideoPlayerController _videoController;
  bool _isPlaying = true;
  bool _isLiked = false;
  bool _isSaved = false;
  
  // State for volume icon animation
  bool _showPlayPauseIcon = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeVideo();
    widget.volumeNotifier?.addListener(_onVolumeChange);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      if (_videoController.value.isPlaying) {
        _videoController.pause();
      }
    } else if (state == AppLifecycleState.resumed) {
      if (widget.isActive && _isPlaying) {
         _videoController.play();
      }
    }
  }

  void _onVolumeChange() {
    if (_videoController.value.isInitialized) {
      _videoController.setVolume(widget.volumeNotifier!.value ? 0 : 1);
    }
  }

  void _initializeVideo() {
    _videoController = VideoPlayerController.networkUrl(Uri.parse(widget.reel.videoUrl))
      ..initialize().then((_) {
        setState(() {});
        _videoController.setLooping(true);
        
        // Only play if the screen is actively currently viewed
        if (widget.isActive) {
           _videoController.play();
        }

        // Set initial volume based on global state
        if (widget.volumeNotifier != null) {
          _videoController.setVolume(widget.volumeNotifier!.value ? 0 : 1);
        } else {
          _videoController.setVolume(1);
        }
      })
      ..addListener(() {
        if (_videoController.value.isPlaying != _isPlaying) {
          setState(() {
            _isPlaying = _videoController.value.isPlaying;
          });
        }
      });
  }

  @override
  void didUpdateWidget(ReelItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive != widget.isActive) {
      if (!widget.isActive) {
        if (_videoController.value.isPlaying) {
          _videoController.pause();
        }
      } else {
        if (!_videoController.value.isPlaying && _isPlaying) {
          _videoController.play();
        }
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.volumeNotifier?.removeListener(_onVolumeChange);
    _videoController.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_videoController.value.isPlaying) {
        _videoController.pause();
        _isPlaying = false;
      } else {
        _videoController.play();
        _isPlaying = true;
      }
      _showPlayPauseIcon = true;
    });
    
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() => _showPlayPauseIcon = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.reel.id),
      onVisibilityChanged: (visibilityInfo) {
        var visiblePercentage = visibilityInfo.visibleFraction * 100;
        if (visiblePercentage > 50) {
           if (!_videoController.value.isPlaying && _isPlaying) {
             _videoController.play();
           }
        } else {
          if (_videoController.value.isPlaying) {
            _videoController.pause();
          }
        }
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Video Layer
          GestureDetector(
            onTap: _togglePlayPause,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (_videoController.value.isInitialized)
                  FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _videoController.value.size.width,
                      height: _videoController.value.size.height,
                      child: VideoPlayer(_videoController),
                    ),
                  )
                else
                  CachedNetworkImage(
                    imageUrl: widget.reel.thumbnailUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(color: Colors.black),
                    errorWidget: (context, url, error) => Container(color: Colors.grey[900]),
                  ),
                
                // Animated Play/Pause Icon Overlay
                if (_showPlayPauseIcon)
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isPlaying ? Icons.play_arrow_rounded : Icons.pause_rounded,
                        color: Colors.white,
                        size: 48,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // 2. Gradient Overlay for readability
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.black12,
                    Colors.black54,
                    Colors.black87,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.6, 0.8, 0.9, 1.0],
                ),
              ),
            ),
          ),

          // 3. Right Action Buttons
          Positioned(
            right: 16,
            bottom: 100, // Above nav bar
            child: ReelActionButtons(
              likes: widget.reel.likes,
              comments: widget.reel.comments,
              isLiked: _isLiked,
              isSaved: _isSaved,
              onLike: () {
                setState(() {
                  _isLiked = !_isLiked;
                });
              },
              onComment: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => const ReelCommentSheet(),
                );
              },
              onShare: () {
                 showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  builder: (context) => const ReelShareSheet(),
                );
              },
              onSave: () {
                setState(() {
                  _isSaved = !_isSaved;
                });
                if (_isSaved) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Reel Saved!")),
                  );
                }
              },
              onPlanWithAI: () {
                 ScaffoldMessenger.of(context).showSnackBar(
                   const SnackBar(content: Text('Starting AI Planning from this reel...')),
                 );
              },
            ),
          ),

          // 4. Bottom Info Overlay
          Positioned(
            left: 16,
            right: 80, // Leave space for buttons
            bottom: 100, // Above nav bar
            child: ReelInfoOverlay(reel: widget.reel),
          ),
          
          // Mute Button REMOVED as per request
        ],
      ),
    );
  }
}
