
import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../data/learning_data.dart';

class PhonologyAudioScreen extends StatefulWidget {
  final String subtopic;

  const PhonologyAudioScreen({
    super.key,
    required this.subtopic,
  });

  @override
  State<PhonologyAudioScreen> createState() =>
      _PhonologyAudioScreenState();
}

class _PhonologyAudioScreenState extends State<PhonologyAudioScreen> {
  static const Color primaryColor = Color(0xFF243B80);
  static const Color accentColor = Color(0xFF526DE0);
  static const Color backgroundColor = Color(0xFFF4F6FC);

  final AudioPlayer _player = AudioPlayer();

  PlayerState _playerState = PlayerState.stopped;

  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  bool _loading = false;
  String? _error;

  StreamSubscription<PlayerState>? _stateSubscription;
  StreamSubscription<Duration>? _durationSubscription;
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<void>? _completeSubscription;

  @override
  void initState() {
    super.initState();
    _listenToPlayer();
    _configureAudioPlayer();
  }

  Future<void> _configureAudioPlayer() async {
    try {
      await _player.setReleaseMode(ReleaseMode.stop);
      await _player.setVolume(1.0);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'Unable to configure the audio player.';
      });
    }
  }

  void _listenToPlayer() {
    _stateSubscription =
        _player.onPlayerStateChanged.listen((state) {
      if (!mounted) return;

      setState(() {
        _playerState = state;
      });
    });

    _durationSubscription =
        _player.onDurationChanged.listen((duration) {
      if (!mounted) return;

      setState(() {
        _duration = duration;
      });
    });

    _positionSubscription =
        _player.onPositionChanged.listen((position) {
      if (!mounted) return;

      setState(() {
        _position = position;
      });
    });

    _completeSubscription =
        _player.onPlayerComplete.listen((_) {
      if (!mounted) return;

      setState(() {
        _playerState = PlayerState.completed;
        _position = _duration;
      });
    });
  }

  // Gets the audio URL for the currently selected lesson.
  // It also supports differences in capitalization and spaces.
  String? _getAudioUrl() {
    final exactUrl = pronunciationAudioUrls[widget.subtopic];

    if (exactUrl != null && exactUrl.trim().isNotEmpty) {
      return exactUrl.trim();
    }

    final requestedTopic = widget.subtopic.trim().toLowerCase();

    for (final entry in pronunciationAudioUrls.entries) {
      if (entry.key.trim().toLowerCase() == requestedTopic &&
          entry.value.trim().isNotEmpty) {
        return entry.value.trim();
      }
    }

    return null;
  }

  @override
  void dispose() {
    _stateSubscription?.cancel();
    _durationSubscription?.cancel();
    _positionSubscription?.cancel();
    _completeSubscription?.cancel();

    _player.dispose();

    super.dispose();
  }

  String get _description {
    switch (widget.subtopic) {
      case 'Vowels':
        return 'Listen to vowel sounds and practise repeating them clearly.';

      case 'Consonants':
        return 'Listen carefully and practise producing different consonant sounds.';

      case 'Word Stress':
        return 'Learn how stress changes the pronunciation and meaning of words.';

      case 'Intonation':
        return 'Practise rising and falling intonation in natural English speech.';

      case 'Linking Sounds':
        return 'Learn how to connect words naturally when speaking English.';

      default:
        return 'Improve your English pronunciation through listening and repetition.';
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  // Main play/pause button.
  Future<void> _playPause() async {
    if (_loading) return;

    final url = _getAudioUrl();

    if (url == null) {
      setState(() {
        _error =
            'No audio file is available for "${widget.subtopic}". '
            'Please add its audio URL in learning_data.dart.';
      });
      return;
    }

    final uri = Uri.tryParse(url);

    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty) {
      setState(() {
        _error = 'The audio URL for this lesson is invalid.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await _player.setVolume(1.0);

      if (_playerState == PlayerState.playing) {
        // Pause the currently playing audio.
        await _player.pause();
      } else if (_playerState == PlayerState.paused) {
        // Continue from the paused position.
        await _player.resume();
      } else {
        // Start fresh, including when the previous audio completed.
        await _player.stop();

        setState(() {
          _position = Duration.zero;
        });

        await _player.play(
          UrlSource(url),
        );
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error =
            'Audio playback failed. Check your internet connection '
            'and confirm that the URL points directly to a playable audio file.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  // Moves the audio to a selected position.
  Future<void> _seekAudio(double value) async {
    final newPosition = Duration(
      milliseconds: value.toInt(),
    );

    try {
      await _player.seek(newPosition);

      if (!mounted) return;

      setState(() {
        _position = newPosition;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'Unable to change the audio position.';
      });
    }
  }

  // Restarts the selected lesson from the beginning.
  Future<void> _restartAudio() async {
    if (_loading) return;

    final url = _getAudioUrl();

    if (url == null) {
      setState(() {
        _error = 'No audio file is available for this lesson.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await _player.stop();
      await _player.setVolume(1.0);

      setState(() {
        _position = Duration.zero;
      });

      await _player.play(
        UrlSource(url),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'Unable to restart the audio. Please try again.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  // Skips forward by ten seconds.
  Future<void> _forwardAudio() async {
    if (_duration.inMilliseconds <= 0) return;

    final newPosition = Duration(
      milliseconds: (_position.inMilliseconds + 10000)
          .clamp(0, _duration.inMilliseconds),
    );

    await _seekAudio(newPosition.inMilliseconds.toDouble());
  }

  String get _statusText {
    if (_loading) return 'LOADING AUDIO...';

    switch (_playerState) {
      case PlayerState.playing:
        return 'NOW PLAYING';

      case PlayerState.paused:
        return 'PAUSED';

      case PlayerState.completed:
        return 'COMPLETED';

      case PlayerState.stopped:
        return 'READY TO PLAY';

      case PlayerState.disposed:
        return 'PLAYER CLOSED';
    }
  }

  Color get _statusColor {
    if (_loading || _playerState == PlayerState.playing) {
      return const Color(0xFF16A36A);
    }

    return accentColor;
  }

  @override
  Widget build(BuildContext context) {
    final playing = _playerState == PlayerState.playing;

    final maxDuration = _duration.inMilliseconds > 0
        ? _duration.inMilliseconds.toDouble()
        : 1.0;

    final currentPosition = _position.inMilliseconds
        .toDouble()
        .clamp(0.0, maxDuration);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(context),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 12),

                    _buildLessonInformation(),

                    const SizedBox(height: 24),

                    _buildAudioPlayer(
                      playing,
                      maxDuration,
                      currentPosition,
                    ),

                    const SizedBox(height: 20),

                    if (_error != null) _buildErrorMessage(),

                    const SizedBox(height: 24),

                    _buildPracticeTips(),

                    const SizedBox(height: 25),

                    _buildBackButton(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 32),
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
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _headerButton(
                icon: Icons.arrow_back_rounded,
                onTap: () => Navigator.pop(context),
              ),

              const SizedBox(width: 14),

              const Expanded(
                child: Text(
                  'PRONUNCIATION PRACTICE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),

              const Icon(
                Icons.headphones_rounded,
                color: Colors.white,
                size: 27,
              ),
            ],
          ),

          const SizedBox(height: 30),

          const Text(
            'LUMINOUS ENGLISH CLASS',
            style: TextStyle(
              color: Color(0xFFDCE4FF),
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            widget.subtopic,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Listen carefully. Practise confidently.',
            style: TextStyle(
              color: Color(0xFFDCE4FF),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white.withOpacity(0.15),
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: SizedBox(
          width: 43,
          height: 43,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildLessonInformation() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: const Color(0xFFE9EDFF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.record_voice_over_rounded,
              color: accentColor,
              size: 29,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your pronunciation lesson',
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  _description,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioPlayer(
    bool playing,
    double maxDuration,
    double currentPosition,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.07),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'AUDIO PLAYER',
            style: TextStyle(
              color: Colors.black45,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),

          const SizedBox(height: 25),

          Container(
            width: 155,
            height: 155,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFE9EDFF),
                  Color(0xFFD5DEFF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: accentColor.withOpacity(0.15),
                  blurRadius: 25,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Center(
              child: Container(
                width: 112,
                height: 112,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  playing
                      ? Icons.graphic_eq_rounded
                      : Icons.headphones_rounded,
                  size: 55,
                  color: accentColor,
                ),
              ),
            ),
          ),

          const SizedBox(height: 22),

          Text(
            widget.subtopic,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: primaryColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 9),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: _statusColor.withOpacity(0.10),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: _statusColor,
                    shape: BoxShape.circle,
                  ),
                ),

                const SizedBox(width: 7),

                Text(
                  _statusText,
                  style: TextStyle(
                    color: _statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: accentColor,
              inactiveTrackColor: const Color(0xFFE5E9F5),
              thumbColor: primaryColor,
              overlayColor: accentColor.withOpacity(0.12),
              trackHeight: 5,
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 7,
              ),
            ),
            child: Slider(
              value: currentPosition,
              min: 0,
              max: maxDuration,
              onChanged: _duration.inMilliseconds > 0
                  ? _seekAudio
                  : null,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDuration(_position),
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Text(
                  _formatDuration(_duration),
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: _loading ? null : _restartAudio,
                tooltip: 'Restart audio',
                icon: const Icon(
                  Icons.replay_rounded,
                  color: primaryColor,
                  size: 30,
                ),
              ),

              const SizedBox(width: 22),

              Material(
                color: accentColor,
                shape: const CircleBorder(),
                elevation: 7,
                shadowColor: accentColor.withOpacity(0.3),
                child: InkWell(
                  onTap: _loading ? null : _playPause,
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: 76,
                    height: 76,
                    child: Center(
                      child: _loading
                          ? const SizedBox(
                              width: 30,
                              height: 30,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : Icon(
                              playing
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              color: Colors.white,
                              size: 43,
                            ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 22),

              IconButton(
                onPressed: _duration.inMilliseconds > 0
                    ? _forwardAudio
                    : null,
                tooltip: 'Forward 10 seconds',
                icon: const Icon(
                  Icons.forward_10_rounded,
                  color: primaryColor,
                  size: 30,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text(
            'Tap play to listen to the pronunciation',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black45,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEEEE),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.red.withOpacity(0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: Colors.red,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              _error!,
              style: const TextStyle(
                color: Color(0xFFB3261E),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),

          IconButton(
            onPressed: () {
              setState(() {
                _error = null;
              });
            },
            icon: const Icon(
              Icons.close_rounded,
              color: Colors.red,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPracticeTips() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_rounded,
                color: accentColor,
                size: 22,
              ),

              SizedBox(width: 9),

              Text(
                'Practice Tips',
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),

          SizedBox(height: 15),

          _PracticeTip(
            number: '1',
            text: 'Listen carefully to the audio.',
          ),

          _PracticeTip(
            number: '2',
            text: 'Repeat the sounds aloud.',
          ),

          _PracticeTip(
            number: '3',
            text: 'Listen again and compare your pronunciation.',
          ),

          _PracticeTip(
            number: '4',
            text: 'Practise regularly to improve your speaking.',
          ),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back_rounded),
        label: const Text('BACK TO LESSONS'),
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(
            color: Color(0xFFCBD4F0),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          textStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

class _PracticeTip extends StatelessWidget {
  final String number;
  final String text;

  const _PracticeTip({
    required this.number,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: Color(0xFF526DE0),
              shape: BoxShape.circle,
            ),
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFF35436A),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
