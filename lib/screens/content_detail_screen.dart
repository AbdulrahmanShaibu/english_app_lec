
import 'package:flutter/material.dart';
import '../data/lesson_content.dart';

class ContentDetailScreen extends StatefulWidget {
  final String category;
  final String subtopic;

  const ContentDetailScreen({
    super.key,
    required this.category,
    required this.subtopic,
  });

  @override
  State<ContentDetailScreen> createState() => _ContentDetailScreenState();
}

class _ContentDetailScreenState extends State<ContentDetailScreen> {
  final ScrollController _scrollController = ScrollController();

  static const Color primaryColor = Color(0xFF243B80);
  static const Color accentColor = Color(0xFF526DE0);
  static const Color backgroundColor = Color(0xFFF4F6FC);

  late final String lessonContent;

  @override
  void initState() {
    super.initState();
    lessonContent = getLessonText(widget.subtopic);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;

    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _copyContent() {
    if (lessonContent.trim().isEmpty) return;

    // SelectableText already supports text selection and copying.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Long-press the lesson text to copy it.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasContent = lessonContent.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverToBoxAdapter(
              child: _buildHeader(context),
            ),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 24, 18, 30),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildLessonHeading(),

                  const SizedBox(height: 18),

                  if (hasContent)
                    _buildContentCard()
                  else
                    _buildEmptyContent(),

                  const SizedBox(height: 24),

                  _buildBottomNavigation(context),
                ]),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.small(
        onPressed: _scrollToTop,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        tooltip: 'Back to top',
        child: const Icon(Icons.keyboard_arrow_up_rounded),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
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
              Material(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(14),
                  child: const SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 14),

              const Expanded(
                child: Text(
                  'LESSON DETAILS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Colors.white,
                  size: 23,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          const Text(
            'LUMINOUS ENGLISH CLASS',
            style: TextStyle(
              color: Color(0xFFDCE4FF),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            widget.subtopic,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
              height: 1.25,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(
                Icons.folder_open_rounded,
                color: Color(0xFFDCE4FF),
                size: 16,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  widget.category,
                  style: const TextStyle(
                    color: Color(0xFFDCE4FF),
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLessonHeading() {
    return Row(
      children: [
        Container(
          width: 5,
          height: 34,
          decoration: BoxDecoration(
            color: accentColor,
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        const SizedBox(width: 12),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Learning Material',
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Read and understand the lesson below',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),

        IconButton(
          onPressed: _copyContent,
          tooltip: 'Copy lesson instructions',
          icon: const Icon(
            Icons.copy_rounded,
            color: accentColor,
          ),
        ),
      ],
    );
  }

  Widget _buildContentCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFE8ECF5),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: SelectableText(
        lessonContent,
        textAlign: TextAlign.start,
        style: const TextStyle(
          color: Color(0xFF30384D),
          fontSize: 16,
          height: 1.85,
          letterSpacing: 0.15,
        ),
      ),
    );
  }

  Widget _buildEmptyContent() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 40,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.menu_book_outlined,
            size: 55,
            color: Color(0xFF9AA6C5),
          ),
          SizedBox(height: 15),
          Text(
            'Lesson content is not available',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF243B80),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Please check the lesson content data and try again.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation(BuildContext context) {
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
            fontWeight: FontWeight.bold,
            fontSize: 12,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
