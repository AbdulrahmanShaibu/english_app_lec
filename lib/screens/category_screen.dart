
import 'package:flutter/material.dart';
import '../data/learning_data.dart';
import 'subtopic_screen.dart';

class CategoryScreen extends StatefulWidget {
  final String level;

  const CategoryScreen({
    super.key,
    required this.level,
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  static const Color primaryColor = Color(0xFF243B80);
  static const Color accentColor = Color(0xFF526DE0);
  static const Color backgroundColor = Color(0xFFF4F6FC);

  final TextEditingController _searchController =
      TextEditingController();

  final Set<String> _favoriteCategories = {};

  bool _showSavedOnly = false;
  bool _sortAlphabetically = false;

  String? _recentCategory;

  List<dynamic> get _visibleCategories {
    final List<dynamic> result = learningCategories.where((category) {
      final matchesSearch = category.title
          .toLowerCase()
          .contains(_searchController.text.trim().toLowerCase());

      final matchesSaved = !_showSavedOnly ||
          _favoriteCategories.contains(category.title);

      return matchesSearch && matchesSaved;
    }).toList();

    if (_sortAlphabetically) {
      result.sort(
        (a, b) => a.title.toLowerCase().compareTo(
              b.title.toLowerCase(),
            ),
      );
    }

    return result;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openCategory(dynamic category) {
    setState(() {
      _recentCategory = category.title;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SubtopicScreen(
          categoryTitle: category.title,
        ),
      ),
    );
  }

  void _toggleFavorite(String title) {
    final bool wasSaved = _favoriteCategories.contains(title);

    setState(() {
      if (wasSaved) {
        _favoriteCategories.remove(title);
      } else {
        _favoriteCategories.add(title);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasSaved
              ? '$title removed from saved categories'
              : '$title added to saved categories',
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final categories = _visibleCategories;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: _buildHeader(context),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 25, 22, 16),
                child: _buildWelcomeSection(),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _buildSearchField(),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 17, 20, 10),
                child: _buildFilterSection(),
              ),
            ),

            if (_recentCategory != null)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 5, 20, 17),
                  child: _buildContinueLearning(),
                ),
              ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 8, 22, 13),
                child: _buildSectionHeading(categories.length),
              ),
            ),

            if (categories.isEmpty)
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
                      final category = categories[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 13),
                        child: _CategoryCard(
                          title: category.title,
                          icon: category.icon,
                          number: index + 1,
                          isFavorite: _favoriteCategories
                              .contains(category.title),
                          onTap: () => _openCategory(category),
                          onFavorite: () =>
                              _toggleFavorite(category.title),
                        ),
                      );
                    },
                    childCount: categories.length,
                  ),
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

  Widget _buildHeader(BuildContext context) {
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
                      Icons.school_rounded,
                      color: Colors.white,
                      size: 15,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'LEARN',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 29),

          const Text(
            'Explore Your\nLearning Subjects',
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.w900,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Develop your English skills through '
            'structured lessons and interactive practice.',
            style: TextStyle(
              color: Color(0xFFDCE4FF),
              fontSize: 13,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 19),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.13),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white.withOpacity(0.17),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.school_outlined,
                  color: Color(0xFFFFD76A),
                  size: 21,
                ),
                const SizedBox(width: 10),
                const Text(
                  'CURRENT LEVEL',
                  style: TextStyle(
                    color: Color(0xFFDCE4FF),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    widget.level,
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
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
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Learning Categories',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1C2850),
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Choose a subject to explore and practice.',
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
            Icons.category_rounded,
            color: primaryColor,
            size: 24,
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // SEARCH
  // --------------------------------------------------

  Widget _buildSearchField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE8EBF4),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: 'Search learning categories...',
          hintStyle: const TextStyle(
            color: Color(0xFF9AA2B5),
            fontSize: 13,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: accentColor,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  tooltip: 'Clear search',
                  onPressed: _clearSearch,
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Colors.blueGrey,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // FILTERS AND SORTING
  // --------------------------------------------------

  Widget _buildFilterSection() {
    return Row(
      children: [
        Expanded(
          child: Wrap(
            spacing: 8,
            children: [
              _buildFilterChip(
                title: 'All',
                selected: !_showSavedOnly,
                icon: Icons.grid_view_rounded,
                onTap: () {
                  setState(() {
                    _showSavedOnly = false;
                  });
                },
              ),
              _buildFilterChip(
                title: 'Saved',
                selected: _showSavedOnly,
                icon: Icons.bookmark_rounded,
                onTap: () {
                  setState(() {
                    _showSavedOnly = true;
                  });
                },
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: _sortAlphabetically
              ? 'Show original order'
              : 'Sort alphabetically',
          onPressed: () {
            setState(() {
              _sortAlphabetically = !_sortAlphabetically;
            });
          },
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(
                color: Color(0xFFE8EBF4),
              ),
            ),
          ),
          icon: Icon(
            _sortAlphabetically
                ? Icons.sort_by_alpha_rounded
                : Icons.sort_rounded,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip({
    required String title,
    required bool selected,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return FilterChip(
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onTap(),
      avatar: Icon(
        icon,
        size: 16,
        color: selected ? Colors.white : primaryColor,
      ),
      label: Text(title),
      labelStyle: TextStyle(
        color: selected ? Colors.white : primaryColor,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
      backgroundColor: Colors.white,
      selectedColor: primaryColor,
      side: BorderSide(
        color: selected
            ? primaryColor
            : const Color(0xFFE6E9F2),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  // --------------------------------------------------
  // CONTINUE LEARNING
  // --------------------------------------------------

  Widget _buildContinueLearning() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          final category = learningCategories.firstWhere(
            (item) => item.title == _recentCategory,
          );

          _openCategory(category);
        },
        borderRadius: BorderRadius.circular(17),
        child: Ink(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF243B80),
                Color(0xFF526DE0),
              ],
            ),
            borderRadius: BorderRadius.circular(17),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.15),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.17),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CONTINUE LEARNING',
                      style: TextStyle(
                        color: Color(0xFFDCE4FF),
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _recentCategory ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // SECTION HEADING
  // --------------------------------------------------

  Widget _buildSectionHeading(int count) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Available Subjects',
            style: TextStyle(
              color: Color(0xFF1C2850),
              fontSize: 16,
              fontWeight: FontWeight.w800,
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
            '$count ${count == 1 ? 'category' : 'categories'}',
            style: const TextStyle(
              color: primaryColor,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // EMPTY STATE
  // --------------------------------------------------

  Widget _buildEmptyState() {
    final bool isSearching =
        _searchController.text.trim().isNotEmpty;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 85,
              height: 85,
              decoration: BoxDecoration(
                color: const Color(0xFFE9EDFF),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(
                isSearching
                    ? Icons.search_off_rounded
                    : Icons.bookmark_border_rounded,
                color: primaryColor,
                size: 40,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              isSearching
                  ? 'No categories found'
                  : 'No saved categories yet',
              style: const TextStyle(
                color: Color(0xFF1C2850),
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isSearching
                  ? 'Try another search keyword.'
                  : 'Tap the bookmark icon on a category to save it.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF858DA3),
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _showSavedOnly = false;
                  _searchController.clear();
                });
              },
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Show all categories'),
              style: OutlinedButton.styleFrom(
                foregroundColor: primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================
// CATEGORY CARD
// ==================================================

class _CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final int number;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const _CategoryCard({
    required this.title,
    required this.icon,
    required this.number,
    required this.isFavorite,
    required this.onTap,
    required this.onFavorite,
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
              // Category number
              Container(
                width: 29,
                height: 29,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F2FA),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  number.toString().padLeft(2, '0'),
                  style: const TextStyle(
                    color: Color(0xFF7B85A0),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Category icon
              Container(
                width: 53,
                height: 53,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFE8EDFF),
                      Color(0xFFF2F4FF),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: primaryColor,
                  size: 27,
                ),
              ),

              const SizedBox(width: 14),

              // Category title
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
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Explore lessons and practice',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Color(0xFF9299AA),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 5),

              // Favourite button
              IconButton(
                tooltip: isFavorite
                    ? 'Remove from saved'
                    : 'Save category',
                onPressed: onFavorite,
                visualDensity: VisualDensity.compact,
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    isFavorite
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    key: ValueKey(isFavorite),
                    color: isFavorite
                        ? const Color(0xFFFFB547)
                        : const Color(0xFF9299AA),
                    size: 23,
                  ),
                ),
              ),

              // Navigation icon
              Container(
                width: 33,
                height: 33,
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
