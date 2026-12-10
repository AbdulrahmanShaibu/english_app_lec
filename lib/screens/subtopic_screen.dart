
import 'package:flutter/material.dart';

import '../data/learning_data.dart';
import 'content_detail_screen.dart';
import 'phonology_audio_screen.dart';
import 'quiz_screen.dart';
import 'video_player_screen.dart';

class SubtopicScreen extends StatelessWidget {
  final String categoryTitle;

  const SubtopicScreen({
    super.key,
    required this.categoryTitle,
  });

  static const Color primaryColor = Color(0xFF243B80);
  static const Color accentColor = Color(0xFF526DE0);
  static const Color backgroundColor = Color(0xFFF4F6FC);

  @override
  Widget build(BuildContext context) {
    final subtopics =
        subtopicsByCategory[categoryTitle] ?? const <String>[];

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: _buildHeader(context, subtopics.length),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 27, 22, 18),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Available Lessons',
                            style: TextStyle(
                              color: Color(0xFF1C2850),
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Choose a lesson to begin learning.',
                            style: TextStyle(
                              color: Color(0xFF858DA3),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9EDFF),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.auto_stories_rounded,
                        color: primaryColor,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            if (subtopics.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _buildEmptyState(),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 30),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final subtopic = subtopics[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 13),
                        child: _LessonCard(
                          title: subtopic,
                          number: index + 1,
                          icon: _getLessonIcon(),
                          onTap: () => _openLesson(
                            context,
                            subtopic,
                          ),
                        ),
                      );
                    },
                    childCount: subtopics.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, int lessonCount) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 14, 22, 27),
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
          // Top navigation
          Row(
            children: [
              Material(
                color: Colors.white.withOpacity(0.14),
                borderRadius: BorderRadius.circular(13),
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(13),
                  child: const SizedBox(
                    width: 43,
                    height: 43,
                    child: Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 13),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LUMINOUS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                    Text(
                      'ENGLISH CLASS',
                      style: TextStyle(
                        color: Color(0xFFDCE4FF),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.menu_book_rounded,
                      color: Colors.white,
                      size: 15,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'LESSONS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.7,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 29),

          const Text(
            'Expand Your\nEnglish Knowledge',
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.w900,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Study each lesson carefully and practise '
            'your skills step by step.',
            style: TextStyle(
              color: Color(0xFFDCE4FF),
              fontSize: 13,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 20),

          // Category and lesson count
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.13),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: Colors.white.withOpacity(0.17),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getLessonIcon(),
                    color: const Color(0xFFFFD76A),
                    size: 23,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CURRENT CATEGORY',
                        style: TextStyle(
                          color: Color(0xFFDCE4FF),
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        categoryTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                Column(
                  children: [
                    Text(
                      '$lessonCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Text(
                      'LESSONS',
                      style: TextStyle(
                        color: Color(0xFFDCE4FF),
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getLessonIcon() {
    switch (categoryTitle) {
      case 'Phonology & Pronunciation':
        return Icons.record_voice_over_rounded;

      case 'Videos':
        return Icons.play_circle_fill_rounded;

      case 'English Tests':
        return Icons.quiz_rounded;

      default:
        return Icons.menu_book_rounded;
    }
  }

  void _openLesson(BuildContext context, String subtopic) {
    late final Widget screen;

    if (categoryTitle == 'Phonology & Pronunciation') {
      screen = PhonologyAudioScreen(
        subtopic: subtopic,
      );
    } else if (categoryTitle == 'Videos') {
      screen = VideoPlayerScreen(
        videoTitle: subtopic,
      );
    } else if (categoryTitle == 'English Tests') {
      screen = QuizScreen(
        testTitle: subtopic,
      );
    } else {
      screen = ContentDetailScreen(
        category: categoryTitle,
        subtopic: subtopic,
      );
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => screen,
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 105,
              height: 105,
              decoration: BoxDecoration(
                color: const Color(0xFFE9EDFF),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: primaryColor,
                size: 52,
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'No Lessons Available',
              style: TextStyle(
                color: Color(0xFF1C2850),
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),

            const SizedBox(height: 9),

            const Text(
              'There are currently no lessons in this category. '
              'Please check again later.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF858DA3),
                fontSize: 13,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  final String title;
  final int number;
  final IconData icon;
  final VoidCallback onTap;

  const _LessonCard({
    required this.title,
    required this.number,
    required this.icon,
    required this.onTap,
  });

  static const Color primaryColor = Color(0xFF243B80);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(19),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 16,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: const Color(0xFFE9ECF5),
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.035),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Lesson number
              Container(
                width: 31,
                height: 31,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F2FA),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  number.toString().padLeft(2, '0'),
                  style: const TextStyle(
                    color: Color(0xFF7B85A0),
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),

              const SizedBox(width: 13),

              // Lesson icon
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFE8EDFF),
                      Color(0xFFF2F4FF),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  color: primaryColor,
                  size: 26,
                ),
              ),

              const SizedBox(width: 14),

              // Lesson title
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF1C2850),
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        height: 1.35,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Tap to start learning',
                      style: TextStyle(
                        color: Color(0xFF9299AA),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Navigation indicator
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F2FA),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: primaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
