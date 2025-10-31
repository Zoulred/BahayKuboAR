import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class TutorialVideoPage extends StatefulWidget {
  final String title;
  final String videoPath;

  const TutorialVideoPage({
    Key? key,
    required this.title,
    required this.videoPath,
  }) : super(key: key);

  @override
  State<TutorialVideoPage> createState() => _TutorialVideoPageState();
}

class _TutorialVideoPageState extends State<TutorialVideoPage> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  void _initializeVideo() async {
    try {
      _controller = VideoPlayerController.asset(widget.videoPath);
      await _controller.initialize();

      if (mounted) {
        setState(() {
          _isInitialized = true;
        });

        // Add listener to track video state
        _controller.addListener(() {
          if (!mounted) return;

          final bool isPlaying = _controller.value.isPlaying;
          if (isPlaying != _isPlaying) {
            setState(() {
              _isPlaying = isPlaying;
            });
          }
        });

        // Start playing the video automatically
        _controller.play();
      }
    } catch (e) {
      // Handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading video: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.green[700],
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        color: Colors.green[50],
        child: Column(
          children: [
            // Video player section
            Expanded(
              child: Center(
                child: _isInitialized
                    ? AspectRatio(
                        aspectRatio: _controller.value.aspectRatio,
                        child: VideoPlayer(_controller),
                      )
                    : const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            color: Colors.green,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Loading video...',
                            style: TextStyle(color: Colors.green),
                          ),
                        ],
                      ),
              ),
            ),

            // Video controls
            Container(
              padding: const EdgeInsets.all(16.0),
              color: Colors.white,
              child: Column(
                children: [
                  // Progress bar
                  VideoProgressIndicator(
                    _controller,
                    allowScrubbing: true,
                    colors: VideoProgressColors(
                      playedColor: Colors.green[700]!,
                      bufferedColor: Colors.green[200]!,
                      backgroundColor: Colors.grey[300]!,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Control buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Skip backward button
                      IconButton(
                        icon: const Icon(Icons.replay_10, color: Colors.green),
                        onPressed: () {
                          final position = _controller.value.position;
                          if (position.inSeconds > 10) {
                            _controller.seekTo(
                                Duration(seconds: position.inSeconds - 10));
                          } else {
                            _controller.seekTo(Duration.zero);
                          }
                        },
                      ),

                      // Play/Pause button
                      IconButton(
                        icon: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.green,
                          size: 36,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPlaying
                                ? _controller.pause()
                                : _controller.play();
                          });
                        },
                      ),

                      // Skip forward button
                      IconButton(
                        icon: const Icon(Icons.forward_10, color: Colors.green),
                        onPressed: () {
                          final position = _controller.value.position;
                          final duration = _controller.value.duration;
                          if (position.inSeconds < duration.inSeconds - 10) {
                            _controller.seekTo(
                                Duration(seconds: position.inSeconds + 10));
                          } else {
                            _controller.seekTo(duration);
                          }
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Time indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _formatDuration(_controller.value.position),
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const Text(
                        ' / ',
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        _formatDuration(_controller.value.duration),
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}
