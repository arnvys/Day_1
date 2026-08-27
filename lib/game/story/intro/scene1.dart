import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class Scene1VideoIntro extends StatefulWidget {
  final VoidCallback onFinished;

  const Scene1VideoIntro({
    super.key,
    required this.onFinished,
  });

  @override
  State<Scene1VideoIntro> createState() => _Scene1VideoIntroState();
}

class _Scene1VideoIntroState extends State<Scene1VideoIntro> {
  late final VideoPlayerController _controller;

  bool _videoReady = false;
  bool _finished = false;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset(
      'assets/videos/scene1.mp4',
    );

    _initialize();
  }

  Future<void> _initialize() async {
    await _controller.initialize();

    if (!mounted) return;

    _controller.addListener(_videoListener);

    setState(() {
      _videoReady = true;
    });

    await _controller.play();
  }

  void _videoListener() {
    if (!_controller.value.isInitialized || _finished) {
      return;
    }

    final position = _controller.value.position;
    final duration = _controller.value.duration;

    if (duration > Duration.zero &&
        position >= duration - const Duration(milliseconds: 200)) {
      
      _finished = true;

      _controller.pause();

      // First remove the video from the screen.
      if (mounted) {
        setState(() {});
      }

      // Then start the actual game.
      widget.onFinished();
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_videoListener);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 THIS IS THE IMPORTANT PART
    // Once the video ends, this widget becomes invisible.
    if (_finished) {
      return const SizedBox.shrink();
    }

    return Material(
      color: Colors.black,
      child: Center(
        child: _videoReady
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}