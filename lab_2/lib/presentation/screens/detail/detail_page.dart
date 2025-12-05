import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lab_2/domain/entities/featured_recipe.dart';
import 'package:lab_2/domain/entities/recipe_details.dart';
import 'package:lab_2/presentation/bloc/recipe_detail/recipe_detail_cubit.dart';
import 'package:lab_2/presentation/constants/app_colors.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, this.preview});

  static const routeName = '/detail';

  final FeaturedRecipe? preview;

  @override
  Widget build(BuildContext context) {
    final routePreview = ModalRoute.of(context)?.settings.arguments;
    final initialPreview =
        preview ?? (routePreview is FeaturedRecipe ? routePreview : null);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8FA),
        body: SafeArea(
          child: BlocBuilder<RecipeDetailCubit, RecipeDetailState>(
            builder: (context, state) {
              final previewRecipe = state.previewRecipe ?? initialPreview;

              if (state.status == RecipeDetailStatus.loading &&
                  state.details == null) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.status == RecipeDetailStatus.failure &&
                  state.details == null) {
                return _DetailError(
                  message: state.errorMessage ?? 'Failed to load recipe.',
                  onRetry: () =>
                      context.read<RecipeDetailCubit>().load(),
                );
              }

              final recipe = _mergeRecipeOverview(
                state.details?.recipe ??
                    _overviewFromPreview(previewRecipe) ??
                    _fallbackDetails.recipe,
                _fallbackDetails.recipe,
              );
              final chef = state.details?.chef ?? _fallbackDetails.chef;
              final ingredients =
                  state.details?.ingredients ?? _fallbackDetails.ingredients;
              final serves = state.details?.serves ?? _fallbackDetails.serves;
              final totalItems =
                  state.details?.totalItems ?? ingredients.length;
              final steps = state.details?.procedureSteps ??
                  _fallbackDetails.procedureSteps;

              final hasReviews = recipe.reviewsLabel.isNotEmpty;

              return Column(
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
                            if (hasReviews)
                              Text(
                                '(${recipe.reviewsLabel})',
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
                            CircleAvatar(
                              radius: 18,
                              backgroundImage: _buildAvatar(chef.profileImage),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    chef.name,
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
                                        chef.location,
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
                                chef.isFollowing ? 'Following' : 'Follow',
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
                                  serves,
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: const Color(0xFFB2B3B8),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '$totalItems Items',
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
            );
          },
        ),
      ),
    ),
  );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.recipe});

  final RecipeOverview recipe;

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
                  child: Icon(
                    recipe.isBookmarked
                        ? Icons.bookmark
                        : Icons.bookmark_border,
                    size: 16,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 10),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.black87,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      recipe.cookTime,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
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

class _IngredientTile extends StatelessWidget {
  const _IngredientTile({required this.item});

  final Ingredient item;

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
              child: _buildIngredientIcon(item.icon),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                item.name,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF121212),
                ),
              ),
            ),
            Text(
              item.quantity,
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

class _DetailError extends StatelessWidget {
  const _DetailError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

ImageProvider _buildAvatar(String path) {
  if (path.startsWith('http')) {
    return NetworkImage(path);
  }
  return AssetImage(path);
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

Widget _buildIngredientIcon(String path) {
  if (path.startsWith('http')) {
    return Image.network(path, height: 50, width: 50, fit: BoxFit.cover);
  }
  return Image.asset(path, height: 50, width: 50, fit: BoxFit.cover);
}

RecipeOverview _mergeRecipeOverview(
  RecipeOverview primary,
  RecipeOverview fallback,
) {
  return RecipeOverview(
    id: primary.id ?? fallback.id,
    title: primary.title.isNotEmpty ? primary.title : fallback.title,
    image: primary.image.isNotEmpty ? primary.image : fallback.image,
    rating: primary.rating > 0 ? primary.rating : fallback.rating,
    reviewsLabel: primary.reviewsLabel.isNotEmpty
        ? primary.reviewsLabel
        : fallback.reviewsLabel,
    cookTime:
        primary.cookTime.isNotEmpty ? primary.cookTime : fallback.cookTime,
    isBookmarked: primary.isBookmarked,
  );
}

RecipeOverview? _overviewFromPreview(FeaturedRecipe? preview) {
  if (preview == null) return null;
  return RecipeOverview(
    id: preview.id,
    title: preview.title,
    image: preview.image,
    rating: preview.rating,
    reviewsLabel: '',
    cookTime: preview.minutes > 0 ? '${preview.minutes} mins' : '',
    isBookmarked: preview.isBookmarked,
  );
}

const _fallbackDetails = RecipeDetails(
  recipe: RecipeOverview(
    title: 'Classic Greek Salad',
    image: 'assets/images/clasic-greek-salat.png',
    rating: 4.5,
    reviewsLabel: '13k Reviews',
    cookTime: '15 mins',
  ),
  chef: Chef(
    name: 'Laura Wilson',
    profileImage: 'https://i.pravatar.cc/120?img=32',
    location: 'Lagos, Nigeria',
  ),
  serves: '1 serve',
  totalItems: 4,
  ingredients: [
    Ingredient(
      name: 'Tomatoes',
      quantity: '500g',
      icon: 'assets/images/tomatos.png',
    ),
    Ingredient(
      name: 'Cabbage',
      quantity: '300g',
      icon: 'assets/images/cabbage.png',
    ),
    Ingredient(
      name: 'Taco',
      quantity: '300g',
      icon: 'assets/images/taco.png',
    ),
    Ingredient(
      name: 'Slice Bread',
      quantity: '300g',
      icon: 'assets/images/Image.png',
    ),
  ],
  procedureSteps: [
    'Toast the buns until lightly crisp on both sides.',
    'Season the chicken, then grill it for 6 minutes per side.',
    'Assemble the burger with sauce, veggies, and fries on the side.',
  ],
);
