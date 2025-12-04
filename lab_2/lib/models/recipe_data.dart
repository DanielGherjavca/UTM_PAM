import 'package:lab_2/models/featured_recipe.dart';
import 'package:lab_2/models/quick_recipe.dart';

class RecipeData {
  const RecipeData({
    required this.categories,
    required this.featured,
    required this.quick,
    required this.userName,
    required this.userGreeting,
    required this.userAvatar,
    required this.searchPlaceholder,
    this.selectedCategory,
  });

  final List<String> categories;
  final List<FeaturedRecipe> featured;
  final List<QuickRecipe> quick;
  final String userName;
  final String userGreeting;
  final String userAvatar;
  final String searchPlaceholder;
  final String? selectedCategory;

  factory RecipeData.fromJson(Map<String, dynamic> json) {
    final rawFilters = (json['filters'] as Map<dynamic, dynamic>?) ?? {};
    final rawUser = (json['user'] as Map<dynamic, dynamic>?) ?? {};

    final List<dynamic> rawCategories =
        rawFilters['categories'] as List<dynamic>? ?? const ['All'];
    final categories = <String>[];
    String? selectedCategory;

    for (final entry in rawCategories) {
      if (entry is Map) {
        final name = entry['name']?.toString() ?? '';
        if (name.isNotEmpty) {
          categories.add(name);
          if (entry['selected'] == true && selectedCategory == null) {
            selectedCategory = name;
          }
        }
      } else {
        final name = entry.toString();
        if (name.isNotEmpty) {
          categories.add(name);
        }
      }
    }

    if (categories.isEmpty) {
      categories.add('All');
    }
    selectedCategory ??= categories.first;

    final featured = (json['recipes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(FeaturedRecipe.fromJson)
        .toList();
    final nonAllCategories = categories.where((c) => c != 'All').toList();

    final featuredWithCategories = nonAllCategories.isEmpty
        ? featured
        : List<FeaturedRecipe>.generate(featured.length, (index) {
            final item = featured[index];
            final category = (item.category.isEmpty || item.category == 'All')
                ? nonAllCategories[index % nonAllCategories.length]
                : item.category;
            return FeaturedRecipe(
              title: item.title,
              minutes: item.minutes,
              rating: item.rating,
              image: item.image,
              category: category,
            );
          });

    final quick = (json['new_recipes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(QuickRecipe.fromJson)
        .toList();

    return RecipeData(
      categories: categories.isEmpty ? const ['All'] : categories,
      featured: featuredWithCategories,
      quick: quick,
      userName: rawUser['name'] as String? ?? 'Guest',
      userGreeting: rawUser['greeting'] as String? ?? 'Welcome back!',
      userAvatar: rawUser['profile_image'] as String? ??
          rawUser['avatar'] as String? ??
          'assets/images/Avatar.png',
      searchPlaceholder:
          rawFilters['search_placeholder'] as String? ?? 'Search recipe',
      selectedCategory: selectedCategory,
    );
  }
}
