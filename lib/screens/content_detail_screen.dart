import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

  late final String lessonContent;

  double _fontSize = 16;
  double _readingProgress = 0;

  bool _isDarkMode = false;
  bool _isBookmarked = false;
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();

    lessonContent = getLessonText(widget.subtopic);

    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    super.dispose();
  }

  // --------------------------------------------------
  // SCROLL AND READING PROGRESS
  // --------------------------------------------------

  void _handleScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    final double progress = position.maxScrollExtent <= 0
        ? 0
        : (position.pixels / position.maxScrollExtent)
            .clamp(0.0, 1.0)
            .toDouble();

    final bool showButton = position.pixels > 350;

    if ((progress - _readingProgress).abs() > 0.01 ||
        showButton != _showBackToTop) {
      setState(() {
        _readingProgress = progress;
        _showBackToTop = showButton;
      });
    }
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;

    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  // --------------------------------------------------
  // COPY LESSON CONTENT
  // --------------------------------------------------

  Future<void> _copyContent() async {
    if (lessonContent.trim().isEmpty) {
      _showMessage('There is no lesson content to copy.');
      return;
    }

    await Clipboard.setData(
      ClipboardData(text: lessonContent),
    );

    if (!mounted) return;

    _showMessage('Lesson content copied successfully.');
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  // --------------------------------------------------
  // BOOKMARK
  // --------------------------------------------------

  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });

    _showMessage(
      _isBookmarked
          ? 'Lesson added to bookmarks.'
          : 'Lesson removed from bookmarks.',
    );
  }

  // --------------------------------------------------
  // READING SETTINGS
  // --------------------------------------------------

  void _increaseFontSize() {
    setState(() {
      if (_fontSize < 24) {
        _fontSize += 1;
      }
    });
  }

  void _decreaseFontSize() {
    setState(() {
      if (_fontSize > 13) {
        _fontSize -= 1;
      }
    });
  }

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  // --------------------------------------------------
  // MAIN SCREEN
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final bool hasContent = lessonContent.trim().isNotEmpty;

    final Color backgroundColor =
        _isDarkMode ? const Color(0xFF111827) : const Color(0xFFF4F6FC);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: _buildHeader(context),
            ),
            SliverToBoxAdapter(
              child: _buildReadingProgress(),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 30),
              sliver: SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 850,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildLessonHeading(),
                        const SizedBox(height: 18),
                        if (hasContent)
                          _buildContentCard()
                        else
                          _buildEmptyContent(),
                        const SizedBox(height: 24),
                        _buildBottomNavigation(context),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: AnimatedScale(
        scale: _showBackToTop ? 1 : 0,
        duration: const Duration(milliseconds: 200),
        child: FloatingActionButton.small(
          onPressed: _showBackToTop ? _scrollToTop : null,
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          tooltip: 'Back to top',
          child: const Icon(
            Icons.keyboard_arrow_up_rounded,
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // HEADER
  // --------------------------------------------------

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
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
              IconButton(
                tooltip: _isDarkMode
                    ? 'Switch to light reading mode'
                    : 'Switch to dark reading mode',
                onPressed: _toggleTheme,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.15),
                  foregroundColor: Colors.white,
                ),
                icon: Icon(
                  _isDarkMode
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                ),
              ),
              const SizedBox(width: 5),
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

          const SizedBox(height: 29),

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

          const SizedBox(height: 17),

          // Lesson information
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 11,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.13),
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: Colors.white.withOpacity(0.15),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.auto_stories_rounded,
                  color: Color(0xFFFFD76A),
                  size: 19,
                ),
                const SizedBox(width: 9),
                const Expanded(
                  child: Text(
                    'Study at your own pace',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '${(_readingProgress * 100).round()}% read',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // READING PROGRESS BAR
  // --------------------------------------------------

  Widget _buildReadingProgress() {
    return LinearProgressIndicator(
      value: _readingProgress,
      minHeight: 4,
      backgroundColor:
          _isDarkMode ? const Color(0xFF29364D) : const Color(0xFFE3E8F5),
      valueColor: const AlwaysStoppedAnimation<Color>(
        accentColor,
      ),
    );
  }

  // --------------------------------------------------
  // LESSON HEADING AND ACTIONS
  // --------------------------------------------------

  Widget _buildLessonHeading() {
    final Color textColor =
        _isDarkMode ? Colors.white : const Color(0xFF1C2850);

    final Color secondaryColor =
        _isDarkMode ? const Color(0xFFB6C0D5) : const Color(0xFF858DA3);

    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 5,
              height: 37,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Learning Material',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Read and understand the lesson below',
                    style: TextStyle(
                      color: secondaryColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: _toggleBookmark,
              tooltip: _isBookmarked ? 'Remove bookmark' : 'Bookmark lesson',
              icon: Icon(
                _isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: _isBookmarked ? const Color(0xFFFFB547) : accentColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildReadingToolbar(),
      ],
    );
  }

  // --------------------------------------------------
  // READING TOOLBAR
  // --------------------------------------------------

  Widget _buildReadingToolbar() {
    final Color toolbarColor =
        _isDarkMode ? const Color(0xFF1E293B) : Colors.white;

    final Color borderColor =
        _isDarkMode ? const Color(0xFF334155) : const Color(0xFFE8ECF5);

    final Color iconColor = _isDarkMode ? Colors.white : primaryColor;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: toolbarColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(
            Icons.text_fields_rounded,
            color: iconColor,
            size: 20,
          ),
          const SizedBox(width: 7),
          const Text(
            'Text size',
            style: TextStyle(
              color: Color(0xFF8992A7),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: _decreaseFontSize,
            tooltip: 'Decrease text size',
            visualDensity: VisualDensity.compact,
            icon: Icon(
              Icons.remove_circle_outline_rounded,
              color: iconColor,
            ),
          ),
          Text(
            _fontSize.round().toString(),
            style: TextStyle(
              color: iconColor,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            onPressed: _increaseFontSize,
            tooltip: 'Increase text size',
            visualDensity: VisualDensity.compact,
            icon: Icon(
              Icons.add_circle_outline_rounded,
              color: iconColor,
            ),
          ),
          Container(
            width: 1,
            height: 25,
            color: borderColor,
          ),
          IconButton(
            onPressed: _copyContent,
            tooltip: 'Copy lesson',
            visualDensity: VisualDensity.compact,
            icon: Icon(
              Icons.copy_rounded,
              color: iconColor,
              size: 19,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // LESSON CONTENT CARD
  // --------------------------------------------------

  Widget _buildContentCard() {
    final Color cardColor =
        _isDarkMode ? const Color(0xFF1E293B) : Colors.white;

    final Color textColor =
        _isDarkMode ? const Color(0xFFE5EAF5) : const Color(0xFF30384D);

    final Color borderColor =
        _isDarkMode ? const Color(0xFF334155) : const Color(0xFFE8ECF5);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: _isDarkMode
                ? Colors.black.withOpacity(0.12)
                : primaryColor.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: SelectableText(
        lessonContent,
        textAlign: TextAlign.start,
        style: TextStyle(
          color: textColor,
          fontSize: _fontSize,
          height: 1.85,
          letterSpacing: 0.15,
        ),
      ),
    );
  }

  // --------------------------------------------------
  // EMPTY CONTENT
  // --------------------------------------------------

  Widget _buildEmptyContent() {
    final Color cardColor =
        _isDarkMode ? const Color(0xFF1E293B) : Colors.white;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 40,
      ),
      decoration: BoxDecoration(
        color: cardColor,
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
              color: Color(0xFF526DE0),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Please check the lesson content data and try again.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // BOTTOM NAVIGATION
  // --------------------------------------------------

  Widget _buildBottomNavigation(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back_rounded),
        label: const Text('BACK TO LESSONS'),
        style: OutlinedButton.styleFrom(
          foregroundColor: _isDarkMode ? Colors.white : primaryColor,
          side: BorderSide(
            color:
                _isDarkMode ? const Color(0xFF526DE0) : const Color(0xFFCBD4F0),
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

  Widget buildLessonResources() {
    final resources = getLessonResources(widget.subtopic);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'EXTRA LEARNING RESOURCES',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF243B80),
          ),
        ),
        const SizedBox(height: 12),
        ...resources.map(
          (resource) => Card(
            child: ListTile(
              leading: const Icon(
                Icons.language_rounded,
                color: Color(0xFF526DE0),
              ),
              title: Text(resource.title),
              subtitle: Text(resource.description),
              trailing: const Icon(
                Icons.open_in_new_rounded,
              ),
              onTap: () {
                Clipboard.setData(
                  ClipboardData(text: resource.url),
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Resource link copied. Paste it into your browser.',
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
