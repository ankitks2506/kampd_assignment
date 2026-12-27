import 'package:material_ui/material_ui.dart';
import 'package:kampd_assignment/models/get_videos_response_model.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerWidget extends StatefulWidget {
  final Video video;

  const VideoPlayerWidget({super.key, required this.video});

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late final VideoPlayerController _controller;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    // Play the video as soon as it is ready.
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.video.url!),
    );
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await _controller.initialize();
      if (!mounted) return;
      setState(() {});
      await _controller.setLooping(true);
      await _controller.play();
    } catch (_) {
      if (!mounted) return;
      setState(() => _hasError = true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Center(
        child: Text('Could not play "${widget.video.caption ?? 'video'}"'),
      );
    }
    if (!_controller.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }
    return Stack(
      alignment: Alignment.center,
      children: [
        GestureDetector(
          onTap: () {
            // Tap to pause or play the video.
            if (_controller.value.isPlaying) {
              _controller.pause();
            } else {
              _controller.play();
            }
          },
          child: AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          ),
        ),
        Positioned(
          // Stack the caption on the video.
          bottom: 10,
          child: Container(
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.all(15.0),
            color: Colors.blueGrey.withValues(alpha: 0.5),
            child: Text(
              widget.video.caption ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
