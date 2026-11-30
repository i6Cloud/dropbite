
import 'package:flutter/material.dart';

import 'data/menu_data.dart';
import 'models/menu_item.dart';
import 'utils/app_colors.dart';
import 'widgets/menu_card.dart';

void main() {
  runApp(const DropBiteApp());
}

class DropBiteApp extends StatelessWidget {
  const DropBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DropBite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  final List<String> _categories = [
    'All',
    'Rice',
    'Fast Food',
    'Snacks',
    'Drinks',
    'Dessert',
  ];

  String _selectedCategory = 'All';
  String _searchQuery = '';

  final Set<int> _favoriteIds = {};
  int _cartCount = 0;

  List<MenuItem> get _filteredMenus {
    return menuItems.where((item) {
      final matchesCategory = _selectedCategory == 'All' ||
          item.category == _selectedCategory;

      final matchesSearch = item.name
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  18, 8, 18, 22,
                ),
                children: [
                  _buildGreeting(),

                  const SizedBox(height: 17),

                  _buildSearchField(),

                  const SizedBox(height: 19),

                  _buildPromoBanner(),

                  const SizedBox(height: 23),

                  _buildSectionHeading(
                    'Categories',
                    'Explore',
                  ),

                  const SizedBox(height: 12),

                  _buildCategoryList(),

                  const SizedBox(height: 23),

                  _buildSectionHeading(
                    'Popular Near You',
                    'See all',
                  ),

                  const SizedBox(height: 13),

                  if (_filteredMenus.isEmpty)
                    _buildEmptyState()
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(),
                      itemCount: _filteredMenus.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 14,
                        childAspectRatio: 0.69,
                      ),
                      itemBuilder: (context, index) {
                        final item = _filteredMenus[index];

                        return MenuCard(
                          item: item,
                          isFavorite:
                              _favoriteIds.contains(item.id),

                          onFavoriteTap: () {
                            setState(() {
                              if (_favoriteIds.contains(item.id)) {
                                _favoriteIds.remove(item.id);
                              } else {
                                _favoriteIds.add(item.id);
                              }
                            });
                          },

                          onAddTap: () {
                            setState(() {
                              _cartCount++;
                            });

                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${item.name} ditambahkan ke keranjang',
                                  ),
                                  duration:
                                      const Duration(seconds: 1),
                                  backgroundColor: AppColors.dark,
                                ),
                              );
                          },
                        );
                      },
                    ),

                  const SizedBox(height: 12),

                  const Center(
                    child: Text(
                      'Good food, delivered with love.',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.delivery_dining_rounded,
              color: Colors.white,
              size: 25,
            ),
          ),

          const SizedBox(width: 10),

          const Text(
            'DropBite',
            style: TextStyle(
              color: AppColors.dark,
              fontSize: 21,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.6,
            ),
          ),

          const Spacer(),

          _headerIcon(
            Icons.notifications_none_rounded,
          ),

          const SizedBox(width: 9),

          Stack(
            clipBehavior: Clip.none,
            children: [
              _headerIcon(
                Icons.shopping_bag_outlined,
              ),

              if (_cartCount > 0)
                Positioned(
                  right: -4,
                  top: -5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.secondary,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$_cartCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _headerIcon(IconData icon) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Icon(
        icon,
        color: AppColors.dark,
        size: 20,
      ),
    );
  }

  // GREETING AND LOCATION
  Widget _buildGreeting() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Delivering to',
          style: TextStyle(
            color: AppColors.muted,
            fontSize: 12,
          ),
        ),

        SizedBox(height: 3),

        Row(
          children: [
            Icon(
              Icons.location_on_rounded,
              color: AppColors.primary,
              size: 17,
            ),

            SizedBox(width: 3),

            Text(
              'Your Location',
              style: TextStyle(
                color: AppColors.dark,
                fontWeight: FontWeight.w800,
                fontSize: 14,
              ),
            ),

            SizedBox(width: 3),

            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.dark,
              size: 18,
            ),
          ],
        ),

        SizedBox(height: 16),

        Text(
          'What are you craving today?',
          style: TextStyle(
            color: AppColors.dark,
            fontSize: 22,
            height: 1.2,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),

        SizedBox(height: 4),

        Text(
          'Find your favorite meals and drinks.',
          style: TextStyle(
            color: AppColors.muted,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // SEARCH
  Widget _buildSearchField() {
    return Container(
      height: 49,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            color: AppColors.muted,
            size: 21,
          ),

          const SizedBox(width: 9),

          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: const InputDecoration(
                hintText:
                    'Search food, drinks, and more...',
                hintStyle: TextStyle(
                  color: AppColors.muted,
                  fontSize: 12,
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),

          if (_searchQuery.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();

                setState(() {
                  _searchQuery = '';
                });
              },
              child: const Icon(
                Icons.close_rounded,
                color: AppColors.muted,
                size: 19,
              ),
            ),
        ],
      ),
    );
  }

  // PROMOTION BANNER
  Widget _buildPromoBanner() {
    return Container(
      height: 153,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        gradient: const LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -25,
            top: -42,
            child: Container(
              height: 170,
              width: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(
                  alpha: 0.10,
                ),
              ),
            ),
          ),

          Positioned(
            right: 15,
            bottom: -35,
            child: Container(
              height: 115,
              width: 115,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(
                  alpha: 0.08,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(
              18, 16, 15, 15,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.peach,
                          borderRadius:
                              BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'LIMITED OFFER',
                          style: TextStyle(
                            color: AppColors.dark,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),

                      const SizedBox(height: 9),

                      const Text(
                        'Delicious deals\nup to 30% OFF!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          height: 1.15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        'Use code: BITE30',
                        style: TextStyle(
                          color: Color(0xFFFFE7D0),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.lunch_dining_rounded,
                  color: Color(0xFFFFD9A8),
                  size: 76,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SECTION TITLE
  Widget _buildSectionHeading(
    String title,
    String action,
  ) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.dark,
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
        ),

        const Spacer(),

        Text(
          action,
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  // CATEGORY FILTER
  Widget _buildCategoryList() {
    return SizedBox(
      height: 39,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, _) =>
            const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];

          final isSelected =
              _selectedCategory == category;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(
                milliseconds: 180,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 17,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.border,
                ),
              ),
              child: Text(
                category,
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : AppColors.dark,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // EMPTY SEARCH RESULT
  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 35,
      ),
      alignment: Alignment.center,
      child: const Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            color: AppColors.peach,
            size: 42,
          ),

          SizedBox(height: 8),

          Text(
            'Menu tidak ditemukan',
            style: TextStyle(
              color: AppColors.dark,
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: 3),

          Text(
            'Coba kata kunci atau kategori lain.',
            style: TextStyle(
              color: AppColors.muted,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget _buildBottomNavigation() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        16, 10, 16, 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(
            color: AppColors.border,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.dark.withValues(
              alpha: 0.04,
            ),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: const Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceAround,
        children: [
          _BottomNavItem(
            icon: Icons.home_rounded,
            label: 'Home',
            selected: true,
          ),

          _BottomNavItem(
            icon: Icons.favorite_border,
            label: 'Favorite',
          ),

          _BottomNavItem(
            icon: Icons.receipt_long_outlined,
            label: 'Orders',
          ),

          _BottomNavItem(
            icon: Icons.person_outline,
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// BOTTOM NAVIGATION ITEM
class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? AppColors.primary
        : AppColors.muted;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: color,
          size: 21,
        ),

        const SizedBox(height: 4),

        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: selected
                ? FontWeight.w800
                : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
