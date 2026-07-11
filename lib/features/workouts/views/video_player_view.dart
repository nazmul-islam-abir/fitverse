import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/video_model.dart';

class VideoPlayerView extends StatefulWidget {
  final VideoModel video;

  const VideoPlayerView({super.key, required this.video});

  @override
  State<VideoPlayerView> createState() => _VideoPlayerViewState();
}

class _VideoPlayerViewState extends State<VideoPlayerView> {
  late VideoPlayerController _controller;
  ChewieController? _chewieController;
  bool _isLoading = true;
  bool _isPlayPressed = false;
  // String? _error; // Removed unused field

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    try {
      _controller = VideoPlayerController.networkUrl(Uri.parse(widget.video.url));
      await _controller.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _controller,
        autoPlay: false,
        looping: false,
        aspectRatio: _controller.value.aspectRatio,
        showControls: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: Colors.red,
          handleColor: Colors.red,
          backgroundColor: Colors.white24,
          bufferedColor: Colors.white54,
        ),
        placeholder: _buildThumbnail(),
      );

      setState(() => _isLoading = false);
    } catch (e) {
      setState(() {
        // _error = 'Failed to load video: $e';
        _isLoading = false;
      });
    }
  }

  Widget _buildThumbnail() {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (widget.video.thumbnailUrl != null)
          CachedNetworkImage(
            imageUrl: widget.video.thumbnailUrl!,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(color: Colors.black),
            errorWidget: (context, url, error) => Container(color: Colors.black),
          )
        else
          Container(color: Colors.black),
        Container(
          color: Colors.black.withValues(alpha: 0.3),
        ),
        Center(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.8),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withValues(alpha: 0.4),
                  blurRadius: 20,
                  spreadRadius: 5,
                )
              ],
            ),
            child: const Icon(
              Icons.play_arrow_rounded,
              color: Colors.white,
              size: 80,
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text(
          'MUSCLE POWER',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildVideoHeader(),
            _buildDetailsContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoHeader() {
    return Container(
      width: double.infinity,
      color: Colors.black,
      child: _isLoading
          ? const SizedBox(
              height: 300,
              child: Center(child: CircularProgressIndicator(color: Colors.red)),
            )
          : AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: Stack(
                children: [
                  Chewie(controller: _chewieController!),
                  if (!_isPlayPressed)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isPlayPressed = true;
                        });
                        _chewieController!.play();
                      },
                      child: _buildThumbnail(),
                    ),
                ],
              ),
            ),
    );
  }

  Widget _buildDetailsContent() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBadge('PREMIUM WORKOUT'),
          const SizedBox(height: 12),
          Text(
            widget.video.displayName.toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.red, size: 18),
              const SizedBox(width: 4),
              const Text('4.9 (1.2k Reviews)', style: TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(width: 15),
              Icon(Icons.location_on, color: Colors.white.withValues(alpha: 0.4), size: 16),
              const SizedBox(width: 4),
              const Text('Elite Training Center', style: TextStyle(color: Colors.white38, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 30),
          _buildStatsGrid(),
          const SizedBox(height: 40),
          const Text(
            'ABOUT THIS WORKOUT',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1),
          ),
          const SizedBox(height: 12),
          Text(
            widget.video.description ?? "Experience peak performance training.",
            style: const TextStyle(color: Colors.white60, fontSize: 15, height: 1.6),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.red.withValues(alpha: 0.4)),
      ),
      child: Text(text, style: const TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatItem('INTENSITY', '85%'),
        _buildStatItem('DURATION', '45 min'),
        _buildStatItem('CALORIES', '600+'),
        _buildStatItem('LEVEL', 'PRO'),
      ],
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
