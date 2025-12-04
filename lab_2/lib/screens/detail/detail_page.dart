import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lab_2/constants/app_colors.dart';
import 'package:lab_2/models/featured_recipe.dart';

const _fallbackRecipe = FeaturedRecipe(
  title: 'Classic Greek Salad',
  minutes: 15,
  rating: 4.5,
  image: 'assets/images/clasic-greek-salat.png',
  category: 'Italian',
);

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  static const routeName = '/detail';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final FeaturedRecipe recipe =
        args is FeaturedRecipe ? args : _fallbackRecipe;

    const authorName = 'Laura Wilson';
    const authorLocation = 'Lagos, Nigeria';
    const reviewsLabel = '13k Reviews';

    const ingredients = [
      _Ingredient(
        title: 'Tomatoes',
        amount: '500g',
        assetPath: 'assets/images/tomatos.png',
      ),
      _Ingredient(
        title: 'Cabbage',
        amount: '300g',
        assetPath: 'assets/images/cabbage.png',
      ),
      _Ingredient(
        title: 'Taco',
        amount: '300g',
        assetPath: 'assets/images/taco.png',
      ),
      _Ingredient(
        title: 'Slice Bread',
        amount: '300g',
        assetPath: 'assets/images/Image.png',
      ),
    ];

    const steps = [
      'Toast the buns until lightly crisp on both sides.',
      'Season the chicken, then grill it for 6 minutes per side.',
      'Assemble the burger with sauce, veggies, and fries on the side.',
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8FA),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minHeight: 36,
                        minWidth: 36,
                      ),
                      splashRadius: 20,
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.black,
                        size: 20,
                      ),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const Spacer(),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minHeight: 36,
                        minWidth: 36,
                      ),
                      splashRadius: 20,
                      icon: const Icon(
                        Icons.more_horiz,
                        color: Colors.black,
                        size: 24,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeaderCard(recipe: recipe),
                      const SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              recipe.title,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Text(
                            '($reviewsLabel)',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 18,
                            backgroundImage:
                                NetworkImage('https://i.pravatar.cc/120?img=32'),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  authorName,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on_outlined,
                                      size: 16,
                                      color: Color(0xFFB2B3B8),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      authorLocation,
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: const Color(0xFFB2B3B8),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accentColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 26,
                                vertical: 12,
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'Follow',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        height: 44,
                        child: TabBar(
                          indicator: BoxDecoration(
                            color: accentColor,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          indicatorColor: Colors.transparent,
                          dividerColor: Colors.transparent,
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicatorPadding:
                              const EdgeInsets.symmetric(horizontal: 4),
                          labelPadding: EdgeInsets.zero,
                          labelStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          unselectedLabelStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                          labelColor: Colors.white,
                          unselectedLabelColor: const Color(0xFF8E8F92),
                          tabs: const [
                            Tab(child: _DetailTabLabel('Ingredient')),
                            Tab(child: _DetailTabLabel('Procedure')),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.room_service_outlined,
                                size: 18,
                                color: Color(0xFFB2B3B8),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '1 serve',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: const Color(0xFFB2B3B8),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '${ingredients.length} Items',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: const Color(0xFFB2B3B8),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        height: 320,
                        child: TabBarView(
                          children: [
                            ListView.separated(
                              itemCount: ingredients.length,
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.zero,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                return _IngredientTile(
                                  item: ingredients[index],
                                );
                              },
                            ),
                            ListView.separated(
                              itemCount: steps.length,
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.zero,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                return _StepTile(
                                  stepNumber: index + 1,
                                  text: steps[index],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 36),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.recipe});

  final FeaturedRecipe recipe;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: _buildDetailImage(
            recipe.image,
            height: 190,
            width: double.infinity,
          ),
        ),
        Positioned(
          right: 16,
          top: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD78B),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, size: 16, color: Color(0xFFFFA000)),
                const SizedBox(width: 4),
                Text(
                  recipe.rating.toStringAsFixed(1),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 16,
          bottom: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Container(
                  height: 28,
                  width: 28,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.bookmark_border,
                    size: 16,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildDetailImage(
  String path, {
  double? height,
  double? width,
  BoxFit fit = BoxFit.cover,
}) {
  if (path.startsWith('http')) {
    return Image.network(path, height: height, width: width, fit: fit);
  }
  return Image.asset(path, height: height, width: width, fit: fit);
}

class _Ingredient {
  final String title;
  final String amount;
  final String assetPath;

  const _Ingredient({
    required this.title,
    required this.amount,
    required this.assetPath,
  });
}

class _IngredientTile extends StatelessWidget {
  const _IngredientTile({required this.item});

  final _Ingredient item;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      decoration: BoxDecoration(
        color: const Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                item.assetPath,
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                item.title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF121212),
                ),
              ),
            ),
            Text(
              item.amount,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF9E9FA3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailTabLabel extends StatelessWidget {
  const _DetailTabLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Center(
        child: Text(text),
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({required this.stepNumber, required this.text});

  final int stepNumber;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(
              '$stepNumber',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: accentColor,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: const Color(0xFF484848),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
