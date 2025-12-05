import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lab_2/presentation/bloc/recipe/recipe_bloc.dart';
import 'package:lab_2/presentation/constants/app_colors.dart';
import 'package:lab_2/presentation/widgets/new_recipe_card.dart';
import 'package:lab_2/presentation/widgets/recipe_card.dart';

class GreetingScreen extends StatelessWidget {
  const GreetingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<RecipeBloc, RecipeState>(
          builder: (context, state) {
            switch (state.status) {
              case RecipeStatus.initial:
              case RecipeStatus.loading:
                return const Center(child: CircularProgressIndicator());
              case RecipeStatus.failure:
                return _ErrorView(message: state.errorMessage ?? 'Failed to load recipes.');
              case RecipeStatus.success:
                return _GreetingContent(state: state);
            }
          },
        ),
      ),
    );
  }
}

class _GreetingContent extends StatelessWidget {
  const _GreetingContent({required this.state});

  final RecipeState state;

  @override
  Widget build(BuildContext context) {
    final filteredRecipes = state.filteredRecipes;
    final quickRecipes = state.quick;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello ${state.userName}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF101010),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      state.userGreeting,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF8E9095),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD18B),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: _buildImage(state.avatarPath, height: 48, width: 48),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: state.searchPlaceholder,
                    hintStyle: const TextStyle(
                      color: Color(0xFFB8BBC1),
                      fontSize: 16,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFFB8BBC1),
                      size: 24,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 18,
                      horizontal: 20,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: const BorderSide(color: borderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: const BorderSide(color: borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: const BorderSide(color: accentColor),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.tune,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 20),
              itemBuilder: (context, index) {
                final label = state.categories[index];
                final selected = label == state.selectedCategory;
                return GestureDetector(
                  onTap: () => context
                      .read<RecipeBloc>()
                      .add(RecipeCategorySelected(label)),
                  child: _CategoryChip(label: label, selected: selected),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          if (filteredRecipes.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60),
              alignment: Alignment.center,
              child: Text(
                'No recipes found for ${state.selectedCategory}.',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: subtitleColor,
                ),
              ),
            )
          else
            SizedBox(
              height: 250,
              child: ListView.separated(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                itemCount: filteredRecipes.length,
                separatorBuilder: (_, __) => const SizedBox(width: 15),
                itemBuilder: (context, index) {
                  return RecipeCard(data: filteredRecipes[index]);
                },
              ),
            ),
          const SizedBox(height: 32),
          Text(
            'New Recipes',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 18),
          if (quickRecipes.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              alignment: Alignment.center,
              child: Text(
                'No quick recipes available right now.',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: subtitleColor,
                ),
              ),
            )
          else
            SizedBox(
              height: 125,
              child: ListView.separated(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                itemCount: quickRecipes.length,
                separatorBuilder: (_, __) => const SizedBox(width: 15),
                itemBuilder: (context, index) {
                  return NewRecipeCard(data: quickRecipes[index]);
                },
              ),
            ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFF129575);
    final textColor =
        selected ? Colors.white : activeColor.withValues(alpha: 0.75);

    return SizedBox(
      height: 36,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: selected ? 18 : 16,
            vertical: 6,
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 11,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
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
            onPressed: () => context
                .read<RecipeBloc>()
                .add(const RecipeRequested()),
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

Widget _buildImage(String path, {double? height, double? width, BoxFit fit = BoxFit.cover}) {
  if (path.startsWith('http')) {
    return Image.network(path, height: height, width: width, fit: fit);
  }
  return Image.asset(path, height: height, width: width, fit: fit);
}
