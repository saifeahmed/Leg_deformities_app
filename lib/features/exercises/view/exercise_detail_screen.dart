import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../../data/models/exercise.dart';

/// NOTE: this stays a plain StatefulWidget rather than a Cubit-backed
/// screen. The video controller is ephemeral widget state tied 1:1 to
/// this screen's lifecycle (created in initState, disposed in
/// dispose) — it isn't shared, isn't business logic, and nothing else
/// in the app needs to read it. Wrapping it in a Cubit would just add
/// indirection for no benefit; local State is the right tool here.
class ExerciseDetailScreen extends StatefulWidget {
  final Exercise exercise;

  const ExerciseDetailScreen({Key? key, required this.exercise})
      : super(key: key);

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  VideoPlayerController? _controller;
  bool isVideo = false;

  @override
  void initState() {
    super.initState();
    initVideo();
  }

  Future<void> initVideo() async {
    isVideo = widget.exercise.videoPath.toLowerCase().endsWith('.mp4');

    if (isVideo) {
      _controller = VideoPlayerController.asset(widget.exercise.videoPath);
      await _controller!.initialize();
      _controller!.setLooping(true);
      _controller!.play();
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.exercise.title)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: isVideo
                    ? (_controller != null && _controller!.value.isInitialized
                        ? Stack(
                            alignment: Alignment.center,
                            children: [
                              AspectRatio(
                                aspectRatio: _controller!.value.aspectRatio,
                                child: VideoPlayer(_controller!),
                              ),
                              IconButton(
                                iconSize: 48,
                                icon: Icon(
                                  _controller!.value.isPlaying
                                      ? Icons.pause_circle_filled
                                      : Icons.play_circle_fill,
                                  color: Colors.white.withOpacity(0.7),
                                ),
                                onPressed: () {
                                  setState(() {
                                    _controller!.value.isPlaying
                                        ? _controller!.pause()
                                        : _controller!.play();
                                  });
                                },
                              ),
                            ],
                          )
                        : const CircularProgressIndicator())
                    : Image.asset(widget.exercise.videoPath),
              ),
              const SizedBox(height: 24),
              const Text(
                'Target Muscles:',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.lightBlue),
              ),
              const SizedBox(height: 8),
              Text(
                widget.exercise.target,
                textAlign: TextAlign.left,
                style: const TextStyle(fontSize: 18, height: 1.6),
              ),
              const SizedBox(height: 24),
              const Text(
                'Steps:',
                style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Colors.lightBlue),
              ),
              const SizedBox(height: 8),
              Text(
                widget.exercise.description,
                textAlign: TextAlign.left,
                style: const TextStyle(fontSize: 18, height: 2.0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
