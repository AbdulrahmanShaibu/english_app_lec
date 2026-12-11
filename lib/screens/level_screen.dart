
import 'package:flutter/material.dart';
import '../data/learning_data.dart';
import 'category_screen.dart';

class LevelScreen extends StatefulWidget {
  const LevelScreen({super.key});

  @override
  State<LevelScreen> createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> {
  static const Color primaryColor = Color(0xFF243B80);
  static const Color accentColor = Color(0xFF526DE0);
  static const Color backgroundColor = Color(0xFFF4F6FC);

  final TextEditingController _searchController =
      TextEditingController();

  final Set<String> _favoriteLevels = <String>{};

  String? _recentLevel;
  bool _showFavoritesOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Filter levels according to search and favorites.
  List<dynamic> get _filteredLevels {
    final query = _searchController.text.trim().toLowerCase();

    return learningLevels.where((level) {
      final matchesSearch =
          level.title.toLowerCase().contains(query);

      final matchesFavorite = !_showFavoritesOnly ||
          _favoriteLevels.contains(level.title);

      return matchesSearch && matchesFavorite;
    }).toList();
  }

  // Open the selected learning level.
  void _openLevel(String title) {
    setState(() {
      _recentLevel = title;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryScreen(level: title),
      ),
    );
  }

  // Add or remove a favorite.
  void _toggleFavorite(String title) {
    setState(() {
      if (_favoriteLevels.contains(title)) {
        _favoriteLevels.remove(title);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title removed from saved levels.'),
            duration: const Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        _favoriteLevels.add(title);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title added to saved levels.'),
            duration: const Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final levels = _filteredLevels;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: _buildHeader(),
            ),

            SliverToBoxAdapter(
              child: _buildWelcomeSection(),
            ),

            SliverToBoxAdapter(
              child: _buildSearchSection(),
            ),

            // Continue learning section.
            if (_recentLevel != null &&
                !_showFavoritesOnly &&
                _searchController.text.isEmpty)
              SliverToBoxAdapter(
                child: _buildContinueLearning(),
              ),

            SliverToBoxAdapter(
              child: _buildSectionHeading(levels.length),
            ),

            // Empty state.
            if (levels.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _buildEmptyState(),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 5, 18, 30),
                sliver: SliverLayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.crossAxisExtent;

                    final crossAxisCount = width >= 850
                        ? 4
                        : width >= 550
                            ? 3
                            : 2;

                    return SliverGrid(
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 17,
                        childAspectRatio: 0.83,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final level = levels[index];

                          return _LevelCard(
                            title: level.title,
                            imageUrl: level.imageUrl,
                            number: learningLevels.indexOf(level) + 1,
                            isFavorite:
                                _favoriteLevels.contains(level.title),
                            onTap: () => _openLevel(level.title),
                            onFavoriteTap: () =>
                                _toggleFavorite(level.title),
                          );
                        },
                        childCount: levels.length,
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // HEADER
  // --------------------------------------------------

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(23, 22, 23, 30),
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
              Container(
                width: 49,
                height: 49,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    'assets/images/school.png',
                    width: 49,
                    height: 49,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.school_rounded,
                        color: Colors.white,
                        size: 28,
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LUMINOUS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                    Text(
                      'ENGLISH CLASS',
                      style: TextStyle(
                        color: Color(0xFFDCE4FF),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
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
                      Icons.auto_awesome_rounded,
                      color: Colors.white,
                      size: 14,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'LEARN',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          const Text(
            'Welcome to Your\nLearning Journey!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.w900,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Build your English skills through lessons, '
            'pronunciation, listening and practice.',
            style: TextStyle(
              color: Color(0xFFDCE4FF),
              fontSize: 13,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 22),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.13),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white.withOpacity(0.16),
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.lightbulb_outline_rounded,
                  color: Color(0xFFFFD76A),
                  size: 22,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Small steps every day lead to great progress.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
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
  // WELCOME SECTION
  // --------------------------------------------------

  Widget _buildWelcomeSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 25, 22, 15),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose Your Level',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1C2850),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Select a level to start learning English.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF858DA3),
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
              Icons.menu_book_rounded,
              color: primaryColor,
              size: 25,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // SEARCH AND FILTERS
  // --------------------------------------------------

  Widget _buildSearchSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            onChanged: (_) {
              setState(() {});
            },
            decoration: InputDecoration(
              hintText: 'Search learning levels...',
              hintStyle: const TextStyle(
                color: Color(0xFF9AA3B8),
                fontSize: 13,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: primaryColor,
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Color(0xFFE8ECF5),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: accentColor,
                  width: 1.5,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              _buildFilterChip(
                title: 'All Levels',
                icon: Icons.grid_view_rounded,
                selected: !_showFavoritesOnly,
                onTap: () {
                  setState(() {
                    _showFavoritesOnly = false;
                  });
                },
              ),

              const SizedBox(width: 10),

              _buildFilterChip(
                title: 'Saved',
                icon: Icons.bookmark_rounded,
                selected: _showFavoritesOnly,
                onTap: () {
                  setState(() {
                    _showFavoritesOnly = true;
                  });
                },
              ),

              const Spacer(),

              Text(
                '${_favoriteLevels.length} saved',
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF858DA3),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String title,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: Material(
        color: selected ? primaryColor : Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 11,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: selected ? Colors.white : primaryColor,
                ),
                const SizedBox(width: 7),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.white : primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // CONTINUE LEARNING
  // --------------------------------------------------

  Widget _buildContinueLearning() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 5),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        child: InkWell(
          borderRadius: BorderRadius.circular(17),
          onTap: () => _openLevel(_recentLevel!),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17),
              border: Border.all(
                color: const Color(0xFFE8ECF5),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9EDFF),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.play_circle_fill_rounded,
                    color: primaryColor,
                    size: 28,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CONTINUE LEARNING',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                          color: accentColor,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _recentLevel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1C2850),
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 17,
                  color: primaryColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // SECTION HEADING
  // --------------------------------------------------

  Widget _buildSectionHeading(int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 25, 22, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _showFavoritesOnly
                  ? 'Your Saved Levels'
                  : 'Available Learning Levels',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1C2850),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE9EDFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$count levels',
              style: const TextStyle(
                fontSize: 10,
                color: primaryColor,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // EMPTY STATE
  // --------------------------------------------------

  Widget _buildEmptyState() {
    final hasSearch = _searchController.text.isNotEmpty;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(23),
              decoration: BoxDecoration(
                color: const Color(0xFFE9EDFF),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(
                hasSearch
                    ? Icons.search_off_rounded
                    : Icons.bookmark_border_rounded,
                color: primaryColor,
                size: 45,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              hasSearch
                  ? 'No matching levels found'
                  : 'No saved levels yet',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1C2850),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              hasSearch
                  ? 'Try another search term.'
                  : 'Bookmark a learning level to find it here.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF858DA3),
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 18),

            if (hasSearch)
              TextButton.icon(
                onPressed: () {
                  _searchController.clear();
                  setState(() {});
                },
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Clear Search'),
              )
            else if (_showFavoritesOnly)
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _showFavoritesOnly = false;
                  });
                },
                icon: const Icon(Icons.grid_view_rounded),
                label: const Text('View All Levels'),
              ),
          ],
        ),
      ),
    );
  }
}

