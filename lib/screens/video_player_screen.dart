
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../widgets/controls_overlay.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String videoTitle;

  const VideoPlayerScreen({
    super.key,
    required this.videoTitle,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  VideoPlayerController? _controller;

  bool _loading = true;
  String? _error;

  static const Color primaryColor = Color(0xFF243B80);
  static const Color accentColor = Color(0xFF526DE0);
  static const Color backgroundColor = Color(0xFFF4F6FC);

  static const Map<String, String> _videoUrls = {
'English Grammar Fundamentals':
      'https://learnenglish.britishcouncil.org/grammar',

  'Daily Conversation Practice':
      'https://www.youtube.com/watch?v=2bMYuXI5_Eo',

  'Pronunciation Tutorials':
      'https://www.youtube.com/@bbclearningenglish',

  'Writing Workshop':
      'https://learnenglish.britishcouncil.org/skills/writing',

  'Listening Comprehension Exercises':
      'https://learnenglish.britishcouncil.org/skills/listening',
  };

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    final url = _videoUrls[widget.videoTitle];

    if (url == null) {
      if (!mounted) return;

      setState(() {
        _loading = false;
        _error = 'No video has been added for this lesson yet.';
      });
      return;
    }

    final controller = VideoPlayerController.networkUrl(
      Uri.parse(url),
    );

    _controller = controller;

    try {
      await controller.initialize();
      await controller.setLooping(true);

      if (!mounted) return;

      setState(() {
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loading = false;
        _error =
            'The video could not be loaded. Please check your internet connection and try again.';
      });

      await controller.dispose();

      if (identical(_controller, controller)) {
        _controller = null;
      }
    }
  }

  Future<void> _retryVideo() async {
    final oldController = _controller;
    _controller = null;

    await oldController?.dispose();

    if (!mounted) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    await _initializeVideo();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLessonHeading(),

                    const SizedBox(height: 20),

                    _buildVideoSection(controller),

                    const SizedBox(height: 24),

                    _buildInformationCard(),

                    const SizedBox(height: 20),

                    _buildTipsCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Modern top header
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 20, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF17285F),
            Color(0xFF344FA8),
            Color(0xFF526DE0),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 21,
            ),
          ),

          const SizedBox(width: 5),

          const Icon(
            Icons.play_circle_fill_rounded,
            color: Colors.white,
            size: 29,
          ),

          const SizedBox(width: 10),

          const Expanded(
            child: Text(
              'Video Learning',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'LESSON',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Lesson title
  Widget _buildLessonHeading() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'YOUR LEARNING SESSION',
          style: TextStyle(
            color: accentColor,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.3,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          widget.videoTitle,
          style: const TextStyle(
            color: primaryColor,
            fontSize: 23,
            fontWeight: FontWeight.bold,
            height: 1.3,
          ),
        ),

        const SizedBox(height: 7),

        const Text(
          'Watch, listen and improve your English skills.',
          style: TextStyle(
            color: Colors.black54,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  // Video player section
  Widget _buildVideoSection(VideoPlayerController? controller) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.15),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: _loading
          ? _buildLoadingView()
          : _error != null
              ? _buildErrorView()
              : controller == null || !controller.value.isInitialized
                  ? _buildUnavailableView()
                  : _buildVideoPlayer(controller),
    );
  }

  Widget _buildLoadingView() {
    return const AspectRatio(
      aspectRatio: 16 / 9,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 3,
            ),
            SizedBox(height: 16),
            Text(
              'Loading your video...',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoPlayer(VideoPlayerController controller) {
    final aspectRatio = controller.value.aspectRatio > 0
        ? controller.value.aspectRatio
        : 16 / 9;

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          VideoPlayer(controller),

          ControlsOverlay(controller: controller),

          VideoProgressIndicator(
            controller,
            allowScrubbing: true,
            colors: const VideoProgressColors(
              playedColor: accentColor,
              bufferedColor: Colors.white38,
              backgroundColor: Colors.white24,
            ),
            padding: const EdgeInsets.only(
              bottom: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorView() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.videocam_off_rounded,
              color: Colors.white70,
              size: 48,
            ),

            const SizedBox(height: 12),

            const Text(
              'Unable to play video',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              _error ?? 'Something went wrong.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: _retryVideo,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnavailableView() {
    return const AspectRatio(
      aspectRatio: 16 / 9,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.video_library_outlined,
              color: Colors.white70,
              size: 45,
            ),
            SizedBox(height: 12),
            Text(
              'Video is unavailable.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Video information card
  Widget _buildInformationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFE9EDFF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.school_rounded,
              color: accentColor,
              size: 25,
            ),
          ),

          const SizedBox(width: 14),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Learn at Your Own Pace',
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 7),

                Text(
                  'Follow the video carefully. You can pause, replay and review important parts whenever necessary.',
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 13,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Learning tips
  Widget _buildTipsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFEFF2FF),
            Color(0xFFF8F9FF),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFDCE3FF),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.lightbulb_rounded,
                color: Color(0xFFE6A11A),
                size: 23,
              ),
              SizedBox(width: 9),
              Text(
                'Learning Tips',
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          _buildTip(
            'Watch the video carefully.',
          ),

          _buildTip(
            'Pause and replay difficult sections.',
          ),

          _buildTip(
            'Write down important points.',
          ),

          _buildTip(
            'Practise what you have learned.',
          ),
        ],
      ),
    );
  }

  Widget _buildTip(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: Color(0xFF526DE0),
            size: 18,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFF47516D),
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
