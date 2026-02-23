import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

// VideoPost is a StatefulWidget because it manages the state of the video player,
// such as whether it is playing, paused, or muted.
class VideoPost extends StatefulWidget {
  // It takes the URL of the video to be played.
  final String videoUrl;

  const VideoPost({super.key, required this.videoUrl});

  @override
  State<VideoPost> createState() => _VideoPostState();
}

class _VideoPostState extends State<VideoPost> {
  // The controller is the main object used to control the video player.
  late VideoPlayerController _controller;

  // State variables for the UI.
  bool _isMuted = true; // Videos start muted by default, like Instagram.
  bool _showControls = false; // Used to show/hide the play/pause icon.

  @override
  void initState() {
    super.initState();
    // 1. Create the controller with the video URL.
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      // 2. initialize() prepares the video for playback. It returns a Future.
      ..initialize().then((_) {
        // 3. The .then() block is executed once the video is ready.
        setState(() {}); // Update the UI to show the first frame of the video.
        _controller.setLooping(true); // Make the video loop continuously.
        _controller.setVolume(_isMuted ? 0 : 1); // Set initial volume based on _isMuted state.
        _controller.play(); // Start playing the video automatically.
      });
  }

  // This method is called when the user taps on the video.
  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _showControls = true; // Keep the pause icon visible.
      } else {
        _controller.play();
        // After playing, hide the play icon after a short delay for a cleaner look.
        Future.delayed(const Duration(milliseconds: 500), () {
          // `mounted` checks if the widget is still on the screen before updating the state.
          if (mounted && _controller.value.isPlaying) {
            setState(() {
              _showControls = false;
            });
          }
        });
      }
    });
  }

  // This method is called when the user taps the mute/unmute button.
  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
      _controller.setVolume(_isMuted ? 0 : 1); // Set the volume to 0 (muted) or 1 (unmuted).
    });
  }

  @override
  Widget build(BuildContext context) {
    // While the video is initializing, show a loading spinner.
    if (!_controller.value.isInitialized) {
      return const AspectRatio(
        aspectRatio: 1.0, // Default to a square aspect ratio while loading.
        child: Center(child: CircularProgressIndicator()),
      );
    }

    // Once initialized, build the video player UI.
    return AspectRatio(
      // Use the video's actual aspect ratio to prevent distortion.
      aspectRatio: _controller.value.aspectRatio,
      child: GestureDetector(
        onTap: _togglePlayPause, // Handle tap-to-play/pause.
        child: Stack(
          alignment: Alignment.center,
          children: [
            // The main VideoPlayer widget that displays the video.
            VideoPlayer(_controller),
            
            // This widget fades the play/pause icon in and out smoothly.
            AnimatedOpacity(
              opacity: _showControls || !_controller.value.isPlaying ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                  color: Colors.white,
                  size: 60,
                ),
              ),
            ),
            
            // This places the mute/unmute button in the bottom-right corner.
            Positioned(
              bottom: 8,
              right: 8,
              child: IconButton(
                onPressed: _toggleMute,
                icon: Icon(
                  _isMuted ? Icons.volume_off : Icons.volume_up,
                  color: Colors.white,
                ),
                // Add a semi-transparent background to the button for better visibility.
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withOpacity(0.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // It's essential to dispose of the controller when the widget is removed
  // to free up resources and prevent memory leaks.
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