// ==================================================
// LEARNING LEVEL CARD
// ==================================================

class _LevelCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final int number;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const _LevelCard({
    required this.title,
    required this.imageUrl,
    required this.number,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
  });

  static const Color primaryColor = Color(0xFF243B80);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(21),
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shadowColor: const Color(0xFF243B80).withOpacity(0.12),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Level image.
                  Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;

                      return Container(
                        color: const Color(0xFFE9EDFF),
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: primaryColor,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFE9EDFF),
                        child: const Center(
                          child: Icon(
                            Icons.menu_book_rounded,
                            color: primaryColor,
                            size: 55,
                          ),
                        ),
                      );
                    },
                  ),

                  // Image gradient.
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Color(0x55000000),
                        ],
                        stops: [0.55, 1.0],
                      ),
                    ),
                  ),

                  // Level number.
                  Positioned(
                    top: 11,
                    left: 11,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'LEVEL ${number.toString().padLeft(2, '0')}',
                        style: const TextStyle(
                          color: primaryColor,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ),

                  // Favorite button.
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),
                      child: IconButton(
                        tooltip: isFavorite
                            ? 'Remove from saved levels'
                            : 'Save this level',
                        visualDensity: VisualDensity.compact,
                        onPressed: onFavoriteTap,
                        icon: Icon(
                          isFavorite
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          color: isFavorite
                              ? Colors.orange
                              : primaryColor,
                          size: 21,
                        ),
                      ),
                    ),
                  ),

                  // Arrow indicator.
                  const Positioned(
                    bottom: 12,
                    right: 12,
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 21,
                    ),
                  ),
                ],
              ),
            ),

            // Level title.
            Container(
              padding: const EdgeInsets.fromLTRB(12, 13, 12, 15),
              child: Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF1C2850),
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
