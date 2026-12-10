
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ControlsOverlay extends StatelessWidget {
  final VideoPlayerController controller;

  const ControlsOverlay({
    super.key,
    required this.controller,
  });

  Future<void> _togglePlayback(VideoPlayerValue value) async {
    try {
      if (value.isPlaying) {
        await controller.pause();
      } else {
        await controller.play();
      }
    } catch (e) {
      debugPrint('Video playback error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        if (!value.isInitialized || value.hasError) {
          return const SizedBox.shrink();
        }

        return Center(
          child: AnimatedOpacity(
            opacity: value.isPlaying ? 0.85 : 1.0,
            duration: const Duration(milliseconds: 250),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _togglePlayback(value),
                customBorder: const CircleBorder(),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: value.isPlaying ? 64 : 82,
                  height: value.isPlaying ? 64 : 82,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: 0.55),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.75),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.25),
                        blurRadius: 18,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(
                        scale: animation,
                        child: FadeTransition(
                          opacity: animation,
                          child: child,
                        ),
                      );
                    },
                    child: Icon(
                      value.isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      key: ValueKey<bool>(value.isPlaying),
                      color: Colors.white,
                      size: value.isPlaying ? 38 : 52,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
